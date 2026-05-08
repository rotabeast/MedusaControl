/*
    medusa-midi-monitor.js
    Lightweight MIDI byte parser — extracts aftertouch (channel + poly),
    pitch bend, and CC 1 from raw MIDI bytes, ignoring everything else.

    Tracks held notes to properly zero aftertouch when all pads are released.

    Inlet 0: raw MIDI bytes from [midiin]
    Outlet 0: "setaftertouch <value>" messages (from channel OR poly aftertouch)
    Outlet 1: "setpitchbend <value>" messages (14-bit pitch bend)
    Outlet 2: "setcc <cc> <value>" messages (for CC 1 mod wheel monitoring)
*/

autowatch = 1;
inlets  = 1;
outlets = 3;

// MIDI byte state machine
var state = 0;
var pbLSB = 0;
var ccNum = 0;
var noteOnByte1 = 0;   // note number from note-on/off
var noteOnVel = 0;

// Track pressure per note for proper zero-on-release
var notePressure = {};  // note -> pressure
var heldNotes = 0;

function msg_int(b) {
    b = b & 0xFF;

    // Status byte?
    if (b >= 0x80) {
        if (b >= 0xF0) {
            if (b === 0xF0) state = 99;
            else if (b === 0xF7) state = 0;
            return;
        }

        var msgType = b & 0xF0;

        if (msgType === 0x80) {
            state = 20;  // note off — 2 data bytes
        } else if (msgType === 0x90) {
            state = 22;  // note on — 2 data bytes (vel 0 = note off)
        } else if (msgType === 0xA0) {
            state = 4;   // poly aftertouch
        } else if (msgType === 0xB0) {
            state = 6;   // CC
        } else if (msgType === 0xC0) {
            state = 9;   // program change (1 byte)
        } else if (msgType === 0xD0) {
            state = 1;   // channel pressure
        } else if (msgType === 0xE0) {
            state = 2;   // pitch bend
        } else {
            state = 10;  // unknown 2-byte
        }
        return;
    }

    // Data byte
    switch (state) {
        case 1:
            // Channel pressure value
            outlet(0, "setaftertouch", b);
            state = 0;
            break;

        case 2:
            pbLSB = b;
            state = 3;
            break;
        case 3:
            outlet(1, "setpitchbend", (b << 7) | pbLSB);
            state = 0;
            break;

        case 4:
            // Poly aftertouch — note number
            noteOnByte1 = b;
            state = 5;
            break;
        case 5:
            // Poly aftertouch — pressure value
            notePressure[noteOnByte1] = b;
            // Output the max pressure across all held notes
            outlet(0, "setaftertouch", getMaxPressure());
            state = 0;
            break;

        case 6:
            ccNum = b;
            state = 7;
            break;
        case 7:
            if (ccNum === 1) {
                outlet(2, "setcc", 1, b);
            }
            state = 0;
            break;

        case 9:
            state = 0;
            break;

        // Note off (0x80) — note, velocity
        case 20:
            noteOnByte1 = b;
            state = 21;
            break;
        case 21:
            // Note off complete — remove from tracking
            delete notePressure[noteOnByte1];
            heldNotes = Math.max(0, heldNotes - 1);
            if (heldNotes === 0) {
                // All notes released — zero the aftertouch display
                outlet(0, "setaftertouch", 0);
            } else {
                outlet(0, "setaftertouch", getMaxPressure());
            }
            state = 0;
            break;

        // Note on (0x90) — note, velocity
        case 22:
            noteOnByte1 = b;
            state = 23;
            break;
        case 23:
            if (b === 0) {
                // Velocity 0 = note off
                delete notePressure[noteOnByte1];
                heldNotes = Math.max(0, heldNotes - 1);
                if (heldNotes === 0) {
                    outlet(0, "setaftertouch", 0);
                } else {
                    outlet(0, "setaftertouch", getMaxPressure());
                }
            } else {
                // Note on
                heldNotes++;
                notePressure[noteOnByte1] = 0;
            }
            state = 0;
            break;

        case 10:
            state = 11;
            break;
        case 11:
            state = 0;
            break;
        case 99:
            break;
        default:
            state = 0;
            break;
    }
}

function getMaxPressure() {
    var maxP = 0;
    for (var note in notePressure) {
        if (notePressure.hasOwnProperty(note) && notePressure[note] > maxP) {
            maxP = notePressure[note];
        }
    }
    return maxP;
}
getMaxPressure.local = 1;

function loadbang() {
    post("medusa-midi-monitor: ready\n");
}
