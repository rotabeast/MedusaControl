/*
    medusa-param-editor.js
    Max for Live [js] object — CC parameter management for Polyend Medusa

    Handles:
    - Sending CC values to Medusa via midiout
    - Parameter lock recording mode (dial changes → step param locks)
    - MIDI channel management

    Inlets:
      0 — cc messages, param lock mode, channel, step selection

    Outlets:
      0 — raw MIDI bytes to [midiout]
      1 — param lock data to sequencer engine
      2 — status / UI feedback
*/

autowatch = 1;
inlets  = 1;
outlets = 3;

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

var midiChannel   = 0;    // 0-indexed
var paramLockMode = false; // when true, CC changes go to step locks instead of live
var selectedStep  = -1;    // which step to record param locks to

// CC map cache (loaded from Dict)
var ccMap = [];
var ccByNumber = {};

// ---------------------------------------------------------------------------
// Initialization
// ---------------------------------------------------------------------------

function loadbang() {
    loadCCMap();
    post("medusa-param-editor: ready\n");
}

function loadCCMap() {
    try {
        var d = new Dict("medusa_cc_map");
        if (d.name) {
            var raw = d.stringify();
            var data = JSON.parse(raw);
            if (data.parameters) {
                ccMap = data.parameters;
                ccByNumber = {};
                for (var i = 0; i < ccMap.length; i++) {
                    ccByNumber[ccMap[i].cc] = ccMap[i];
                }
            }
        }
    } catch (e) {
        post("medusa-param-editor: could not load CC map from Dict\n");
    }
}

// ---------------------------------------------------------------------------
// CC sending
// ---------------------------------------------------------------------------

// cc ccNumber value — main entry point from live.dial objects
function cc(ccNum, value) {
    ccNum = clamp(ccNum, 0, 127);
    value = clamp(value, 0, 127);

    if (paramLockMode && selectedStep >= 0) {
        // Record to param lock instead of sending live
        outlet(1, "setParamLock", selectedStep, ccNum, value);

        // Send feedback to UI
        var name = ccByNumber[ccNum] ? ccByNumber[ccNum].name : ("CC " + ccNum);
        outlet(2, "paramLockRecorded", selectedStep, ccNum, value, name);
    } else {
        // Send live CC to Medusa
        sendCC(ccNum, value);
    }
}

// Send a CC value directly (bypasses param lock mode)
function ccDirect(ccNum, value) {
    sendCC(clamp(ccNum, 0, 127), clamp(value, 0, 127));
}

function sendCC(ccNum, value) {
    // ctlout expects: value, cc number, channel
    outlet(0, "ctlout", value, ccNum, midiChannel + 1);
}

// ---------------------------------------------------------------------------
// Send all CCs (dump current dial values to Medusa)
// ---------------------------------------------------------------------------

function sendAll() {
    // This is triggered by the user to send all current parameter values
    // The actual values come from the live.dial objects in the patcher
    outlet(2, "requestAllValues");
}

// ---------------------------------------------------------------------------
// Parameter lock mode
// ---------------------------------------------------------------------------

function paramLockRecord(onoff) {
    paramLockMode = (onoff > 0);
    outlet(2, "paramLockMode", paramLockMode ? 1 : 0);
    if (!paramLockMode) {
        outlet(2, "paramLockStatus", "off");
    } else if (selectedStep >= 0) {
        outlet(2, "paramLockStatus", "recording step " + (selectedStep + 1));
    } else {
        outlet(2, "paramLockStatus", "select a step");
    }
}

// Called from grid UI when a step is selected for param lock editing
function paramLockEdit(stepNum) {
    selectedStep = stepNum;
    paramLockMode = true;
    outlet(2, "paramLockMode", 1);
    outlet(2, "paramLockStatus", "recording step " + (selectedStep + 1));
}

// Called from grid UI or sequencer when a step is selected
function selectStep(stepNum) {
    selectedStep = stepNum;
    if (paramLockMode && selectedStep >= 0) {
        outlet(2, "paramLockStatus", "recording step " + (selectedStep + 1));
    }
}

