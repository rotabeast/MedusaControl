#!/usr/bin/env node
//
// MedusaControl — Complete .maxpat + .amxd Generator (v3)
//
// All-native live.* controls rebuild:
//  - Every CC parameter gets a dedicated live.dial, live.menu, or live.toggle
//  - All objects have parameter_enable:1 → Push 2 auto-discovers, full automation
//  - 8 category tabs: SEQ, OSC, FILTER, AMP, ENV, LFO, MIX, MOD
//  - Embedded bpatchers per tab, shown/hidden via thispatcher scripting
//  - Sub-tabs within OSC (Osc1-6 + Global), ENV (Env3-5), LFO (LFO1-5)
//  - Empty parameterbanks — Push 2 auto-generates banks
//
// Device layout (920 x 170):
// ┌──────────────────────────────────────────────────────────────────────────────────┐
// │ MEDUSA CONTROL  CH[▼]  Swing[##] Drone[☐] P-Lock[☐]  Pat[▼] [Save] [Load]     │
// │┌──────────┐ [SEQ │ OSC │ FILTER │ AMP │ ENV │ LFO │ MIX │ MOD]                 │
// ││  8×8     │ ┌──────────────────────────────────────────────────────────────┐    │
// ││  Grid    │ │  Panel dials / controls (bpatcher per tab)                  │    │
// ││(SEQ only)│ │  SEQ tab: On/Off, Mode, Len, Root, Scale + hint            │    │
// │└──────────┘ └──────────────────────────────────────────────────────────────┘    │
// └──────────────────────────────────────────────────────────────────────────────────┘

const fs = require("fs");
const path = require("path");

const ccMap = JSON.parse(fs.readFileSync(path.join(__dirname, "medusa-cc-map.json"), "utf8"));

// ═══════════════════════════════════════════════════════════════════════════════
// Layout constants
// ═══════════════════════════════════════════════════════════════════════════════
const DEV_W = 920;
const DEV_H = 170;
const M = 5;             // margin
const R1 = 2;            // row 1 y (title + first controls)
const R2 = 16;           // row 2 y (more controls)
const GRID_TOP = 32;     // grid and panel area top
const GRID_SZ = 120;     // grid width & height
const PX = GRID_SZ + M + 6; // panel area X start = 131
const PW = DEV_W - PX - M;  // panel width = ~784
const TAB_H = 18;
const TAB_Y = GRID_TOP;
const DY = TAB_Y + TAB_H + 2; // dials area Y = 52
const DH = DEV_H - DY - 2;    // dials area H = ~116

// Control sizing (Vertex conventions)
const DIAL_W = 41;
const DIAL_H = 48;
const MENU_W = 64;
const MENU_H = 14;
const TOGGLE_W = 15;
const TOGGLE_H = 15;
const SUB_TAB_H = 16;
const LABEL_H = 10;

// ═══════════════════════════════════════════════════════════════════════════════
// Infrastructure
// ═══════════════════════════════════════════════════════════════════════════════
let nextObjId = 1;
function newId() { return "obj-" + nextObjId++; }

const allBoxes = [];
const allLines = [];

function addBox(opts) {
  const objId = opts.id || newId();
  const b = { box: { id: objId } };
  const bx = b.box;
  bx.maxclass = opts.maxclass || "newobj";
  bx.numinlets = opts.numinlets ?? 1;
  bx.numoutlets = opts.numoutlets ?? 1;
  bx.outlettype = opts.outlettype || [""];
  bx.patching_rect = opts.patching_rect || [0, 0, 80, 22];

  const optionals = [
    "text", "varname", "parameter_enable", "saved_attribute_attributes",
    "fontsize", "filename", "jsarguments", "patcher", "embed",
    "bgmode", "border", "clickthrough", "offset",
    "presentation", "presentation_rect",
    "textcolor", "fontface",
    "num_lines_patching", "num_lines_presentation",
    "hidden",
  ];
  for (const k of optionals) {
    if (opts[k] !== undefined) bx[k] = opts[k];
  }
  if (opts.extra) Object.assign(bx, opts.extra);
  allBoxes.push(b);
  return objId;
}

function addLine(src, srcOut, dst, dstIn) {
  allLines.push({ patchline: { source: [src, srcOut], destination: [dst, dstIn] } });
}

let nextParamOrder = 0;
function livePar(longname, short, opts = {}) {
  const v = {
    parameter_longname: longname,
    parameter_shortname: short || longname,
    parameter_type: opts.type ?? 0,
    parameter_mmax: opts.max ?? 1,
    parameter_mmin: opts.min ?? 0,
    parameter_unitstyle: opts.unitstyle ?? 0,
    parameter_linknames: 1,
    parameter_order: opts.order ?? nextParamOrder++,
  };
  if (opts.initial !== undefined) {
    v.parameter_initial_enable = 1;
    v.parameter_initial = [opts.initial];
  }
  if (opts.enumvals) {
    v.parameter_enum = opts.enumvals;
    v.parameter_type = 2;
  }
  return { valueof: v };
}

// Align nextParamOrder to next multiple of 8 (for clean Push bank boundaries)
function alignBankBoundary() {
  const r = nextParamOrder % 8;
  if (r > 0) nextParamOrder += (8 - r);
}

function addComment(text, presRect, opts = {}) {
  return addBox({
    maxclass: "comment",
    numinlets: 1, numoutlets: 0, outlettype: [],
    patching_rect: [0, 0, presRect[2], presRect[3]],
    text,
    fontsize: opts.fontsize || 9,
    presentation: 1,
    presentation_rect: presRect,
    textcolor: opts.textcolor || [0.65, 0.65, 0.65, 1],
    fontface: opts.fontface || 0,
  });
}

let patchX = 30, patchY = 30;
function nextPatchPos(w = 120) {
  const pos = [patchX, patchY, w, 22];
  patchX += w + 15;
  if (patchX > 1100) { patchX = 30; patchY += 40; }
  return pos;
}

// ═══════════════════════════════════════════════════════════════════════════════
// Sub-patcher builder helpers
// ═══════════════════════════════════════════════════════════════════════════════

