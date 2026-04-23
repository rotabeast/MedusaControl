/*
    medusa-pattern-storage.js
    Max for Live [js] object — pattern save/load/copy via Max Dict

    Manages 16 pattern slots stored in the "medusa_patterns" Dict.
    The Dict persists with the Ableton Live Set.

    Inlets:
      0 — save/load/copy/init messages, pattern JSON from sequencer

    Outlets:
      0 — pattern JSON to sequencer engine (loadPatternJSON)
      1 — status messages (slot info, confirmations)
*/

autowatch = 1;
inlets  = 1;
outlets = 2;

// ---------------------------------------------------------------------------
// Constants
// ---------------------------------------------------------------------------

var NUM_SLOTS    = 16;
var DICT_NAME    = "medusa_patterns";
var CURRENT_SLOT = 0;

// Cache of which slots have data
var slotStatus = [];

// ---------------------------------------------------------------------------
// Initialization
// ---------------------------------------------------------------------------

function loadbang() {
    initSlotStatus();
    post("medusa-pattern-storage: ready (" + NUM_SLOTS + " slots)\n");
}

function initSlotStatus() {
    slotStatus = [];
    for (var i = 0; i < NUM_SLOTS; i++) {
        slotStatus.push(hasPattern(i));
    }
    sendSlotStatus();
}

// ---------------------------------------------------------------------------
// Dict access helpers
// ---------------------------------------------------------------------------

function getDict() {
    try {
        var d = new Dict(DICT_NAME);
        return d;
    } catch (e) {
        post("medusa-pattern-storage: cannot access Dict '" + DICT_NAME + "'\n");
        return null;
    }
}

function hasPattern(slot) {
    var d = getDict();
    if (!d) return false;
    try {
        var key = "pattern_" + slot;
        var val = d.get(key);
        return (val !== undefined && val !== null && val !== "");
    } catch (e) {
        return false;
    }
}

// ---------------------------------------------------------------------------
// Save pattern
// ---------------------------------------------------------------------------

// Called with: savePattern slotNumber jsonString
function savePattern(slot, jsonStr) {
    slot = clamp(slot, 0, NUM_SLOTS - 1);

    var d = getDict();
    if (!d) {
        outlet(1, "error", "Dict not available");
        return;
    }

    try {
        d.set("pattern_" + slot, jsonStr);
        slotStatus[slot] = true;
        sendSlotStatus();
        outlet(1, "saved", slot);
        post("medusa-pattern-storage: saved pattern to slot " + (slot + 1) + "\n");
    } catch (e) {
        outlet(1, "error", "save failed: " + e);
        post("medusa-pattern-storage: save error: " + e + "\n");
    }
}

// Save to current slot — expects patternJSON data from sequencer
function saveCurrent(jsonStr) {
    savePattern(CURRENT_SLOT, jsonStr);
}

// ---------------------------------------------------------------------------
// Load pattern
// ---------------------------------------------------------------------------

function loadPattern(slot) {
    slot = clamp(slot, 0, NUM_SLOTS - 1);

    var d = getDict();
    if (!d) {
        outlet(1, "error", "Dict not available");
        return;
    }

    try {
        var key = "pattern_" + slot;
        var jsonStr = d.get(key);
        if (jsonStr && jsonStr.length > 0) {
            CURRENT_SLOT = slot;
            outlet(0, "loadPatternJSON", jsonStr);
            outlet(1, "loaded", slot);
            post("medusa-pattern-storage: loaded pattern from slot " + (slot + 1) + "\n");
        } else {
            outlet(1, "empty", slot);
            post("medusa-pattern-storage: slot " + (slot + 1) + " is empty\n");
        }
    } catch (e) {
        outlet(1, "error", "load failed: " + e);
    }
}

// ---------------------------------------------------------------------------
// Copy pattern between slots
// ---------------------------------------------------------------------------

function copyPattern(fromSlot, toSlot) {
    fromSlot = clamp(fromSlot, 0, NUM_SLOTS - 1);
    toSlot   = clamp(toSlot, 0, NUM_SLOTS - 1);

    if (fromSlot === toSlot) return;

    var d = getDict();
    if (!d) {
        outlet(1, "error", "Dict not available");
        return;
    }

    try {
        var jsonStr = d.get("pattern_" + fromSlot);
        if (jsonStr && jsonStr.length > 0) {
            d.set("pattern_" + toSlot, jsonStr);
            slotStatus[toSlot] = true;
            sendSlotStatus();
            outlet(1, "copied", fromSlot, toSlot);
            post("medusa-pattern-storage: copied slot " + (fromSlot + 1) + " to " + (toSlot + 1) + "\n");
        } else {
            outlet(1, "empty", fromSlot);
        }
    } catch (e) {
        outlet(1, "error", "copy failed: " + e);
    }
}

