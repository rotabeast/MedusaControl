/*
    medusa-grid-ui.js
    Max for Live [jsui] object — 8x8 grid for the Medusa step sequencer

    Renders a 64-cell grid. Receives step data and playback position
    from medusa-sequencer-engine.js.

    Outlets:
      0 — messages to sequencer engine (toggleStep, step selection)
      1 — messages to param editor (param lock edit requests)

    Mouse interaction:
      Click           — select step (for editing)
      Shift+Click     — toggle step active
      Option/Alt+Click — enter param lock edit for step
*/

autowatch = 1;
inlets  = 1;
outlets = 2;

// ---------------------------------------------------------------------------
// Configuration
// ---------------------------------------------------------------------------

var GRID_COLS = 8;
var GRID_ROWS = 8;
var TOTAL_CELLS = 64;
var PADDING = 4;
var CELL_GAP = 2;
var CORNER_RADIUS = 3;

// Colors (RGBA 0.0-1.0)
var COLOR_BG         = [0.15, 0.15, 0.17, 1.0];
var COLOR_EMPTY      = [0.22, 0.22, 0.25, 1.0];
var COLOR_OUT_RANGE  = [0.17, 0.17, 0.19, 1.0];
var COLOR_ACTIVE     = [0.30, 0.55, 0.85, 1.0];  // blue
var COLOR_PLAYING    = [0.95, 0.95, 0.95, 1.0];  // bright white
var COLOR_SELECTED   = [0.40, 0.75, 0.95, 1.0];  // light blue
var COLOR_PLOCK_DOT  = [0.95, 0.55, 0.15, 1.0];  // orange
var COLOR_TIE        = [0.50, 0.85, 0.50, 1.0];  // green
var COLOR_TEXT        = [0.90, 0.90, 0.90, 1.0];

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

var seqLength    = 16;
var currentStep  = -1;
var selectedStep = -1;

// Per-step data cache: array of 64 objects
var stepData = [];

function initStepData() {
    stepData = [];
    for (var i = 0; i < TOTAL_CELLS; i++) {
        stepData.push({
            active:    false,
            note:      60,
            velocity:  100,
            gate:      100,
            tie:       false,
            prob:      100,
            hasLocks:  false
        });
    }
}

initStepData();

// ---------------------------------------------------------------------------
// Drawing
// ---------------------------------------------------------------------------

function paint() {
    var width  = mgraphics.size[0];
    var height = mgraphics.size[1];

    var cellW = (width  - PADDING * 2 - CELL_GAP * (GRID_COLS - 1)) / GRID_COLS;
    var cellH = (height - PADDING * 2 - CELL_GAP * (GRID_ROWS - 1)) / GRID_ROWS;

    // Background
    mgraphics.set_source_rgba(COLOR_BG);
    mgraphics.rectangle(0, 0, width, height);
    mgraphics.fill();

    // Draw cells
    for (var row = 0; row < GRID_ROWS; row++) {
        for (var col = 0; col < GRID_COLS; col++) {
            var idx = row * GRID_COLS + col;
            var x = PADDING + col * (cellW + CELL_GAP);
            var y = PADDING + row * (cellH + CELL_GAP);

            drawCell(x, y, cellW, cellH, idx);
        }
    }
}
paint.local = 1;

function drawCell(x, y, w, h, idx) {
    var sd = stepData[idx];
    var color;

    if (idx >= seqLength) {
        // Out of range
        color = COLOR_OUT_RANGE;
    } else if (idx === currentStep && idx === selectedStep) {
        // Both playing and selected
        color = COLOR_PLAYING;
    } else if (idx === currentStep) {
        // Currently playing
        color = COLOR_PLAYING;
    } else if (idx === selectedStep) {
        // Selected for editing
        color = COLOR_SELECTED;
    } else if (sd.active) {
        // Active step — brightness based on velocity
        var velFactor = sd.velocity / 127.0;
        var minBright = 0.35;
        var bright = minBright + velFactor * (1.0 - minBright);
        color = [
            COLOR_ACTIVE[0] * bright,
            COLOR_ACTIVE[1] * bright,
            COLOR_ACTIVE[2] * bright,
            1.0
        ];
    } else {
        color = COLOR_EMPTY;
    }

    // Draw rounded rectangle
    mgraphics.set_source_rgba(color);
    roundedRect(x, y, w, h, CORNER_RADIUS);
    mgraphics.fill();

    // Tie indicator: green left border
    if (sd.tie && sd.active && idx < seqLength) {
        mgraphics.set_source_rgba(COLOR_TIE);
        mgraphics.rectangle(x, y + 2, 3, h - 4);
        mgraphics.fill();
    }

    // Parameter lock indicator: orange dot in top-right corner
    if (sd.hasLocks && sd.active && idx < seqLength) {
        mgraphics.set_source_rgba(COLOR_PLOCK_DOT);
        var dotR = Math.min(w, h) * 0.12;
        mgraphics.arc(x + w - dotR - 3, y + dotR + 3, dotR, 0, Math.PI * 2);
        mgraphics.fill();
    }

    // Probability indicator: reduced opacity overlay if prob < 100
    if (sd.active && sd.prob < 100 && idx < seqLength) {
        var probAlpha = (100 - sd.prob) / 200.0;  // subtle overlay
        mgraphics.set_source_rgba([0, 0, 0, probAlpha]);
        roundedRect(x, y, w, h, CORNER_RADIUS);
        mgraphics.fill();
    }

    // Step number (small, at bottom of cell)
    if (idx < seqLength) {
        mgraphics.set_source_rgba([COLOR_TEXT[0], COLOR_TEXT[1], COLOR_TEXT[2], 0.3]);
        mgraphics.select_font_face("Arial");
        mgraphics.set_font_size(9);
        var numStr = String(idx + 1);
        var extents = mgraphics.text_measure(numStr);
        mgraphics.move_to(x + (w - extents[0]) / 2, y + h - 4);
        mgraphics.show_text(numStr);
    }
}
drawCell.local = 1;