let globalSubId = 1;
function createSubPatcherContext() {
  const subBoxes = [];
  const subLines = [];

  function sid() { return "s-" + globalSubId++; }

  function sBox(opts) {
    const objId = opts.id || sid();
    const b = { box: { id: objId, maxclass: opts.maxclass || "newobj", numinlets: opts.numinlets ?? 1, numoutlets: opts.numoutlets ?? 1, outlettype: opts.outlettype || [""], patching_rect: opts.patching_rect || [0, 0, 80, 22] } };
    for (const k of ["text", "varname", "parameter_enable", "saved_attribute_attributes", "fontsize", "presentation", "presentation_rect", "textcolor", "fontface", "num_lines_patching", "num_lines_presentation", "hidden"]) {
      if (opts[k] !== undefined) b.box[k] = opts[k];
    }
    if (opts.extra) Object.assign(b.box, opts.extra);
    subBoxes.push(b);
    return objId;
  }

  function sLine(src, srcOut, dst, dstIn) {
    subLines.push({ patchline: { source: [src, srcOut], destination: [dst, dstIn] } });
  }

  function sComment(text, presRect, opts2 = {}) {
    return sBox({
      maxclass: "comment",
      numinlets: 1, numoutlets: 0, outlettype: [],
      patching_rect: [0, 0, presRect[2], presRect[3]],
      text,
      fontsize: opts2.fontsize || 9,
      presentation: 1,
      presentation_rect: presRect,
      textcolor: opts2.textcolor || [0.65, 0.65, 0.65, 1],
      fontface: opts2.fontface || 0,
    });
  }

  function sPanel(presRect, bgColor) {
    return sBox({
      maxclass: "panel",
      numinlets: 1, numoutlets: 0, outlettype: [],
      patching_rect: [0, 0, presRect[2], presRect[3]],
      presentation: 1,
      presentation_rect: presRect,
      extra: {
        bgfillcolor: { type: "color", color: bgColor },
        border: 0,
        bordercolor: [0, 0, 0, 0],
        rounded: 4,
      },
    });
  }

  // Build a compact component-prefixed shortname for Push 2 display (max 10 chars)
  function pushShortName(pName) {
    // Direct name overrides for special params
    const overrides = {
      "Play Mode Glide": "Glide",
      "Play Mode": "PlayMode",
      "Osc3>Osc1,2 FM": "FM>O1,2",
      "Osc3>Filter FM": "FM>Flt",
      "Osc Pulse Width": "PulseW",
      "Osc Noise": "Noise",
      "Osc Wavetable": "WavTable",
      "Osc Sync2": "Sync2",
      "Osc Sync3": "Sync3",
      "Mixer Noise": "Mix Noise",
      "Target Y Value": "ModY Val",
      "Sustain (Hold)": "Sustain",
      "Target X Select": "ModX Sel",
      "Target Y Select": "ModY Sel",
      "Target Z Select": "ModZ Sel",
    };
    if (overrides[pName]) return overrides[pName];

    // Extract component prefix and suffix
    let prefix = "";
    let suffix = pName;
    const m = pName.match(/^(Osc\d|Env\d|LFO\d|Filter|Mixer)\s+(.*)/);
    if (m) {
      const comp = m[1];
      suffix = m[2];
      if (comp.startsWith("Osc")) prefix = "O" + comp[3] + " ";
      else if (comp.startsWith("Env")) prefix = "E" + comp[3] + " ";
      else if (comp.startsWith("LFO")) prefix = "L" + comp[3] + " ";
      else if (comp === "Filter") prefix = "Flt ";
      else if (comp === "Mixer") prefix = "Mix ";
    }

    // Abbreviation map for parameter suffixes
    const abbrev = {
      "Tuning": "Tune", "Fine Tuning": "Fine",
      "Wave": "Wave", "Octave": "Oct", "Level": "Level",
      "Cutoff": "Cutoff", "Resonance": "Reso", "Type": "Type", "Track": "Track",
      "Delay": "Delay", "Attack": "Atk", "Decay": "Decay", "Sustain": "Sus",
      "Release": "Rel", "Amount": "Amt", "Target": "Tgt", "Loop": "Loop",
      "Rate": "Rate", "Sync": "Sync",
      "Analog": "Anlg", "Digital": "Dgtl",
    };
    let short = abbrev[suffix] || suffix;

    // Special handling for mixer sub-names
    if (pName.startsWith("Mixer Osc")) {
      const mm = pName.match(/Mixer (Osc\d) (Analog|Digital)/);
      if (mm) { prefix = "Mix "; short = "O" + mm[1][3] + (mm[2] === "Analog" ? "A" : "D"); }
    }

    let result = prefix + short;
    if (result.length > 10) result = result.substring(0, 10);
    return result.trim();
  }

  // Add a live.dial for a CC parameter
  function sDial(p, presRect, varnamePrefix) {
    const shortName = pushShortName(p.name);

    const vname = (varnamePrefix || "cc") + "_" + p.cc;
    const dialId = sBox({
      maxclass: "live.dial", numoutlets: 2, outlettype: ["", "float"],
      patching_rect: [presRect[0], presRect[1], presRect[2], presRect[3]],
      presentation: 1, presentation_rect: presRect,
      varname: vname, parameter_enable: 1,
      saved_attribute_attributes: livePar(p.name, shortName, { min: p.min, max: p.max, initial: 0 }),
    });
    return dialId;
  }

  // Add a live.menu for a CC parameter (enum values)
  function sMenu(p, presRect, varnamePrefix, enumvals) {
    const shortName = pushShortName(p.name);

    const vname = (varnamePrefix || "cc") + "_" + p.cc;
    const menuId = sBox({
      maxclass: "live.menu", numoutlets: 3, outlettype: ["", "", "float"],
      patching_rect: [presRect[0], presRect[1], presRect[2], presRect[3]],
      presentation: 1, presentation_rect: presRect,
      varname: vname, parameter_enable: 1,
      saved_attribute_attributes: livePar(p.name, shortName, { type: 2, enumvals: enumvals }),
    });
    return menuId;
  }

  // Add a live.toggle for a CC parameter
  function sToggle(p, presRect, varnamePrefix) {
    const shortName = pushShortName(p.name);

    const vname = (varnamePrefix || "cc") + "_" + p.cc;
    const toggleId = sBox({
      maxclass: "live.toggle", numoutlets: 1, outlettype: [""],
      patching_rect: [presRect[0], presRect[1], presRect[2], presRect[3]],
      presentation: 1, presentation_rect: presRect,
      varname: vname, parameter_enable: 1,
      saved_attribute_attributes: livePar(p.name, shortName, { min: 0, max: 127, initial: 0 }),
    });
    return toggleId;
  }

  function finalize(numinlets) {
    return {
      fileversion: 1,
      appversion: { major: 8, minor: 6, revision: 0, architecture: "x64", modernui: 1 },
      classnamespace: "box",
      rect: [0, 0, PW, DH],
      openinpresentation: 1,
      default_fontsize: 10,
      boxes: subBoxes,
      lines: subLines,
    };
  }

  return { sid, sBox, sLine, sComment, sPanel, sDial, sMenu, sToggle, finalize, subBoxes, subLines };
}

// ═══════════════════════════════════════════════════════════════════════════════
// Parameter routing by new tab structure
// ═══════════════════════════════════════════════════════════════════════════════

// Build parameter lookup from CC map
const paramByCC = {};
for (const p of ccMap.parameters) {
  paramByCC[p.cc] = p;
}

// Route parameters to the new 8-tab structure
// SEQ: no CC params
// OSC: all "OSC" category (33 params)
// FILTER: Filter CCs (40-43) + Env2 CCs = 12
// AMP: Env1 CCs = 8
// ENV: Env3 + Env4 + Env5 = 22
// LFO: all "LFO" category (25 params)
// MIX: all "MIXER" category (7 params)
// MOD: all "MOD" category (5 params)

const TAB_PARAMS = {
  SEQ: [],
  OSC: ccMap.parameters.filter(p => p.category === "OSC"),
  FILTER: [
    // Filter params
    ...ccMap.parameters.filter(p => p.category === "FILTER"),
    // Env2 params
    ...ccMap.parameters.filter(p => p.category === "ENV" && p.name.startsWith("Env2")),
  ],
  AMP: ccMap.parameters.filter(p => p.category === "ENV" && p.name.startsWith("Env1")),
  ENV: ccMap.parameters.filter(p => p.category === "ENV" && (p.name.startsWith("Env3") || p.name.startsWith("Env4") || p.name.startsWith("Env5"))),
  LFO: ccMap.parameters.filter(p => p.category === "LFO"),
  MIX: ccMap.parameters.filter(p => p.category === "MIXER"),
  MOD: ccMap.parameters.filter(p => p.category === "MOD"),
};

// Verify all 112 CCs are covered
const coveredCCs = new Set();
for (const cat of Object.keys(TAB_PARAMS)) {
  for (const p of TAB_PARAMS[cat]) coveredCCs.add(p.cc);
}
const allExpected = ccMap.parameters.map(p => p.cc);
const missingFromTabs = allExpected.filter(cc => !coveredCCs.has(cc));
if (missingFromTabs.length > 0) {
  console.warn("WARNING: CCs not assigned to any tab:", missingFromTabs);
}

// Mod targets from cc-map
const modTargets = ccMap.modTargets;

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 1: Core MIDI Routing
// ═══════════════════════════════════════════════════════════════════════════════
// midiin receives raw MIDI from hardware; kept for MIDI monitor
const midiin = addBox({ text: "midiin", numoutlets: 1, outlettype: ["int"], patching_rect: nextPatchPos(50) });
patchY += 600;
// Route structured messages from JS to Max MIDI output objects
// JS outputs: "ctlout ccNum value channel", "noteon pitch vel channel", etc.
const midiRoute = addBox({ text: "route ctlout noteon noteoff bend touch", numoutlets: 6, outlettype: ["", "", "", "", "", ""], patching_rect: nextPatchPos(310) });
const ctlout = addBox({ text: "ctlout", numinlets: 3, numoutlets: 0, outlettype: [], patching_rect: nextPatchPos(48) });
const noteout = addBox({ text: "noteout", numinlets: 3, numoutlets: 0, outlettype: [], patching_rect: nextPatchPos(52) });
const bendout = addBox({ text: "bendout", numinlets: 2, numoutlets: 0, outlettype: [], patching_rect: nextPatchPos(55) });
const touchout = addBox({ text: "touchout", numinlets: 2, numoutlets: 0, outlettype: [], patching_rect: nextPatchPos(58) });
// route outlet 0 (ctlout) → ctlout: ccNum value channel
addLine(midiRoute, 0, ctlout, 0);
// route outlet 1 (noteon) → noteout: pitch velocity channel
addLine(midiRoute, 1, noteout, 0);
// route outlet 2 (noteoff) → noteout (velocity 0): pitch 0 channel
addLine(midiRoute, 2, noteout, 0);
// route outlet 3 (bend) → bendout: value channel
addLine(midiRoute, 3, bendout, 0);
// route outlet 4 (touch) → touchout: value channel
addLine(midiRoute, 4, touchout, 0);
// Keep midiout for midiin passthrough
const midiout = addBox({ text: "midiout", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: nextPatchPos(55) });
patchX = 200; patchY = 30;
addLine(midiin, 0, midiout, 0);

// MIDI monitor for aftertouch & pitch bend
patchX = 30; patchY = 50;
const midiMonitor = addBox({ text: "js medusa-midi-monitor.js", numoutlets: 3, outlettype: ["", "", ""], patching_rect: nextPatchPos(190) });
addLine(midiin, 0, midiMonitor, 0);

const atSpeedlim = addBox({ text: "speedlim 50", patching_rect: nextPatchPos(80) });
addLine(midiMonitor, 0, atSpeedlim, 0);
const pbSpeedlim = addBox({ text: "speedlim 50", patching_rect: nextPatchPos(80) });
addLine(midiMonitor, 1, pbSpeedlim, 0);
const ccSpeedlim = addBox({ text: "speedlim 50", patching_rect: nextPatchPos(80) });
addLine(midiMonitor, 2, ccSpeedlim, 0);

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 2: Transport & Clock
// ═══════════════════════════════════════════════════════════════════════════════
const transport = addBox({ text: "transport", numoutlets: 8, outlettype: ["int", "", "int", "int", "int", "", "int", "float"], patching_rect: nextPatchPos(65) });
const metro = addBox({ text: "metro 16n @quantize 16n @active 0", numinlets: 2, patching_rect: nextPatchPos(210) });
addLine(transport, 0, metro, 0);

// seq On/Off toggle is now inside the SEQ bpatcher; gate wired later after panel build
const gate = addBox({ text: "gate", numinlets: 2, patching_rect: nextPatchPos(36) });
addLine(metro, 0, gate, 1);

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 3: Sequencer Engine
// ═══════════════════════════════════════════════════════════════════════════════
patchX = 200; patchY = 120;
const seqEngine = addBox({ text: "js medusa-sequencer-engine.js", numoutlets: 3, outlettype: ["", "", ""], patching_rect: nextPatchPos(195) });
addLine(gate, 0, seqEngine, 0);
addLine(seqEngine, 0, midiRoute, 0);

