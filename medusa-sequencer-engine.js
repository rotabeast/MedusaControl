/*
    medusa-sequencer-engine.js
    Max for Live [js] object — step sequencer engine for Polyend Medusa

    Inlets:
      0 — bang (clock tick from metro), messages (settings, pattern data)

    Outlets:
      0 — raw MIDI bytes to [midiout]
      1 — step position / pattern data to [jsui] grid
      2 — status messages (current step, playing state, etc.)
*/

autowatch = 1;
inlets  = 1;
outlets = 3;

// ---------------------------------------------------------------------------
// Constants
// ---------------------------------------------------------------------------

var MAX_STEPS    = 64;
var MAX_NOTES    = 6;   // up to 6-note chords
var NUM_PATTERNS = 16;

var MODE_FORWARD  = 0;
var MODE_BACKWARD = 1;
var MODE_PINGPONG = 2;
var MODE_RANDOM   = 3;

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

var midiChannel   = 0;    // 0-indexed (0 = ch1)
var seqLength     = 16;
var seqMode       = MODE_FORWARD;
var swing         = 50;   // 25-75, 50 = no swing
var rootNote      = 48;   // C3
var scaleIndex    = 0;    // index into scales JSON (0 = off/chromatic)
var droneMode     = false;

var currentStep   = -1;   // -1 = not started
var pingPongDir   = 1;    // 1 = forward, -1 = backward
var isPlaying     = false;

// Active MIDI notes to turn off before next step
var activeNotes   = [];   // array of {pitch, channel}

// The current pattern (64 steps)
var pattern = [];

// Loaded scales data
var scales = [];

// Swing Task handle
var swingTask = null;

// Clipboard for step copy/paste
var clipboard = null;

// ---------------------------------------------------------------------------
// Initialization
// ---------------------------------------------------------------------------

function loadbang() {
    initPattern();
    loadScales();
    post("medusa-sequencer-engine: ready\n");
}

function initPattern() {
    pattern = [];
    for (var i = 0; i < MAX_STEPS; i++) {
        pattern.push(createEmptyStep());
    }
}

function createEmptyStep() {
    return {
        active:      false,
        notes:       [60],     // default middle C
        velocity:    100,
        gate:        100,      // gate length percentage (1-100)
        tie:         false,
        probability: 100,      // 0-100
        paramLocks:  {}        // { ccNumber: value, ... }
    };
}

function loadScales() {
    try {
        var d = new Dict("medusa_scales");
        if (d.name) {
            var raw = d.stringify();
            var data = JSON.parse(raw);
            if (data.scales) {
                scales = data.scales;
            }
        }
    } catch (e) {
        // Scales dict may not be loaded yet; try file fallback
        try {
            var f = new File("medusa-scales.json", "read", "TEXT");
            var content = "";
            var line;
            while ((line = f.readline()) !== null && line.length > 0) {
                content += line;
            }
            f.close();
            if (content.length > 0) {
                var data = JSON.parse(content);
                if (data.scales) scales = data.scales;
            }
        } catch (e2) {
            post("medusa-sequencer-engine: could not load scales\n");
        }
    }
}

// ---------------------------------------------------------------------------
// Clock input — bang handler (called on each metro tick)
// ---------------------------------------------------------------------------

function bang() {
    if (!isPlaying) return;

    var prevStep = currentStep;
    advanceStep();

    // Handle swing: delay odd steps
    if (currentStep % 2 === 1 && swing !== 50) {
        var delayMs = calcSwingDelay();
        if (swingTask) {
            swingTask.cancel();
        }
        swingTask = new Task(function() {
            playCurrentStep(prevStep);
        }, this);
        swingTask.schedule(delayMs);
    } else {
        playCurrentStep(prevStep);
    }
}

function calcSwingDelay() {
    // swing 50 = no delay, 75 = max delay (half a step late)
    // Approximate step duration at 120bpm 16th = ~125ms
    // We scale delay from 0 to ~62ms for swing 50-75
    var factor = (swing - 50) / 25.0;  // 0.0 to 1.0
    return factor * 62.0;  // ms
}

// ---------------------------------------------------------------------------
// Step advancement
// ---------------------------------------------------------------------------