// ---------------------------------------------------------------------------
// Clear pattern slot
// ---------------------------------------------------------------------------

function clearSlot(slot) {
    slot = clamp(slot, 0, NUM_SLOTS - 1);

    var d = getDict();
    if (!d) return;

    try {
        d.set("pattern_" + slot, "");
        slotStatus[slot] = false;
        sendSlotStatus();
        outlet(1, "cleared", slot);
        post("medusa-pattern-storage: cleared slot " + (slot + 1) + "\n");
    } catch (e) {
        outlet(1, "error", "clear failed: " + e);
    }
}

// ---------------------------------------------------------------------------
// Swap two pattern slots
// ---------------------------------------------------------------------------

function swapSlots(slotA, slotB) {
    slotA = clamp(slotA, 0, NUM_SLOTS - 1);
    slotB = clamp(slotB, 0, NUM_SLOTS - 1);
    if (slotA === slotB) return;

    var d = getDict();
    if (!d) return;

    try {
        var jsonA = d.get("pattern_" + slotA) || "";
        var jsonB = d.get("pattern_" + slotB) || "";
        d.set("pattern_" + slotA, jsonB);
        d.set("pattern_" + slotB, jsonA);
        slotStatus[slotA] = (jsonB.length > 0);
        slotStatus[slotB] = (jsonA.length > 0);
        sendSlotStatus();
        outlet(1, "swapped", slotA, slotB);
    } catch (e) {
        outlet(1, "error", "swap failed: " + e);
    }
}

// ---------------------------------------------------------------------------
// Select current slot
// ---------------------------------------------------------------------------

function selectSlot(slot) {
    CURRENT_SLOT = clamp(slot, 0, NUM_SLOTS - 1);
    outlet(1, "currentSlot", CURRENT_SLOT);
}

function getCurrentSlot() {
    outlet(1, "currentSlot", CURRENT_SLOT);
}

// ---------------------------------------------------------------------------
// Slot status reporting
// ---------------------------------------------------------------------------

function sendSlotStatus() {
    // Send array of 0/1 indicating which slots have data
    var status = [];
    for (var i = 0; i < NUM_SLOTS; i++) {
        status.push(slotStatus[i] ? 1 : 0);
    }
    outlet(1, "slotStatus", status.join(" "));
}

function refreshSlots() {
    initSlotStatus();
}

// ---------------------------------------------------------------------------
// Receive pattern JSON from sequencer (for saving)
// ---------------------------------------------------------------------------

function patternJSON(jsonStr) {
    // Store it — called when we requested the sequencer to dump its pattern
    saveCurrent(jsonStr);
}

// ---------------------------------------------------------------------------
// Message router
// ---------------------------------------------------------------------------

function anything() {
    var msg = messagename;
    var args = arrayfromargs(arguments);

    switch (msg) {
        case "savePattern":   savePattern(args[0], args[1]); break;
        case "saveCurrent":   saveCurrent(args[0]); break;
        case "loadPattern":   loadPattern(args[0]); break;
        case "copyPattern":   copyPattern(args[0], args[1]); break;
        case "clearSlot":     clearSlot(args[0]); break;
        case "swapSlots":     swapSlots(args[0], args[1]); break;
        case "selectSlot":    selectSlot(args[0]); break;
        case "getCurrentSlot": getCurrentSlot(); break;
        case "refreshSlots":  refreshSlots(); break;
        case "patternJSON":   patternJSON(args[0]); break;
        default:
            post("medusa-pattern-storage: unknown message '" + msg + "'\n");
    }
}

// ---------------------------------------------------------------------------
// Save / restore (persist current slot with Live set)
// ---------------------------------------------------------------------------

function save() {
    embedmessage("restore", CURRENT_SLOT);
}

function restore(slot) {
    CURRENT_SLOT = clamp(slot, 0, NUM_SLOTS - 1);
}

// ---------------------------------------------------------------------------
// Utilities
// ---------------------------------------------------------------------------

function clamp(val, lo, hi) {
    if (val < lo) return lo;
    if (val > hi) return hi;
    return Math.floor(val);
}