const seqStatusRoute = addBox({ text: "route position playing channel length mode swing patternJSON", numoutlets: 8, outlettype: ["", "", "", "", "", "", "", ""], patching_rect: nextPatchPos(460) });
addLine(seqEngine, 2, seqStatusRoute, 0);

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 4: Grid UI
// ═══════════════════════════════════════════════════════════════════════════════
patchX = 200; patchY = 180;
const gridUI = addBox({
  maxclass: "jsui", numoutlets: 2, outlettype: ["", ""],
  patching_rect: [200, 180, 122, 122],
  presentation: 1, presentation_rect: [M, GRID_TOP, GRID_SZ, GRID_SZ],
  varname: "seq_grid",
  filename: "medusa-grid-ui.js", jsarguments: "",
  extra: { parameter_enable: 0 },
});
addLine(seqEngine, 1, gridUI, 0);
addLine(gridUI, 0, seqEngine, 0);

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 5: Parameter Editor
// ═══════════════════════════════════════════════════════════════════════════════
patchX = 600; patchY = 120;
const paramEditor = addBox({ text: "js medusa-param-editor.js", numoutlets: 3, outlettype: ["", "", ""], patching_rect: nextPatchPos(175) });
addLine(gridUI, 1, paramEditor, 0);
addLine(paramEditor, 0, midiRoute, 0);
addLine(paramEditor, 1, seqEngine, 0);

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 6: Pattern Storage
// ═══════════════════════════════════════════════════════════════════════════════
patchX = 600; patchY = 200;
const patternStorage = addBox({ text: "js medusa-pattern-storage.js", numoutlets: 2, outlettype: ["", ""], patching_rect: nextPatchPos(185) });
addLine(patternStorage, 0, seqEngine, 0);
const patStorageRoute = addBox({ text: "route saved loaded empty error slotStatus currentSlot", numoutlets: 7, outlettype: ["", "", "", "", "", "", ""], patching_rect: nextPatchPos(380) });
addLine(patternStorage, 1, patStorageRoute, 0);

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 7: Dict Objects
// ═══════════════════════════════════════════════════════════════════════════════
patchX = 30; patchY = 700;
addBox({ text: "dict medusa_cc_map @import_json medusa-cc-map.json", numinlets: 2, numoutlets: 4, outlettype: ["", "", "", ""], patching_rect: nextPatchPos(310) });
addBox({ text: "dict medusa_scales @import_json medusa-scales.json", numinlets: 2, numoutlets: 4, outlettype: ["", "", "", ""], patching_rect: nextPatchPos(300) });
addBox({ text: "dict medusa_patterns", numinlets: 2, numoutlets: 4, outlettype: ["", "", "", ""], patching_rect: nextPatchPos(126) });

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 8: Global Controls — Row 1 (Title + CH only; seq controls moved to SEQ tab)
// ═══════════════════════════════════════════════════════════════════════════════
patchX = 500; patchY = 30;

addComment("MEDUSA CONTROL", [M, R1 - 1, 125, 14], { fontsize: 11, fontface: 1, textcolor: [0.9, 0.9, 0.9, 1] });