function advanceStep() {
    switch (seqMode) {
        case MODE_FORWARD:
            currentStep = (currentStep + 1) % seqLength;
            break;

        case MODE_BACKWARD:
            currentStep--;
            if (currentStep < 0) currentStep = seqLength - 1;
            break;

        case MODE_PINGPONG:
            currentStep += pingPongDir;
            if (currentStep >= seqLength) {
                currentStep = seqLength - 2;
                pingPongDir = -1;
                if (currentStep < 0) currentStep = 0;
            } else if (currentStep < 0) {
                currentStep = 1;
                pingPongDir = 1;
                if (currentStep >= seqLength) currentStep = 0;
            }
            break;

        case MODE_RANDOM:
            currentStep = Math.floor(Math.random() * seqLength);
            break;
    }
}

// ---------------------------------------------------------------------------
// Play a step — send param locks, notes
// ---------------------------------------------------------------------------

function playCurrentStep(prevStep) {
    var step = pattern[currentStep];

    // Send step position to grid UI (outlet 1)
    outlet(1, "step", currentStep);

    // Send status (outlet 2)
    outlet(2, "position", currentStep);

    if (!step.active) {
        // Still kill previous notes
        allNotesOff();
        return;
    }

    // Probability gate
    if (step.probability < 100) {
        if (Math.random() * 100 >= step.probability) {
            allNotesOff();
            return;
        }
    }

    // Kill previous notes (unless tied)
    if (!step.tie) {
        allNotesOff();
    }

    // Send parameter locks BEFORE notes (ordering guaranteed via sequential outlet)
    var locks = step.paramLocks;
    for (var cc in locks) {
        if (locks.hasOwnProperty(cc)) {
            sendCC(parseInt(cc), locks[cc]);
        }
    }

    // Send note-on for each note in the chord (unless tie from previous)
    if (!step.tie) {
        for (var n = 0; n < step.notes.length && n < MAX_NOTES; n++) {
            sendNoteOn(step.notes[n], step.velocity);
        }
    }

    // Drone mode: don't schedule note-off
    if (droneMode) return;

    // Gate length: schedule note-off before next step if gate < 100
    if (step.gate < 100 && !step.tie) {
        var gateMs = (step.gate / 100.0) * 62.0;  // approximate step time
        var notesCopy = step.notes.slice();
        var gateCh = midiChannel;
        var gateTask = new Task(function() {
            for (var i = 0; i < notesCopy.length; i++) {
                sendNoteOffDirect(notesCopy[i], gateCh);
            }
        }, this);
        gateTask.schedule(Math.max(gateMs, 5));
    }
}

// ---------------------------------------------------------------------------
// MIDI output helpers
// ---------------------------------------------------------------------------

function sendNoteOn(pitch, velocity) {
    pitch = clamp(pitch, 0, 127);
    velocity = clamp(velocity, 1, 127);
    outlet(0, "noteon", pitch, velocity, midiChannel + 1);
    activeNotes.push({ pitch: pitch, channel: midiChannel });
}

function sendNoteOff(pitch) {
    outlet(0, "noteoff", clamp(pitch, 0, 127), 0, midiChannel + 1);
}

function sendNoteOffDirect(pitch, ch) {
    outlet(0, "noteoff", clamp(pitch, 0, 127), 0, ch + 1);
}

function sendCC(ccNum, value) {
    // ctlout expects: value, cc number, channel
    outlet(0, "ctlout", clamp(value, 0, 127), clamp(ccNum, 0, 127), midiChannel + 1);
}

function allNotesOff() {
    for (var i = 0; i < activeNotes.length; i++) {
        var n = activeNotes[i];
        outlet(0, "noteoff", n.pitch, 0, n.channel + 1);
    }
    activeNotes = [];
}

// ---------------------------------------------------------------------------
// Transport control messages
// ---------------------------------------------------------------------------

function start() {
    isPlaying = true;
    currentStep = -1;
    pingPongDir = 1;
    outlet(2, "playing", 1);
}

function stop() {
    isPlaying = false;
    allNotesOff();
    currentStep = -1;
    if (swingTask) swingTask.cancel();
    outlet(1, "step", -1);
    outlet(2, "playing", 0);
}