// Clear param locks for selected step
function clearParamLocks() {
    if (selectedStep >= 0) {
        outlet(1, "clearAllParamLocks", selectedStep);
        outlet(2, "paramLockStatus", "locks cleared step " + (selectedStep + 1));
    }
}

// ---------------------------------------------------------------------------
// MIDI channel
// ---------------------------------------------------------------------------

function channel(ch) {
    midiChannel = clamp(ch - 1, 0, 15); // user sends 1-16
    outlet(2, "channel", ch);
}

// ---------------------------------------------------------------------------
// CC map queries
// ---------------------------------------------------------------------------

function getCCInfo(ccNum) {
    var info = ccByNumber[ccNum];
    if (info) {
        outlet(2, "ccInfo", ccNum, info.name, info.min, info.max, info.category);
    } else {
        outlet(2, "ccInfo", ccNum, "Unknown", 0, 127, "?");
    }
}

function getCategory(cat) {
    var params = [];
    for (var i = 0; i < ccMap.length; i++) {
        if (ccMap[i].category === cat) {
            params.push(ccMap[i]);
        }
    }
    outlet(2, "categoryParams", cat, JSON.stringify(params));
}

// ---------------------------------------------------------------------------
// Note sending (for manual note triggers / preview)
// ---------------------------------------------------------------------------

function noteOn(pitch, velocity) {
    pitch = clamp(pitch, 0, 127);
    velocity = clamp(velocity, 1, 127);
    outlet(0, "noteon", pitch, velocity, midiChannel + 1);
}

function noteOff(pitch) {
    pitch = clamp(pitch, 0, 127);
    outlet(0, "noteoff", pitch, 0, midiChannel + 1);
}

// ---------------------------------------------------------------------------
// Aftertouch (Channel Pressure) — drives Medusa Z axis
// ---------------------------------------------------------------------------

function aftertouch(value) {
    value = clamp(value, 0, 127);
    outlet(0, "touch", value, midiChannel + 1);
    outlet(2, "aftertouch", value);
}

// ---------------------------------------------------------------------------
// Pitch Bend — standard 14-bit pitch bend
// ---------------------------------------------------------------------------

function pitchbend(value) {
    // value: 0-16383, center = 8192
    value = Math.max(0, Math.min(16383, Math.floor(value)));
    outlet(0, "bend", value, midiChannel + 1);
    outlet(2, "pitchbend", value);
}

// ---------------------------------------------------------------------------
// Message router
// ---------------------------------------------------------------------------

function anything() {
    var msg = messagename;
    var args = arrayfromargs(arguments);

    switch (msg) {
        case "cc":              cc(args[0], args[1]); break;
        case "ccDirect":        ccDirect(args[0], args[1]); break;
        case "channel":         channel(args[0]); break;
        case "paramLockRecord": paramLockRecord(args[0]); break;
        case "paramLockEdit":   paramLockEdit(args[0]); break;
        case "selectStep":      selectStep(args[0]); break;
        case "clearParamLocks": clearParamLocks(); break;
        case "getCCInfo":       getCCInfo(args[0]); break;
        case "getCategory":     getCategory(args[0]); break;
        case "noteOn":          noteOn(args[0], args[1]); break;
        case "noteOff":         noteOff(args[0]); break;
        case "aftertouch":      aftertouch(args[0]); break;
        case "pitchbend":       pitchbend(args[0]); break;
        case "sendAll":         sendAll(); break;
        default:
            post("medusa-param-editor: unknown message '" + msg + "'\n");
    }
}

// ---------------------------------------------------------------------------
// Save / restore
// ---------------------------------------------------------------------------

function save() {
    embedmessage("restore", midiChannel, paramLockMode ? 1 : 0);
}

function restore(ch, plm) {
    midiChannel = clamp(ch, 0, 15);
    paramLockMode = (plm > 0);
}

// ---------------------------------------------------------------------------
// Utilities
// ---------------------------------------------------------------------------

function clamp(val, lo, hi) {
    if (val < lo) return lo;
    if (val > hi) return hi;
    return Math.floor(val);
}