// CH
addComment("CH", [PX, R1 + 1, 16, 10], { fontsize: 8 });
const chMenu = addBox({
  maxclass: "live.menu", numoutlets: 3, outlettype: ["", "", "float"],
  patching_rect: nextPatchPos(80),
  presentation: 1, presentation_rect: [PX + 16, R1, 36, 14],
  varname: "midi_channel", parameter_enable: 1,
  saved_attribute_attributes: livePar("MIDI Channel", "CH", { type: 2, enumvals: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16"] }),
});
const chPlus1 = addBox({ text: "+ 1", numinlets: 2, outlettype: ["int"], patching_rect: nextPatchPos(32) });
const chPrepend = addBox({ text: "prepend channel", patching_rect: nextPatchPos(100) });
addLine(chMenu, 0, chPlus1, 0);
addLine(chPlus1, 0, chPrepend, 0);
addLine(chPrepend, 0, seqEngine, 0);
addLine(chPrepend, 0, paramEditor, 0);

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 8b: Global Controls — Row 2
// ═══════════════════════════════════════════════════════════════════════════════
patchX = 500; patchY = 70;

addComment("Swing", [135, R2 + 1, 30, 10], { fontsize: 8 });
const swingBox = addBox({
  maxclass: "live.numbox", numoutlets: 2, outlettype: ["", "float"],
  patching_rect: nextPatchPos(44),
  presentation: 1, presentation_rect: [165, R2, 28, 14],
  varname: "swing", parameter_enable: 1,
  saved_attribute_attributes: livePar("Swing", "Sw", { min: 25, max: 75, initial: 50 }),
});
const swingPrepend = addBox({ text: "prepend swing", patching_rect: nextPatchPos(90) });
addLine(swingBox, 0, swingPrepend, 0);
addLine(swingPrepend, 0, seqEngine, 0);

addComment("Drone", [200, R2 + 1, 30, 10], { fontsize: 8 });
const droneToggle = addBox({
  maxclass: "live.toggle", numoutlets: 1,
  patching_rect: nextPatchPos(30),
  presentation: 1, presentation_rect: [232, R2, 14, 14],
  varname: "drone_mode", parameter_enable: 1,
  saved_attribute_attributes: livePar("Drone", "Drone"),
});
const dronePrepend = addBox({ text: "prepend drone", patching_rect: nextPatchPos(88) });
addLine(droneToggle, 0, dronePrepend, 0);
addLine(dronePrepend, 0, seqEngine, 0);

addComment("P-Lock", [252, R2 + 1, 32, 10], { fontsize: 8 });
const plockToggle = addBox({
  maxclass: "live.toggle", numoutlets: 1,
  patching_rect: nextPatchPos(30),
  presentation: 1, presentation_rect: [285, R2, 14, 14],
  varname: "plock_record", parameter_enable: 1,
  saved_attribute_attributes: livePar("P-Lock Rec", "PLock"),
});
const plockPrepend = addBox({ text: "prepend paramLockRecord", patching_rect: nextPatchPos(148) });
addLine(plockToggle, 0, plockPrepend, 0);
addLine(plockPrepend, 0, paramEditor, 0);

addComment("Pat", [320, R2 + 1, 18, 10], { fontsize: 8 });
const patSlot = addBox({
  maxclass: "live.menu", numoutlets: 3, outlettype: ["", "", "float"],
  patching_rect: nextPatchPos(80),
  presentation: 1, presentation_rect: [338, R2, 36, 14],
  varname: "pattern_slot", parameter_enable: 1,
  saved_attribute_attributes: livePar("Pattern", "Pat", { type: 2, enumvals: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16"] }),
});
const patPrepend = addBox({ text: "prepend selectSlot", patching_rect: nextPatchPos(114) });
addLine(patSlot, 0, patPrepend, 0);
addLine(patPrepend, 0, patternStorage, 0);

const saveBtn = addBox({
  maxclass: "live.button", numoutlets: 1,
  patching_rect: nextPatchPos(20),
  presentation: 1, presentation_rect: [380, R2, 14, 14],
  varname: "save_btn", parameter_enable: 1,
  saved_attribute_attributes: livePar("Save", "Save"),
});
addComment("Sv", [395, R2 + 1, 12, 10], { fontsize: 8 });
const saveTrigger = addBox({ text: "t b", outlettype: ["bang"], patching_rect: nextPatchPos(28) });
const saveMsg = addBox({ maxclass: "message", text: "getPatternJSON", numinlets: 2, patching_rect: nextPatchPos(100) });
addLine(saveBtn, 0, saveTrigger, 0);
addLine(saveTrigger, 0, saveMsg, 0);
addLine(saveMsg, 0, seqEngine, 0);

const savePrepend = addBox({ text: "prepend saveCurrent", patching_rect: nextPatchPos(126) });
addLine(seqStatusRoute, 6, savePrepend, 0);
addLine(savePrepend, 0, patternStorage, 0);

const loadBtn = addBox({
  maxclass: "live.button", numoutlets: 1,
  patching_rect: nextPatchPos(20),
  presentation: 1, presentation_rect: [412, R2, 14, 14],
  varname: "load_btn", parameter_enable: 1,
  saved_attribute_attributes: livePar("Load", "Load"),
});
addComment("Ld", [427, R2 + 1, 12, 10], { fontsize: 8 });
const loadPrepend = addBox({ text: "prepend loadCurrent", patching_rect: nextPatchPos(122) });
addLine(loadBtn, 0, loadPrepend, 0);
addLine(loadPrepend, 0, patternStorage, 0);

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 9: Category Tabs (8 tabs)
// ═══════════════════════════════════════════════════════════════════════════════
const CATEGORIES = ["SEQ", "OSC", "FILTER", "AMP", "ENV", "LFO", "MIX", "MOD"];

patchX = 200; patchY = 350;
const paramTab = addBox({
  maxclass: "live.tab", numoutlets: 3, outlettype: ["", "", "float"],
  patching_rect: nextPatchPos(480),
  presentation: 1, presentation_rect: [PX, TAB_Y, PW, TAB_H],
  varname: "param_tab", parameter_enable: 1,
  num_lines_patching: 1, num_lines_presentation: 1,
  saved_attribute_attributes: livePar("Category", "Cat", { type: 2, enumvals: CATEGORIES, order: 903 }),
});

const thisPatcher = addBox({ text: "thispatcher", numoutlets: 2, outlettype: ["", ""], patching_rect: nextPatchPos(76) });
const tabSel = addBox({ text: "sel 0 1 2 3 4 5 6 7", numoutlets: 9, outlettype: ["bang", "bang", "bang", "bang", "bang", "bang", "bang", "bang", ""], patching_rect: nextPatchPos(240) });
addLine(paramTab, 0, tabSel, 0);

patchX = 30; patchY = 400;
for (let i = 0; i < 8; i++) {
  let msgText = "";
  for (let j = 0; j < 8; j++) {
    const sn = "panel_" + CATEGORIES[j].toLowerCase();
    msgText += `script ${j === i ? "show" : "hide"} ${sn}, `;
  }
  // Show seq_grid only when SEQ tab (i=0) is selected
  msgText += `script ${i === 0 ? "show" : "hide"} seq_grid`;
  const msgId = addBox({ maxclass: "message", text: msgText, numinlets: 2, patching_rect: [30 + i * 145, 410, 140, 22] });
  addLine(tabSel, i, msgId, 0);
  addLine(msgId, 0, thisPatcher, 0);
}

// Loadbang → int 0 → tabSel to trigger initial tab visibility on device load
patchX = 30; patchY = 370;
const mainLoadbang = addBox({ text: "loadbang", numoutlets: 1, outlettype: ["bang"], patching_rect: nextPatchPos(56) });
const mainInt0 = addBox({ text: "int 0", numoutlets: 1, outlettype: ["int"], patching_rect: nextPatchPos(36) });
addLine(mainLoadbang, 0, mainInt0, 0);
addLine(mainInt0, 0, tabSel, 0);

// ═══════════════════════════════════════════════════════════════════════════════
// STEP 10: Build Category Panel bpatchers
// ═══════════════════════════════════════════════════════════════════════════════

// Category background colors (RGBA, subtle tinted)
const CAT_COLORS = {
  SEQ:    [0.15, 0.15, 0.15, 1],
  OSC:    [0.12, 0.15, 0.22, 1],   // blue tint
  FILTER: [0.22, 0.13, 0.13, 1],   // red tint
  AMP:    [0.20, 0.17, 0.10, 1],   // amber tint
  ENV:    [0.20, 0.17, 0.10, 1],   // amber tint
  LFO:    [0.17, 0.12, 0.22, 1],   // purple tint
  MIX:    [0.12, 0.18, 0.12, 1],   // green tint
  MOD:    [0.12, 0.18, 0.18, 1],   // cyan tint
};

// ── SEQ Panel (On/Off, Mode, Len, Root, Scale + hint text) ──────────────────
function buildSeqPanel() {
  alignBankBoundary(); // SEQ starts on a clean bank boundary
  const ctx = createSubPatcherContext();

  // 5 outlets: 0=on/off, 1=mode, 2=length, 3=root, 4=scale
  const outOnOff = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [50, 500, 25, 25] });
  const outMode = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [120, 500, 25, 25] });
  const outLen = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [190, 500, 25, 25] });
  const outRoot = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [260, 500, 25, 25] });
  const outScale = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [330, 500, 25, 25] });

  // Row of seq controls at top of panel
  let dx = 10;
  const cy = 8;

  // On/Off toggle
  ctx.sComment("On/Off", [dx, cy + 1, 30, LABEL_H], { fontsize: 8 });
  dx += 32;
  const seqOnOff = ctx.sBox({
    maxclass: "live.toggle", numoutlets: 1, outlettype: [""],
    patching_rect: [dx, cy, TOGGLE_W, TOGGLE_H],
    presentation: 1, presentation_rect: [dx, cy, TOGGLE_W, TOGGLE_H],
    varname: "seq_enabled", parameter_enable: 1,
    saved_attribute_attributes: livePar("Seq On/Off", "On/Off"),
  });
  ctx.sLine(seqOnOff, 0, outOnOff, 0);
  dx += TOGGLE_W + 16;

  // Mode menu
  ctx.sComment("Mode", [dx, cy + 1, 26, LABEL_H], { fontsize: 8 });
  dx += 28;
  const seqMode = ctx.sBox({
    maxclass: "live.menu", numoutlets: 3, outlettype: ["", "", "float"],
    patching_rect: [dx, cy, 64, MENU_H],
    presentation: 1, presentation_rect: [dx, cy, 64, MENU_H],
    varname: "seq_mode", parameter_enable: 1,
    saved_attribute_attributes: livePar("Seq Mode", "Mode", { type: 2, enumvals: ["Forward", "Backward", "PingPong", "Random"] }),
  });
  ctx.sLine(seqMode, 0, outMode, 0);
  dx += 64 + 16;

  // Len numbox
  ctx.sComment("Len", [dx, cy + 1, 18, LABEL_H], { fontsize: 8 });
  dx += 20;
  const seqLen = ctx.sBox({
    maxclass: "live.numbox", numoutlets: 2, outlettype: ["", "float"],
    patching_rect: [dx, cy, 30, MENU_H],
    presentation: 1, presentation_rect: [dx, cy, 30, MENU_H],
    varname: "seq_length", parameter_enable: 1,
    saved_attribute_attributes: livePar("Seq Length", "Len", { min: 1, max: 64, initial: 16 }),
  });
  ctx.sLine(seqLen, 0, outLen, 0);
  dx += 30 + 16;

  // Root numbox
  ctx.sComment("Root", [dx, cy + 1, 22, LABEL_H], { fontsize: 8 });
  dx += 24;
  const seqRoot = ctx.sBox({
    maxclass: "live.numbox", numoutlets: 2, outlettype: ["", "float"],
    patching_rect: [dx, cy, 30, MENU_H],
    presentation: 1, presentation_rect: [dx, cy, 30, MENU_H],
    varname: "root_note", parameter_enable: 1,
    saved_attribute_attributes: livePar("Root Note", "Root", { min: 0, max: 127, initial: 48 }),
  });
  ctx.sLine(seqRoot, 0, outRoot, 0);
  dx += 30 + 16;

  // Scale menu
  ctx.sComment("Scale", [dx, cy + 1, 26, LABEL_H], { fontsize: 8 });
  dx += 28;
  const seqScale = ctx.sBox({
    maxclass: "live.menu", numoutlets: 3, outlettype: ["", "", "float"],
    patching_rect: [dx, cy, 72, MENU_H],
    presentation: 1, presentation_rect: [dx, cy, 72, MENU_H],
    varname: "scale_select", parameter_enable: 1,
    saved_attribute_attributes: livePar("Scale", "Scale", { type: 2, enumvals: [
      "Off", "Chromatic", "Minor", "Major", "Dorian", "Lydian", "LydMin", "Locrian", "Phrygian", "PhrygDom", "Mixolydian", "MeloMin", "HarmMin", "BeBopMaj", "BeBopDor", "BeBopMix", "BluesMin", "BluesMaj", "PentaMin", "PentaMaj", "HungMin", "Ukrainian", "Marva", "Todi", "WholeTn", "Dim", "SLocrian", "Hirajoshi", "InSen", "Yo", "Iwato", "WhlHalf", "Kumoi", "Overtone", "DoubHarm", "Indian", "Gypsy", "NeapoMaj", "NeapoMin", "Enigmatic",
    ] }),
  });
  ctx.sLine(seqScale, 0, outScale, 0);

  // Hint text
  ctx.sComment("Select a step in the grid to edit", [10, 40, 250, 14], { fontsize: 9, textcolor: [0.45, 0.45, 0.45, 1] });

  return ctx.finalize(0);
}