// ---------------------------------------------------------------------------
// Settings messages (received from patcher UI)
// ---------------------------------------------------------------------------

function channel(ch) {
    midiChannel = clamp(ch - 1, 0, 15);  // user sends 1-16
    outlet(2, "channel", ch);
}

function length(len) {
    seqLength = clamp(len, 1, MAX_STEPS);
    if (currentStep >= seqLength) currentStep = 0;
    outlet(1, "length", seqLength);
    outlet(2, "length", seqLength);
}

function mode(m) {
    seqMode = clamp(m, 0, 3);
    pingPongDir = 1;
    outlet(2, "mode", seqMode);
}

function setswing(s) {
    swing = clamp(s, 25, 75);
    outlet(2, "swing", swing);
}

function root(note) {
    rootNote = clamp(note, 0, 127);
    outlet(2, "root", rootNote);
}

function scale(idx) {
    scaleIndex = clamp(idx, 0, scales.length > 0 ? scales.length - 1 : 39);
    outlet(2, "scale", scaleIndex);
}

function drone(onoff) {
    droneMode = (onoff > 0);
    if (!droneMode) allNotesOff();
    outlet(2, "drone", droneMode ? 1 : 0);
}

// ---------------------------------------------------------------------------
// Step editing messages
// ---------------------------------------------------------------------------

function toggleStep(stepNum) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    pattern[stepNum].active = !pattern[stepNum].active;
    sendStepData(stepNum);
}

function setNote(stepNum, noteIndex, pitch) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    noteIndex = clamp(noteIndex, 0, MAX_NOTES - 1);
    var step = pattern[stepNum];
    while (step.notes.length <= noteIndex) {
        step.notes.push(60);
    }
    step.notes[noteIndex] = clamp(pitch, 0, 127);
    sendStepData(stepNum);
}

function setVelocity(stepNum, vel) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    pattern[stepNum].velocity = clamp(vel, 1, 127);
    sendStepData(stepNum);
}

function setGate(stepNum, g) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    pattern[stepNum].gate = clamp(g, 1, 100);
    sendStepData(stepNum);
}

function setTie(stepNum, onoff) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    pattern[stepNum].tie = (onoff > 0);
    sendStepData(stepNum);
}

function setProbability(stepNum, prob) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    pattern[stepNum].probability = clamp(prob, 0, 100);
    sendStepData(stepNum);
}

function setParamLock(stepNum, ccNum, value) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    ccNum = clamp(ccNum, 0, 127);
    value = clamp(value, 0, 127);
    pattern[stepNum].paramLocks[ccNum] = value;
    sendStepData(stepNum);
}

function clearParamLock(stepNum, ccNum) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    if (pattern[stepNum].paramLocks.hasOwnProperty(ccNum)) {
        delete pattern[stepNum].paramLocks[ccNum];
    }
    sendStepData(stepNum);
}

function clearAllParamLocks(stepNum) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    pattern[stepNum].paramLocks = {};
    sendStepData(stepNum);
}

// Set chord: setChord stepNum pitch1 pitch2 ... (up to 6)
function setChord() {
    if (arguments.length < 2) return;
    var stepNum = clamp(arguments[0], 0, MAX_STEPS - 1);
    var notes = [];
    for (var i = 1; i < arguments.length && i <= MAX_NOTES; i++) {
        notes.push(clamp(arguments[i], 0, 127));
    }
    pattern[stepNum].notes = notes;
    sendStepData(stepNum);
}

// ---------------------------------------------------------------------------
// Step copy / paste
// ---------------------------------------------------------------------------

function copyStep(stepNum) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    clipboard = JSON.parse(JSON.stringify(pattern[stepNum]));
    outlet(2, "clipboard", "filled");
}

function pasteStep(stepNum) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    if (clipboard) {
        pattern[stepNum] = JSON.parse(JSON.stringify(clipboard));
        sendStepData(stepNum);
    }
}

// ---------------------------------------------------------------------------
// Random note generation (scale-aware)
// ---------------------------------------------------------------------------

function randomize(stepNum) {
    stepNum = clamp(stepNum, 0, MAX_STEPS - 1);
    var step = pattern[stepNum];
    step.active = true;
    step.notes = [generateRandomNote()];
    step.velocity = 60 + Math.floor(Math.random() * 68); // 60-127
    sendStepData(stepNum);
}