function roundedRect(x, y, w, h, r) {
    mgraphics.move_to(x + r, y);
    mgraphics.line_to(x + w - r, y);
    mgraphics.arc(x + w - r, y + r, r, -Math.PI / 2, 0);
    mgraphics.line_to(x + w, y + h - r);
    mgraphics.arc(x + w - r, y + h - r, r, 0, Math.PI / 2);
    mgraphics.line_to(x + r, y + h);
    mgraphics.arc(x + r, y + h - r, r, Math.PI / 2, Math.PI);
    mgraphics.line_to(x, y + r);
    mgraphics.arc(x + r, y + r, r, Math.PI, -Math.PI / 2);
    mgraphics.close_path();
}
roundedRect.local = 1;

// ---------------------------------------------------------------------------
// Mouse interaction
// ---------------------------------------------------------------------------

function onclick(x, y, button, mod1, shift, caps, opt, cmd) {
    var cell = cellFromXY(x, y);
    if (cell < 0 || cell >= seqLength) return;

    if (shift) {
        // Shift+click: toggle active
        outlet(0, "toggleStep", cell);
    } else if (opt) {
        // Option+click: param lock edit
        selectedStep = cell;
        outlet(1, "paramLockEdit", cell);
        mgraphics.redraw();
    } else {
        // Click: select step
        selectedStep = cell;
        outlet(0, "selectStep", cell);
        mgraphics.redraw();
    }
}
onclick.local = 1;

function cellFromXY(mx, my) {
    var width  = mgraphics.size[0];
    var height = mgraphics.size[1];
    var cellW = (width  - PADDING * 2 - CELL_GAP * (GRID_COLS - 1)) / GRID_COLS;
    var cellH = (height - PADDING * 2 - CELL_GAP * (GRID_ROWS - 1)) / GRID_ROWS;

    var col = Math.floor((mx - PADDING) / (cellW + CELL_GAP));
    var row = Math.floor((my - PADDING) / (cellH + CELL_GAP));

    if (col < 0 || col >= GRID_COLS || row < 0 || row >= GRID_ROWS) return -1;
    return row * GRID_COLS + col;
}
cellFromXY.local = 1;

// ---------------------------------------------------------------------------
// Incoming messages (from sequencer engine)
// ---------------------------------------------------------------------------

function step(pos) {
    currentStep = pos;
    mgraphics.redraw();
}

function stepdata() {
    // stepdata idx active note velocity gate tie probability hasLocks
    var args = arrayfromargs(arguments);
    if (args.length < 8) return;

    var idx = args[0];
    if (idx < 0 || idx >= TOTAL_CELLS) return;

    stepData[idx] = {
        active:   args[1] > 0,
        note:     args[2],
        velocity: args[3],
        gate:     args[4],
        tie:      args[5] > 0,
        prob:     args[6],
        hasLocks: args[7] > 0
    };
    mgraphics.redraw();
}

function setlength(len) {
    seqLength = len;
    if (selectedStep >= seqLength) selectedStep = -1;
    mgraphics.redraw();
}

// Handle "length" message name
function length(len) {
    setlength(len);
}

// Deselect
function deselect() {
    selectedStep = -1;
    mgraphics.redraw();
}

// Get selected step index
function getSelected() {
    outlet(0, "selectedStep", selectedStep);
}

// ---------------------------------------------------------------------------
// Message router
// ---------------------------------------------------------------------------

function anything() {
    var msg = messagename;
    var args = arrayfromargs(arguments);

    switch (msg) {
        case "step":      step(args[0]); break;
        case "stepdata":  stepdata.apply(this, args); break;
        case "length":    setlength(args[0]); break;
        case "deselect":  deselect(); break;
        case "getSelected": getSelected(); break;
        default:
            // ignore unknown
            break;
    }
}

// ---------------------------------------------------------------------------
// Init
// ---------------------------------------------------------------------------

function loadbang() {
    mgraphics.init();
    mgraphics.relative_coords = 0;
    mgraphics.autofill = 0;
    mgraphics.redraw();
}

function bang() {
    mgraphics.redraw();
}