// ── OSC Panel (33 params: Osc1-6 × 4 + 9 global) ───────────────────────────
function buildOscPanel() {
  alignBankBoundary(); // OSC starts on a clean bank boundary
  const ctx = createSubPatcherContext();
  const outId = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [400, 500, 25, 25] });

  // Sub-tab: Osc1-6 + Global
  const subTabLabels = ["Osc1", "Osc2", "Osc3", "Osc4", "Osc5", "Osc6", "Global"];
  const subTab = ctx.sBox({
    maxclass: "live.tab", numoutlets: 3, outlettype: ["", "", "float"],
    patching_rect: [10, 10, PW - 20, SUB_TAB_H],
    presentation: 1, presentation_rect: [10, 2, PW - 20, SUB_TAB_H],
    varname: "osc_subtab", parameter_enable: 1,
    num_lines_patching: 1, num_lines_presentation: 1,
    saved_attribute_attributes: livePar("Osc Select", "OscSel", { type: 2, enumvals: subTabLabels, order: 900 }),
  });

  // thispatcher + sel for sub-tab switching
  const tp = ctx.sBox({ text: "thispatcher", numoutlets: 2, outlettype: ["", ""], patching_rect: [10, 40, 76, 22] });
  const subSel = ctx.sBox({ text: "sel 0 1 2 3 4 5 6", numoutlets: 8, outlettype: ["bang", "bang", "bang", "bang", "bang", "bang", "bang", ""], patching_rect: [100, 40, 200, 22] });
  ctx.sLine(subTab, 0, subSel, 0);

  const params = TAB_PARAMS.OSC;
  const groups = {}; // "osc1".."osc6", "global"

  // Group oscillator params (4 each)
  for (let n = 1; n <= 6; n++) {
    groups["osc" + n] = params.filter(p => p.name.startsWith("Osc" + n + " "));
  }
  // Global: everything else (Play Mode, Glide, FM, Pulse Width, Noise, Wavetable, Sync2, Sync3)
  const oscNamedCCs = new Set();
  for (let n = 1; n <= 6; n++) {
    for (const p of groups["osc" + n]) oscNamedCCs.add(p.cc);
  }
  groups.global = params.filter(p => !oscNamedCCs.has(p.cc));

  const CONTENT_Y = SUB_TAB_H + 8; // controls start below sub-tab
  const allGroupNames = ["osc1", "osc2", "osc3", "osc4", "osc5", "osc6", "global"];

  // Track varnames for show/hide
  const groupVarnames = {};

  for (let gi = 0; gi < allGroupNames.length; gi++) {
    // Each oscillator/group gets its own Push bank
    alignBankBoundary();
    const gName = allGroupNames[gi];
    const gParams = groups[gName];
    groupVarnames[gName] = [];

    // Center the controls horizontally
    const totalW = gParams.length * (DIAL_W + 8);
    const startX = Math.max(4, Math.floor((PW - totalW) / 2));

    for (let pi = 0; pi < gParams.length; pi++) {
      const p = gParams[pi];
      const dx = startX + pi * (DIAL_W + 8);
      const dy = CONTENT_Y + 8;
      const vname = "osc_g" + gi + "_" + pi;

      const dialId = ctx.sDial(p, [dx, dy, DIAL_W, DIAL_H], "osc");
      // Override varname for show/hide
      // Find the box we just added and update its varname
      const lastBox = ctx.subBoxes[ctx.subBoxes.length - 1];
      lastBox.box.varname = vname;
      if (gi > 0) lastBox.box.hidden = 1; // groups 1+ start hidden
      groupVarnames[gName].push(vname);

      const prepId = ctx.sBox({ text: "prepend cc " + p.cc, varname: vname + "_p", hidden: gi > 0 ? 1 : undefined, patching_rect: [dx, dy + DIAL_H + 5, 80, 22] });
      groupVarnames[gName].push(vname + "_p");
      ctx.sLine(dialId, 0, prepId, 0);
      ctx.sLine(prepId, 0, outId, 0);
    }
  }

  // Build show/hide messages for each sub-tab value
  for (let i = 0; i < 7; i++) {
    let msgText = "";
    for (let j = 0; j < 7; j++) {
      const gName = allGroupNames[j];
      const cmd = (j === i) ? "show" : "hide";
      for (const vn of groupVarnames[gName]) {
        msgText += `script ${cmd} ${vn}, `;
      }
    }
    msgText = msgText.replace(/, $/, "");
    const msgId = ctx.sBox({ maxclass: "message", text: msgText, numinlets: 2, patching_rect: [10 + i * 110, 70, 105, 22] });
    ctx.sLine(subSel, i, msgId, 0);
    ctx.sLine(msgId, 0, tp, 0);
  }

  // Loadbang → int 0 → subSel to show group 0 on device load
  const oscLb = ctx.sBox({ text: "loadbang", numoutlets: 1, outlettype: ["bang"], patching_rect: [400, 10, 56, 22] });
  const oscInt0 = ctx.sBox({ text: "int 0", numoutlets: 1, outlettype: ["int"], patching_rect: [400, 35, 36, 22] });
  ctx.sLine(oscLb, 0, oscInt0, 0);
  ctx.sLine(oscInt0, 0, subSel, 0);

  return ctx.finalize(0);
}

// ── FILTER Panel (4 filter + 8 Env2 = 12 params) ────────────────────────────
function buildFilterPanel() {
  alignBankBoundary(); // FILTER starts on a clean bank boundary
  const ctx = createSubPatcherContext();
  const outId = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [400, 500, 25, 25] });

  const filterW = Math.floor(PW * 0.32);

  // Section labels
  ctx.sComment("FILTER", [8, 4, 60, LABEL_H], { fontsize: 9, fontface: 1, textcolor: [0.8, 0.8, 0.8, 1] });
  ctx.sComment("FILTER ENVELOPE", [filterW + 12, 4, 120, LABEL_H], { fontsize: 9, fontface: 1, textcolor: [0.8, 0.8, 0.8, 1] });

  const params = TAB_PARAMS.FILTER;
  const filterParams = params.filter(p => p.name.startsWith("Filter"));
  const env2Params = params.filter(p => p.name.startsWith("Env2"));

  // Filter section: Cutoff, Resonance, Type, Track
  const FILTER_Y = 20;
  for (let i = 0; i < filterParams.length; i++) {
    const p = filterParams[i];
    const dx = 8 + i * (DIAL_W + 6);
    const dy = FILTER_Y;
    const dialId = ctx.sDial(p, [dx, dy, DIAL_W, DIAL_H], "flt");
    const prepId = ctx.sBox({ text: "prepend cc " + p.cc, patching_rect: [dx, dy + DIAL_H + 5, 80, 22] });
    ctx.sLine(dialId, 0, prepId, 0);
    ctx.sLine(prepId, 0, outId, 0);
  }

  // Env2 section: Delay, Attack, Decay, Sustain, Release, Amount, Target, Loop
  alignBankBoundary(); // Env2 starts on a clean bank boundary
  const ENV2_X = filterW + 12;
  // Sort Env2 params in DADSR + Amount + Target + Loop order
  const env2Order = ["Env2 Delay", "Env2 Attack", "Env2 Decay", "Env2 Sustain", "Env2 Release", "Env2 Amount", "Env2 Target", "Env2 Loop"];
  const env2Sorted = env2Order.map(name => env2Params.find(p => p.name === name)).filter(Boolean);

  for (let i = 0; i < env2Sorted.length; i++) {
    const p = env2Sorted[i];
    const dx = ENV2_X + i * (DIAL_W + 6);
    const dy = FILTER_Y;

    if (p.name === "Env2 Target") {
      // Use live.menu for target
      const menuId = ctx.sMenu(p, [dx, dy + 14, MENU_W, MENU_H], "flt", modTargets);
      const prepId = ctx.sBox({ text: "prepend cc " + p.cc, patching_rect: [dx, dy + 34, 80, 22] });
      ctx.sLine(menuId, 0, prepId, 0);
      ctx.sLine(prepId, 0, outId, 0);
      ctx.sComment("Target", [dx, dy + 2, 40, LABEL_H], { fontsize: 8 });
    } else if (p.name === "Env2 Loop") {
      // Use live.toggle for loop
      const toggleId = ctx.sToggle(p, [dx, dy + 14, TOGGLE_W, TOGGLE_H], "flt");
      const prepId = ctx.sBox({ text: "prepend cc " + p.cc, patching_rect: [dx, dy + 34, 80, 22] });
      ctx.sLine(toggleId, 0, prepId, 0);
      ctx.sLine(prepId, 0, outId, 0);
      ctx.sComment("Loop", [dx, dy + 2, 30, LABEL_H], { fontsize: 8 });
    } else {
      const dialId = ctx.sDial(p, [dx, dy, DIAL_W, DIAL_H], "flt");
      const prepId = ctx.sBox({ text: "prepend cc " + p.cc, patching_rect: [dx, dy + DIAL_H + 5, 80, 22] });
      ctx.sLine(dialId, 0, prepId, 0);
      ctx.sLine(prepId, 0, outId, 0);
    }
  }

  return ctx.finalize(0);
}

// ── AMP Panel (8 params: Env1) ───────────────────────────────────────────────
function buildAmpPanel() {
  alignBankBoundary(); // AMP starts on a clean bank boundary
  const ctx = createSubPatcherContext();
  const outId = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [400, 500, 25, 25] });

  ctx.sComment("AMP ENVELOPE", [8, 4, 120, LABEL_H], { fontsize: 9, fontface: 1, textcolor: [0.8, 0.8, 0.8, 1] });

  const params = TAB_PARAMS.AMP;
  const envOrder = ["Env1 Delay", "Env1 Attack", "Env1 Decay", "Env1 Sustain", "Env1 Release", "Env1 Amount", "Env1 Target", "Env1 Loop"];
  const sorted = envOrder.map(name => params.find(p => p.name === name)).filter(Boolean);

  const totalW = sorted.length * (DIAL_W + 12);
  const startX = Math.max(8, Math.floor((PW - totalW) / 2));
  const dy = 22;

  for (let i = 0; i < sorted.length; i++) {
    const p = sorted[i];
    const dx = startX + i * (DIAL_W + 12);

    if (p.name === "Env1 Target") {
      const menuId = ctx.sMenu(p, [dx, dy + 14, MENU_W, MENU_H], "amp", modTargets);
      const prepId = ctx.sBox({ text: "prepend cc " + p.cc, patching_rect: [dx, dy + 34, 80, 22] });
      ctx.sLine(menuId, 0, prepId, 0);
      ctx.sLine(prepId, 0, outId, 0);
      ctx.sComment("Target", [dx, dy + 2, 40, LABEL_H], { fontsize: 8 });
    } else if (p.name === "Env1 Loop") {
      const toggleId = ctx.sToggle(p, [dx, dy + 14, TOGGLE_W, TOGGLE_H], "amp");
      const prepId = ctx.sBox({ text: "prepend cc " + p.cc, patching_rect: [dx, dy + 34, 80, 22] });
      ctx.sLine(toggleId, 0, prepId, 0);
      ctx.sLine(prepId, 0, outId, 0);
      ctx.sComment("Loop", [dx, dy + 2, 30, LABEL_H], { fontsize: 8 });
    } else {
      const dialId = ctx.sDial(p, [dx, dy, DIAL_W, DIAL_H], "amp");
      const prepId = ctx.sBox({ text: "prepend cc " + p.cc, patching_rect: [dx, dy + DIAL_H + 5, 80, 22] });
      ctx.sLine(dialId, 0, prepId, 0);
      ctx.sLine(prepId, 0, outId, 0);
    }
  }

  return ctx.finalize(0);
}