function randomizeAll() {
    for (var i = 0; i < seqLength; i++) {
        randomize(i);
    }
}

function generateRandomNote() {
    // One octave above and below root note
    var lo = rootNote - 12;
    var hi = rootNote + 12;

    if (scaleIndex <= 1 || scales.length === 0) {
        // Chromatic or no scale
        return lo + Math.floor(Math.random() * (hi - lo + 1));
    }

    // Build pool of valid notes in range
    var scaleData = scales[scaleIndex];
    if (!scaleData || !scaleData.semitones) {
        return lo + Math.floor(Math.random() * (hi - lo + 1));
    }

    var semitones = scaleData.semitones;
    var pool = [];
    for (var note = lo; note <= hi; note++) {
        var degree = ((note % 12) - (rootNote % 12) + 12) % 12;
        for (var s = 0; s < semitones.length; s++) {
            if (semitones[s] === degree) {
                pool.push(note);
                break;
            }
        }
    }

    if (pool.length === 0) return rootNote;
    return pool[Math.floor(Math.random() * pool.length)];
}

// Quantize a note to the current scale
function quantizeToScale(pitch) {
    if (scaleIndex <= 1 || scales.length === 0) return pitch;

    var scaleData = scales[scaleIndex];
    if (!scaleData || !scaleData.semitones) return pitch;

    var semitones = scaleData.semitones;
    var degree = ((pitch % 12) - (rootNote % 12) + 12) % 12;

    // Check if already in scale
    for (var s = 0; s < semitones.length; s++) {
        if (semitones[s] === degree) return pitch;
    }

    // Find nearest scale degree
    var bestDist = 12;
    var bestNote = pitch;
    for (var s = 0; s < semitones.length; s++) {
        var dist = Math.abs(semitones[s] - degree);
        if (dist > 6) dist = 12 - dist;
        if (dist < bestDist) {
            bestDist = dist;
            bestNote = pitch + (semitones[s] - degree);
        }
    }
    return clamp(bestNote, 0, 127);
}

// ---------------------------------------------------------------------------
// Transposition
// ---------------------------------------------------------------------------

function transpose(semis) {
    for (var i = 0; i < seqLength; i++) {
        var step = pattern[i];
        for (var n = 0; n < step.notes.length; n++) {
            step.notes[n] = clamp(step.notes[n] + semis, 0, 127);
        }
    }
    sendFullPattern();
}

// ---------------------------------------------------------------------------
// Send step/pattern data to grid UI
// ---------------------------------------------------------------------------

function sendStepData(stepNum) {
    var step = pattern[stepNum];
    var hasLocks = false;
    for (var k in step.paramLocks) {
        if (step.paramLocks.hasOwnProperty(k)) {
            hasLocks = true;
            break;
        }
    }
    outlet(1, "stepdata", stepNum,
        step.active ? 1 : 0,
        step.notes[0],
        step.velocity,
        step.gate,
        step.tie ? 1 : 0,
        step.probability,
        hasLocks ? 1 : 0
    );
}

function sendFullPattern() {
    outlet(1, "length", seqLength);
    for (var i = 0; i < MAX_STEPS; i++) {
        sendStepData(i);
    }
    outlet(1, "step", currentStep);
}

// Request from grid UI or external: dump current pattern
function getPattern() {
    sendFullPattern();
}

// ---------------------------------------------------------------------------
// Pattern serialization (for pattern storage)
// ---------------------------------------------------------------------------

function getPatternJSON() {
    var data = {
        length:   seqLength,
        mode:     seqMode,
        swing:    swing,
        rootNote: rootNote,
        scale:    scaleIndex,
        drone:    droneMode,
        steps:    pattern
    };
    outlet(2, "patternJSON", JSON.stringify(data));
}