// ── ENV Panel (22 params: Env3 + Env4 + Env5 with sub-tabs) ─────────────────
function buildEnvPanel() {
  alignBankBoundary(); // ENV starts on a clean bank boundary
  const ctx = createSubPatcherContext();
  const outId = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [400, 500, 25, 25] });

  // Sub-tab: Env3, Env4, Env5
  const subTabLabels = ["Env3", "Env4", "Env5"];
  const subTab = ctx.sBox({
    maxclass: "live.tab", numoutlets: 3, outlettype: ["", "", "float"],
    patching_rect: [10, 10, PW - 20, SUB_TAB_H],
    presentation: 1, presentation_rect: [10, 2, PW - 20, SUB_TAB_H],
    varname: "env_subtab", parameter_enable: 1,
    num_lines_patching: 1, num_lines_presentation: 1,
    saved_attribute_attributes: livePar("Env Select", "EnvSel", { type: 2, enumvals: subTabLabels, order: 901 }),
  });

  const tp = ctx.sBox({ text: "thispatcher", numoutlets: 2, outlettype: ["", ""], patching_rect: [10, 40, 76, 22] });
  const subSel = ctx.sBox({ text: "sel 0 1 2", numoutlets: 4, outlettype: ["bang", "bang", "bang", ""], patching_rect: [100, 40, 120, 22] });
  ctx.sLine(subTab, 0, subSel, 0);

  const params = TAB_PARAMS.ENV;
  const CONTENT_Y = SUB_TAB_H + 8;

  const groups = {};
  const groupVarnames = {};

  for (let envN = 3; envN <= 5; envN++) {
    alignBankBoundary(); // Each envelope starts on a clean bank boundary
    const gName = "env" + envN;
    const prefix = "Env" + envN;
    const envParams = params.filter(p => p.name.startsWith(prefix));

    // Order: Delay, Attack, Decay, Sustain, Release, Amount, Target, Loop
    const order = [prefix + " Delay", prefix + " Attack", prefix + " Decay", prefix + " Sustain", prefix + " Release", prefix + " Amount", prefix + " Target", prefix + " Loop"];
    groups[gName] = order.map(name => envParams.find(p => p.name === name)).filter(Boolean);
    groupVarnames[gName] = [];

    const gParams = groups[gName];
    const totalW = gParams.length * (DIAL_W + 12);
    const startX = Math.max(8, Math.floor((PW - totalW) / 2));
    const dy = CONTENT_Y + 10;

    for (let pi = 0; pi < gParams.length; pi++) {
      const p = gParams[pi];
      const dx = startX + pi * (DIAL_W + 12);
      const vname = "env" + envN + "_" + pi;

      const hideGroup = envN > 3; // groups after Env3 start hidden
      if (p.name.endsWith("Target")) {
        const menuId = ctx.sMenu(p, [dx, dy + 14, MENU_W, MENU_H], "env", modTargets);
        ctx.subBoxes[ctx.subBoxes.length - 1].box.varname = vname;
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(vname);
        const prepId = ctx.sBox({ text: "prepend cc " + p.cc, varname: vname + "_p", hidden: hideGroup ? 1 : undefined, patching_rect: [dx, dy + 34, 80, 22] });
        groupVarnames[gName].push(vname + "_p");
        ctx.sLine(menuId, 0, prepId, 0);
        ctx.sLine(prepId, 0, outId, 0);
        const lblId = ctx.sComment("Target", [dx, dy + 2, 40, LABEL_H], { fontsize: 8 });
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(ctx.subBoxes[ctx.subBoxes.length - 1].box.id);
      } else if (p.name.endsWith("Loop")) {
        const toggleId = ctx.sToggle(p, [dx, dy + 14, TOGGLE_W, TOGGLE_H], "env");
        ctx.subBoxes[ctx.subBoxes.length - 1].box.varname = vname;
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(vname);
        const prepId = ctx.sBox({ text: "prepend cc " + p.cc, varname: vname + "_p", hidden: hideGroup ? 1 : undefined, patching_rect: [dx, dy + 34, 80, 22] });
        groupVarnames[gName].push(vname + "_p");
        ctx.sLine(toggleId, 0, prepId, 0);
        ctx.sLine(prepId, 0, outId, 0);
        const lblId = ctx.sComment("Loop", [dx, dy + 2, 30, LABEL_H], { fontsize: 8 });
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(ctx.subBoxes[ctx.subBoxes.length - 1].box.id);
      } else {
        const dialId = ctx.sDial(p, [dx, dy, DIAL_W, DIAL_H], "env");
        ctx.subBoxes[ctx.subBoxes.length - 1].box.varname = vname;
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(vname);
        const prepId = ctx.sBox({ text: "prepend cc " + p.cc, varname: vname + "_p", hidden: hideGroup ? 1 : undefined, patching_rect: [dx, dy + DIAL_H + 5, 80, 22] });
        groupVarnames[gName].push(vname + "_p");
        ctx.sLine(dialId, 0, prepId, 0);
        ctx.sLine(prepId, 0, outId, 0);
      }
    }
  }

  // Build show/hide messages
  const allGroupNames = ["env3", "env4", "env5"];
  for (let i = 0; i < 3; i++) {
    let msgText = "";
    for (let j = 0; j < 3; j++) {
      const gName = allGroupNames[j];
      const cmd = (j === i) ? "show" : "hide";
      for (const vn of groupVarnames[gName]) {
        msgText += `script ${cmd} ${vn}, `;
      }
    }
    msgText = msgText.replace(/, $/, "");
    const msgId = ctx.sBox({ maxclass: "message", text: msgText, numinlets: 2, patching_rect: [10 + i * 250, 70, 240, 22] });
    ctx.sLine(subSel, i, msgId, 0);
    ctx.sLine(msgId, 0, tp, 0);
  }

  // Loadbang → int 0 → subSel to show group 0 on device load
  const envLb = ctx.sBox({ text: "loadbang", numoutlets: 1, outlettype: ["bang"], patching_rect: [400, 10, 56, 22] });
  const envInt0 = ctx.sBox({ text: "int 0", numoutlets: 1, outlettype: ["int"], patching_rect: [400, 35, 36, 22] });
  ctx.sLine(envLb, 0, envInt0, 0);
  ctx.sLine(envInt0, 0, subSel, 0);

  return ctx.finalize(0);
}

// ── LFO Panel (25 params: LFO1-5 × 5 with sub-tabs) ────────────────────────
function buildLfoPanel() {
  alignBankBoundary(); // LFO starts on a clean bank boundary
  const ctx = createSubPatcherContext();
  const outId = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [400, 500, 25, 25] });

  // Sub-tab: LFO1-5
  const subTabLabels = ["LFO1", "LFO2", "LFO3", "LFO4", "LFO5"];
  const subTab = ctx.sBox({
    maxclass: "live.tab", numoutlets: 3, outlettype: ["", "", "float"],
    patching_rect: [10, 10, PW - 20, SUB_TAB_H],
    presentation: 1, presentation_rect: [10, 2, PW - 20, SUB_TAB_H],
    varname: "lfo_subtab", parameter_enable: 1,
    num_lines_patching: 1, num_lines_presentation: 1,
    saved_attribute_attributes: livePar("LFO Select", "LFOSel", { type: 2, enumvals: subTabLabels, order: 902 }),
  });

  const tp = ctx.sBox({ text: "thispatcher", numoutlets: 2, outlettype: ["", ""], patching_rect: [10, 40, 76, 22] });
  const subSel = ctx.sBox({ text: "sel 0 1 2 3 4", numoutlets: 6, outlettype: ["bang", "bang", "bang", "bang", "bang", ""], patching_rect: [100, 40, 160, 22] });
  ctx.sLine(subTab, 0, subSel, 0);

  const params = TAB_PARAMS.LFO;
  const CONTENT_Y = SUB_TAB_H + 8;

  const groups = {};
  const groupVarnames = {};

  for (let lfoN = 1; lfoN <= 5; lfoN++) {
    alignBankBoundary(); // Each LFO gets its own Push bank
    const gName = "lfo" + lfoN;
    const prefix = "LFO" + lfoN;
    const lfoParams = params.filter(p => p.name.startsWith(prefix));

    // Order: Rate, Wave, Amount, Target, Sync
    const order = [prefix + " Rate", prefix + " Wave", prefix + " Amount", prefix + " Target", prefix + " Sync"];
    groups[gName] = order.map(name => lfoParams.find(p => p.name === name)).filter(Boolean);
    groupVarnames[gName] = [];

    const gParams = groups[gName];
    const totalW = gParams.length * (DIAL_W + 20);
    const startX = Math.max(8, Math.floor((PW - totalW) / 2));
    const dy = CONTENT_Y + 10;

    for (let pi = 0; pi < gParams.length; pi++) {
      const p = gParams[pi];
      const dx = startX + pi * (DIAL_W + 20);
      const vname = "lfo" + lfoN + "_" + pi;

      const hideGroup = lfoN > 1; // groups after LFO1 start hidden
      if (p.name.endsWith("Target")) {
        const menuId = ctx.sMenu(p, [dx, dy + 14, MENU_W, MENU_H], "lfo", modTargets);
        ctx.subBoxes[ctx.subBoxes.length - 1].box.varname = vname;
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(vname);
        const prepId = ctx.sBox({ text: "prepend cc " + p.cc, varname: vname + "_p", hidden: hideGroup ? 1 : undefined, patching_rect: [dx, dy + 34, 80, 22] });
        groupVarnames[gName].push(vname + "_p");
        ctx.sLine(menuId, 0, prepId, 0);
        ctx.sLine(prepId, 0, outId, 0);
        const lblId = ctx.sComment("Target", [dx, dy + 2, 40, LABEL_H], { fontsize: 8 });
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(ctx.subBoxes[ctx.subBoxes.length - 1].box.id);
      } else if (p.name.endsWith("Sync")) {
        const toggleId = ctx.sToggle(p, [dx, dy + 14, TOGGLE_W, TOGGLE_H], "lfo");
        ctx.subBoxes[ctx.subBoxes.length - 1].box.varname = vname;
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(vname);
        const prepId = ctx.sBox({ text: "prepend cc " + p.cc, varname: vname + "_p", hidden: hideGroup ? 1 : undefined, patching_rect: [dx, dy + 34, 80, 22] });
        groupVarnames[gName].push(vname + "_p");
        ctx.sLine(toggleId, 0, prepId, 0);
        ctx.sLine(prepId, 0, outId, 0);
        const lblId = ctx.sComment("Sync", [dx, dy + 2, 30, LABEL_H], { fontsize: 8 });
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(ctx.subBoxes[ctx.subBoxes.length - 1].box.id);
      } else {
        const dialId = ctx.sDial(p, [dx, dy, DIAL_W, DIAL_H], "lfo");
        ctx.subBoxes[ctx.subBoxes.length - 1].box.varname = vname;
        if (hideGroup) ctx.subBoxes[ctx.subBoxes.length - 1].box.hidden = 1;
        groupVarnames[gName].push(vname);
        const prepId = ctx.sBox({ text: "prepend cc " + p.cc, varname: vname + "_p", hidden: hideGroup ? 1 : undefined, patching_rect: [dx, dy + DIAL_H + 5, 80, 22] });
        groupVarnames[gName].push(vname + "_p");
        ctx.sLine(dialId, 0, prepId, 0);
        ctx.sLine(prepId, 0, outId, 0);
      }
    }
  }

  // Build show/hide messages
  const allGroupNames = ["lfo1", "lfo2", "lfo3", "lfo4", "lfo5"];
  for (let i = 0; i < 5; i++) {
    let msgText = "";
    for (let j = 0; j < 5; j++) {
      const gName = allGroupNames[j];
      const cmd = (j === i) ? "show" : "hide";
      for (const vn of groupVarnames[gName]) {
        msgText += `script ${cmd} ${vn}, `;
      }
    }
    msgText = msgText.replace(/, $/, "");
    const msgId = ctx.sBox({ maxclass: "message", text: msgText, numinlets: 2, patching_rect: [10 + i * 160, 70, 155, 22] });
    ctx.sLine(subSel, i, msgId, 0);
    ctx.sLine(msgId, 0, tp, 0);
  }

  // Loadbang → int 0 → subSel to show group 0 on device load
  const lfoLb = ctx.sBox({ text: "loadbang", numoutlets: 1, outlettype: ["bang"], patching_rect: [400, 10, 56, 22] });
  const lfoInt0 = ctx.sBox({ text: "int 0", numoutlets: 1, outlettype: ["int"], patching_rect: [400, 35, 36, 22] });
  ctx.sLine(lfoLb, 0, lfoInt0, 0);
  ctx.sLine(lfoInt0, 0, subSel, 0);

  return ctx.finalize(0);
}

// ── MIX Panel (7 params) ────────────────────────────────────────────────────
function buildMixPanel() {
  alignBankBoundary(); // MIX starts on a clean bank boundary
  const ctx = createSubPatcherContext();
  const outId = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [400, 500, 25, 25] });

  ctx.sComment("MIXER", [8, 4, 60, LABEL_H], { fontsize: 9, fontface: 1, textcolor: [0.8, 0.8, 0.8, 1] });

  const params = TAB_PARAMS.MIX;
  // Order: Osc1A, Osc2A, Osc3A, Noise, Osc1D, Osc2D, Osc3D
  const mixOrder = ["Mixer Osc1 Analog", "Mixer Osc2 Analog", "Mixer Osc3 Analog", "Mixer Noise", "Mixer Osc1 Digital", "Mixer Osc2 Digital", "Mixer Osc3 Digital"];
  const sorted = mixOrder.map(name => params.find(p => p.name === name)).filter(Boolean);

  const totalW = sorted.length * (DIAL_W + 16);
  const startX = Math.max(8, Math.floor((PW - totalW) / 2));
  const dy = 22;

  // Section labels
  ctx.sComment("— ANALOG —", [startX, dy - 2, 120, LABEL_H], { fontsize: 8, textcolor: [0.55, 0.55, 0.55, 1] });
  ctx.sComment("— DIGITAL —", [startX + 4 * (DIAL_W + 16), dy - 2, 120, LABEL_H], { fontsize: 8, textcolor: [0.55, 0.55, 0.55, 1] });

  for (let i = 0; i < sorted.length; i++) {
    const p = sorted[i];
    const dx = startX + i * (DIAL_W + 16);
    const dialId = ctx.sDial(p, [dx, dy + 8, DIAL_W, DIAL_H], "mix");
    const prepId = ctx.sBox({ text: "prepend cc " + p.cc, patching_rect: [dx, dy + DIAL_H + 13, 80, 22] });
    ctx.sLine(dialId, 0, prepId, 0);
    ctx.sLine(prepId, 0, outId, 0);
  }

  return ctx.finalize(0);
}

// ── MOD Panel (5 params + MIDI monitor inputs) ──────────────────────────────
function buildModPanel() {
  alignBankBoundary(); // MOD starts on a clean bank boundary
  const ctx = createSubPatcherContext();
  // MOD panel needs an inlet for MIDI monitor data + an outlet for CC output
  const inId = ctx.sBox({ maxclass: "inlet", numinlets: 0, numoutlets: 1, outlettype: [""], patching_rect: [10, 5, 25, 25] });
  const outId = ctx.sBox({ maxclass: "outlet", numinlets: 1, numoutlets: 0, outlettype: [], patching_rect: [400, 500, 25, 25] });

  ctx.sComment("MODULATION", [8, 4, 100, LABEL_H], { fontsize: 9, fontface: 1, textcolor: [0.8, 0.8, 0.8, 1] });

  const params = TAB_PARAMS.MOD;
  // MOD params: Target Y Value (CC1), Sustain (CC64), Target X Select (CC116),
  //             Target Y Select (CC117), Target Z Select (CC118)

  const dy = 22;
  let dx = 20;

  // Y Value (CC1) — live.dial
  const yParam = params.find(p => p.cc === 1);
  if (yParam) {
    const dialId = ctx.sDial(yParam, [dx, dy, DIAL_W, DIAL_H], "mod");
    const prepId = ctx.sBox({ text: "prepend cc 1", patching_rect: [dx, dy + DIAL_H + 5, 80, 22] });
    ctx.sLine(dialId, 0, prepId, 0);
    ctx.sLine(prepId, 0, outId, 0);
    // Store dial varname for MIDI monitor set messages
    const yDialVname = ctx.subBoxes[ctx.subBoxes.length - 2].box.varname; // the dial box
    dx += DIAL_W + 16;
  }

  // Sustain (CC64) — live.toggle
  const susParam = params.find(p => p.cc === 64);
  if (susParam) {
    ctx.sComment("Sustain", [dx, dy + 2, 48, LABEL_H], { fontsize: 8 });
    const toggleId = ctx.sToggle(susParam, [dx + 12, dy + 14, TOGGLE_W, TOGGLE_H], "mod");
    const prepId = ctx.sBox({ text: "prepend cc 64", patching_rect: [dx, dy + 34, 80, 22] });
    ctx.sLine(toggleId, 0, prepId, 0);
    ctx.sLine(prepId, 0, outId, 0);
    dx += DIAL_W + 16;
  }

  // Target X (CC116) — live.menu
  const txParam = params.find(p => p.cc === 116);
  if (txParam) {
    ctx.sComment("Target X", [dx, dy + 2, 52, LABEL_H], { fontsize: 8 });
    const menuId = ctx.sMenu(txParam, [dx, dy + 14, MENU_W, MENU_H], "mod", modTargets);
    const prepId = ctx.sBox({ text: "prepend cc 116", patching_rect: [dx, dy + 34, 80, 22] });
    ctx.sLine(menuId, 0, prepId, 0);
    ctx.sLine(prepId, 0, outId, 0);
    dx += MENU_W + 16;
  }

  // Target Y (CC117) — live.menu
  const tyParam = params.find(p => p.cc === 117);
  if (tyParam) {
    ctx.sComment("Target Y", [dx, dy + 2, 52, LABEL_H], { fontsize: 8 });
    const menuId = ctx.sMenu(tyParam, [dx, dy + 14, MENU_W, MENU_H], "mod", modTargets);
    const prepId = ctx.sBox({ text: "prepend cc 117", patching_rect: [dx, dy + 34, 80, 22] });
    ctx.sLine(menuId, 0, prepId, 0);
    ctx.sLine(prepId, 0, outId, 0);
    dx += MENU_W + 16;
  }

  // Target Z (CC118) — live.menu
  const tzParam = params.find(p => p.cc === 118);
  if (tzParam) {
    ctx.sComment("Target Z", [dx, dy + 2, 52, LABEL_H], { fontsize: 8 });
    const menuId = ctx.sMenu(tzParam, [dx, dy + 14, MENU_W, MENU_H], "mod", modTargets);
    const prepId = ctx.sBox({ text: "prepend cc 118", patching_rect: [dx, dy + 34, 80, 22] });
    ctx.sLine(menuId, 0, prepId, 0);
    ctx.sLine(prepId, 0, outId, 0);
    dx += MENU_W + 16;
  }

  // Route MIDI monitor input: "route setaftertouch setpitchbend setcc"
  // These come from the MIDI monitor via the inlet and are used
  // for display purposes (updating the Y Value dial from external MIDI)
  const routeId = ctx.sBox({ text: "route setaftertouch setpitchbend setcc", numoutlets: 4, outlettype: ["", "", "", ""], patching_rect: [10, 40, 250, 22] });
  ctx.sLine(inId, 0, routeId, 0);

  return ctx.finalize(1);
}