function loadPatternJSON(jsonStr) {
    try {
        var data = JSON.parse(jsonStr);
        if (data.length !== undefined)   seqLength  = clamp(data.length, 1, MAX_STEPS);
        if (data.mode !== undefined)     seqMode    = clamp(data.mode, 0, 3);
        if (data.swing !== undefined)    swing      = clamp(data.swing, 25, 75);
        if (data.rootNote !== undefined) rootNote   = clamp(data.rootNote, 0, 127);
        if (data.scale !== undefined)    scaleIndex = data.scale;
        if (data.drone !== undefined)    droneMode  = !!data.drone;

        if (data.steps && data.steps.length) {
            for (var i = 0; i < MAX_STEPS; i++) {
                if (i < data.steps.length && data.steps[i]) {
                    pattern[i] = {
                        active:      !!data.steps[i].active,
                        notes:       data.steps[i].notes || [60],
                        velocity:    data.steps[i].velocity || 100,
                        gate:        data.steps[i].gate || 100,
                        tie:         !!data.steps[i].tie,
                        probability: data.steps[i].probability !== undefined ? data.steps[i].probability : 100,
                        paramLocks:  data.steps[i].paramLocks || {}
                    };
                } else {
                    pattern[i] = createEmptyStep();
                }
            }
        }
        sendFullPattern();
        outlet(2, "loaded", 1);
    } catch (e) {
        post("medusa-sequencer-engine: loadPatternJSON error: " + e + "\n");
        outlet(2, "loaded", 0);
    }
}

// ---------------------------------------------------------------------------
// Clear pattern
// ---------------------------------------------------------------------------

function clear() {
    initPattern();
    currentStep = -1;
    sendFullPattern();
    outlet(2, "cleared", 1);
}

// ---------------------------------------------------------------------------
// Message router for anything handler
// ---------------------------------------------------------------------------

function anything() {
    var msg = messagename;
    var args = arrayfromargs(arguments);

    switch (msg) {
        case "channel":         channel(args[0]); break;
        case "length":          length(args[0]); break;
        case "mode":            mode(args[0]); break;
        case "swing":           setswing(args[0]); break;
        case "root":            root(args[0]); break;
        case "scale":           scale(args[0]); break;
        case "drone":           drone(args[0]); break;
        case "toggleStep":      toggleStep(args[0]); break;
        case "setNote":         setNote(args[0], args[1], args[2]); break;
        case "setVelocity":     setVelocity(args[0], args[1]); break;
        case "setGate":         setGate(args[0], args[1]); break;
        case "setTie":          setTie(args[0], args[1]); break;
        case "setProbability":  setProbability(args[0], args[1]); break;
        case "setParamLock":    setParamLock(args[0], args[1], args[2]); break;
        case "clearParamLock":  clearParamLock(args[0], args[1]); break;
        case "clearAllParamLocks": clearAllParamLocks(args[0]); break;
        case "setChord":        setChord.apply(this, args); break;
        case "copyStep":        copyStep(args[0]); break;
        case "pasteStep":       pasteStep(args[0]); break;
        case "randomize":       randomize(args[0]); break;
        case "randomizeAll":    randomizeAll(); break;
        case "transpose":       transpose(args[0]); break;
        case "start":           start(); break;
        case "stop":            stop(); break;
        case "clear":           clear(); break;
        case "getPattern":      getPattern(); break;
        case "getPatternJSON":  getPatternJSON(); break;
        case "loadPatternJSON": loadPatternJSON(args[0]); break;
        default:
            post("medusa-sequencer-engine: unknown message '" + msg + "'\n");
    }
}

// ---------------------------------------------------------------------------
// Save / restore callbacks (persist with Live set via pattr)
// ---------------------------------------------------------------------------

function save() {
    var data = {
        length:   seqLength,
        mode:     seqMode,
        swing:    swing,
        rootNote: rootNote,
        scale:    scaleIndex,
        drone:    droneMode,
        channel:  midiChannel,
        steps:    pattern
    };
    embedmessage("restore", JSON.stringify(data));
}

function restore(jsonStr) {
    if (typeof jsonStr === "string" && jsonStr.length > 0) {
        loadPatternJSON(jsonStr);
        // also restore channel
        try {
            var data = JSON.parse(jsonStr);
            if (data.channel !== undefined) midiChannel = clamp(data.channel, 0, 15);
        } catch (e) {}
    }
}

// ---------------------------------------------------------------------------
// Utilities
// ---------------------------------------------------------------------------

function clamp(val, lo, hi) {
    if (val < lo) return lo;
    if (val > hi) return hi;
    return Math.floor(val);
}