// ── Build all panels ─────────────────────────────────────────────────────────
const panelBuilders = {
  SEQ: buildSeqPanel,
  OSC: buildOscPanel,
  FILTER: buildFilterPanel,
  AMP: buildAmpPanel,
  ENV: buildEnvPanel,
  LFO: buildLfoPanel,
  MIX: buildMixPanel,
  MOD: buildModPanel,
};

patchX = 30; patchY = 500;
const panelIds = {};
for (let ci = 0; ci < CATEGORIES.length; ci++) {
  const cat = CATEGORIES[ci];
  const scriptName = "panel_" + cat.toLowerCase();
  const subPatch = panelBuilders[cat]();

  const numinlets = (cat === "MOD") ? 1 : 0;
  // SEQ has 5 outlets (on/off, mode, length, root, scale); others have 1
  const numoutlets = (cat === "SEQ") ? 5 : 1;
  const outlettype = (cat === "SEQ") ? ["", "", "", "", ""] : [""];

  // Panels 1-7 start hidden; panel 0 (SEQ) starts visible
  const panelId = addBox({
    maxclass: "bpatcher",
    numinlets: numinlets, numoutlets: numoutlets, outlettype: outlettype,
    patching_rect: [30 + ci * 120, 520, PW, DH],
    presentation: 1, presentation_rect: [PX, DY, PW, DH],
    varname: scriptName,
    embed: 1,
    bgmode: 0,
    border: 0,
    clickthrough: 0,
    offset: [0, 0],
    hidden: ci > 0 ? 1 : 0,
    patcher: subPatch,
  });

  if (cat !== "SEQ") {
    // Wire panel outlet → param editor
    addLine(panelId, 0, paramEditor, 0);
  }
  panelIds[cat] = panelId;
}

// Wire SEQ panel outlets to seqEngine
// Outlet 0: On/Off → gate inlet 0
addLine(panelIds.SEQ, 0, gate, 0);
// Outlet 1: Mode → prepend mode → seqEngine
patchX = 30; patchY = 560;
const modePrepend = addBox({ text: "prepend mode", patching_rect: nextPatchPos(84) });
addLine(panelIds.SEQ, 1, modePrepend, 0);
addLine(modePrepend, 0, seqEngine, 0);
// Outlet 2: Length → prepend length → seqEngine
const lenPrepend = addBox({ text: "prepend length", patching_rect: nextPatchPos(92) });
addLine(panelIds.SEQ, 2, lenPrepend, 0);
addLine(lenPrepend, 0, seqEngine, 0);
// Outlet 3: Root → prepend root → seqEngine
const rootPrepend = addBox({ text: "prepend root", patching_rect: nextPatchPos(80) });
addLine(panelIds.SEQ, 3, rootPrepend, 0);
addLine(rootPrepend, 0, seqEngine, 0);
// Outlet 4: Scale → prepend scale → seqEngine
const scalePrepend = addBox({ text: "prepend scale", patching_rect: nextPatchPos(86) });
addLine(panelIds.SEQ, 4, scalePrepend, 0);
addLine(scalePrepend, 0, seqEngine, 0);

// Wire MIDI monitor into MOD panel
if (panelIds.MOD) {
  addLine(atSpeedlim, 0, panelIds.MOD, 0);
  addLine(pbSpeedlim, 0, panelIds.MOD, 0);
  addLine(ccSpeedlim, 0, panelIds.MOD, 0);
}

// ═══════════════════════════════════════════════════════════════════════════════
// Push 2 Parameter Banks — Empty (auto-discover)
// Push 2 Parameter Banks — empty triggers auto-discover
function buildParameterBanks() {
  return {
    0: {
      index: 0,
      name: "",
      parameters: ["-", "-", "-", "-", "-", "-", "-", "-"],
    }
  };
}

// ═══════════════════════════════════════════════════════════════════════════════
// Assemble the patcher
// ═══════════════════════════════════════════════════════════════════════════════
const patcherDoc = {
  patcher: {
    fileversion: 1,
    appversion: { major: 8, minor: 6, revision: 0, architecture: "x64", modernui: 1 },
    classnamespace: "box",
    rect: [100, 100, 1200, 800],
    openinpresentation: 1,
    devicewidth: DEV_W,
    openrect: [0, 0, DEV_W, DEV_H],
    default_fontsize: 12,
    default_fontname: "Arial",
    gridsize: [15, 15],
    boxes: allBoxes,
    lines: allLines,
    latency: 0,
    description: "",
    digest: "",
    tags: "",
    project: {
      version: 1,
      creationdate: Math.floor(Date.now() / 1000),
      modificationdate: Math.floor(Date.now() / 1000),
      viewrect: [0, 0, 300, 500],
      autoorganize: 1,
      hideprojectwindow: 1,
      showdependencies: 1,
      autolocalize: 0,
      contents: { patchers: {} },
      layout: {},
      searchpath: {},
      detailsvisible: 0,
      amxdtype: 1835887981,
      readonly: 0,
      devpathtype: 0,
      devpath: ".",
      sortmode: 0,
      viewmode: 0,
    },
    parameters: {
      parameterbanks: buildParameterBanks(),
    },
    dependency_cache: [
      { name: "medusa-sequencer-engine.js", bootpath: ".", type: "TEXT", implicit: 1 },
      { name: "medusa-grid-ui.js", bootpath: ".", type: "TEXT", implicit: 1 },
      { name: "medusa-param-editor.js", bootpath: ".", type: "TEXT", implicit: 1 },
      { name: "medusa-pattern-storage.js", bootpath: ".", type: "TEXT", implicit: 1 },
      { name: "medusa-cc-map.json", bootpath: ".", type: "JSON", implicit: 1 },
      { name: "medusa-scales.json", bootpath: ".", type: "JSON", implicit: 1 },
      { name: "medusa-midi-monitor.js", bootpath: ".", type: "TEXT", implicit: 1 },
    ],
    autosave: 0,
    styles: [],
  },
};

// ═══════════════════════════════════════════════════════════════════════════════
// Write .maxpat
// ═══════════════════════════════════════════════════════════════════════════════
const maxpatPath = path.join(__dirname, "MedusaControl.maxpat");
fs.writeFileSync(maxpatPath, JSON.stringify(patcherDoc, null, 2), "utf8");
console.log("Written:", maxpatPath);

// ═══════════════════════════════════════════════════════════════════════════════
// Write .amxd (with ampf binary header)
// ═══════════════════════════════════════════════════════════════════════════════
const amxdPath = path.join(__dirname, "MedusaControl.amxd");
const jsonBytes = Buffer.from(JSON.stringify(patcherDoc, null, 2), "utf8");
const hdr = Buffer.alloc(32);
hdr.write("ampf", 0, 4, "ascii");
hdr.writeUInt32LE(4, 4);
hdr.write("mmmm", 8, 4, "ascii");
hdr.write("meta", 12, 4, "ascii");
hdr.writeUInt32LE(4, 16);
hdr.writeUInt32LE(0, 20);
hdr.write("ptch", 24, 4, "ascii");
hdr.writeUInt32LE(jsonBytes.length, 28);
fs.writeFileSync(amxdPath, Buffer.concat([hdr, jsonBytes]));
console.log("Written:", amxdPath, "(" + (jsonBytes.length + 32) + " bytes)");

// ═══════════════════════════════════════════════════════════════════════════════
// Stats & Verification
// ═══════════════════════════════════════════════════════════════════════════════
let totalBoxes = allBoxes.length;
let totalLines = allLines.length;
let totalDials = 0;
let totalMenus = 0;
let totalToggles = 0;
for (const b of allBoxes) {
  if (b.box.patcher) {
    totalBoxes += b.box.patcher.boxes.length;
    totalLines += b.box.patcher.lines.length;
    totalDials += b.box.patcher.boxes.filter(sb => sb.box.maxclass === "live.dial").length;
    totalMenus += b.box.patcher.boxes.filter(sb => sb.box.maxclass === "live.menu").length;
    totalToggles += b.box.patcher.boxes.filter(sb => sb.box.maxclass === "live.toggle").length;
  }
}
console.log("Layout:", DEV_W + "x" + DEV_H);
console.log("Boxes:", totalBoxes, "Lines:", totalLines);
console.log("live.dial:", totalDials, "live.menu:", totalMenus, "live.toggle:", totalToggles);

// Verify CC coverage
const allCCs = new Set();
for (const b of allBoxes) {
  if (b.box.patcher) {
    for (const sb of b.box.patcher.boxes) {
      if (sb.box.text && sb.box.text.startsWith("prepend cc ")) {
        allCCs.add(parseInt(sb.box.text.split(" ")[2]));
      }
    }
  }
}
const expected = ccMap.parameters.map(p => p.cc);
const missing = expected.filter(cc => !allCCs.has(cc));
console.log("CCs:", allCCs.size + "/" + expected.length, missing.length ? "MISSING: " + missing : "✓ All covered");

// Report tab distribution
for (const cat of CATEGORIES) {
  console.log("  " + cat + ":", TAB_PARAMS[cat].length, "params");
}
