# Medusa Control — Max Patcher Assembly Guide

How to create the `.amxd` file in Max for Live's editor. The `.amxd` is a binary format that cannot be scripted — you build it manually following these steps.

## Prerequisites

1. Copy all files from this folder into your Max for Live search path. The easiest location:
   - **macOS**: `~/Music/Ableton/User Library/Presets/MIDI Effects/Max MIDI Effect/`
   - Or: create a subfolder called `MedusaControl` there and copy everything in.
2. Open Ableton Live, drag a new **Max MIDI Effect** onto a MIDI track.
3. Click the device title bar wrench icon to open the Max editor.

## Step 1: Core MIDI Routing

Add these objects and wire them:

```
[midiin]  ─────────────────────────────►  [midiout]
```

This passes through any MIDI from Ableton's chain.

## Step 2: Transport & Clock

```
[transport]
    │
    ▼
[metro 16n @quantize 16n @active 0]
    │
    ▼
[gate]  ◄──── [live.toggle @varname seq_enabled
    │                       @_parameter_longname "Seq On/Off"]
    ▼
[js medusa-sequencer-engine.js]
```

- The `[transport]` object provides sync to Ableton's timeline.
- `[metro 16n]` fires a bang every 16th note, quantized.
- `[gate]` is controlled by the live.toggle (seq on/off).
- Connect the gate output to the js object's inlet 0.

## Step 3: Sequencer Engine Wiring

The `[js medusa-sequencer-engine.js]` has 3 outlets:

```
Outlet 0 (MIDI bytes)  ─────►  [midiout]
Outlet 1 (grid data)   ─────►  [jsui @filename medusa-grid-ui.js @size 480 480]
Outlet 2 (status)      ─────►  [route position playing channel length mode swing]
                                    │        │       │       │      │      │
                                    ▼        ▼       ▼       ▼      ▼      ▼
                               (to UI indicators as needed)
```

## Step 4: Grid UI Wiring

The `[jsui @filename medusa-grid-ui.js @size 480 480]` has 2 outlets:

```
Outlet 0  ─────►  [js medusa-sequencer-engine.js]  inlet 0
                   (toggleStep, selectStep messages)

Outlet 1  ─────►  [js medusa-param-editor.js]  inlet 0
                   (paramLockEdit messages)
```

## Step 5: Parameter Editor Wiring

The `[js medusa-param-editor.js]` has 3 outlets:

```
Outlet 0 (MIDI bytes)  ─────►  [midiout]
Outlet 1 (param locks) ─────►  [js medusa-sequencer-engine.js]  inlet 0
Outlet 2 (status)      ─────►  (UI feedback displays)
```

## Step 6: Pattern Storage Wiring

Add `[js medusa-pattern-storage.js]` with 2 outlets:

```
Outlet 0  ─────►  [js medusa-sequencer-engine.js]  inlet 0
                   (loadPatternJSON messages)

Outlet 1  ─────►  [route saved loaded empty error slotStatus currentSlot]
                   (to UI feedback)
```

To save a pattern: send `getPatternJSON` to the sequencer, route the `patternJSON` response from sequencer outlet 2 to the pattern storage inlet.

## Step 7: Dict Objects

Add these (no wiring needed — the js objects access them by name):

```
[dict medusa_cc_map @import_json medusa-cc-map.json]
[dict medusa_scales @import_json medusa-scales.json]
[dict medusa_patterns]
```

The first two load on patcher open. `medusa_patterns` starts empty and persists with the Live Set.

## Step 8: Global Controls

### MIDI Channel
```
[live.menu @varname midi_channel
           @_parameter_longname "MIDI Channel"
           @_parameter_range 1 16]
    │
    ▼
[+ 1]  ─── [prepend channel] ──►  [js medusa-sequencer-engine.js]
                               └──►  [js medusa-param-editor.js]
```

### Sequence Length
```
[live.numbox @varname seq_length
             @_parameter_longname "Seq Length"
             @min 1 @max 64 @_parameter_initial_enable 1
             @_parameter_initial 16]
    │
    ▼
[prepend length]  ─────►  [js medusa-sequencer-engine.js]
```

### Sequence Mode
```
[live.menu @varname seq_mode
           @_parameter_longname "Seq Mode"
           @_parameter_range 0 3
           @_parameter_enum "Forward Backward Ping-Pong Random"]
    │
    ▼
[prepend mode]  ─────►  [js medusa-sequencer-engine.js]
```

### Swing
```
[live.dial @varname swing
           @_parameter_longname "Swing"
           @min 25 @max 75
           @_parameter_initial_enable 1
           @_parameter_initial 50]
    │
    ▼
[prepend swing]  ─────►  [js medusa-sequencer-engine.js]
```

### Root Note
```
[live.numbox @varname root_note
             @_parameter_longname "Root Note"
             @min 0 @max 127
             @_parameter_initial_enable 1
             @_parameter_initial 48]
    │
    ▼
[prepend root]  ─────►  [js medusa-sequencer-engine.js]
```

### Scale
```
[live.menu @varname scale_select
           @_parameter_longname "Scale"
           @_parameter_range 0 39
           @_parameter_enum "Off Chromatic Minor Major Dorian Lydian LydMin Locrian Phrygian PhrygDom Mixolydian MeloMin HarmMin BeBopMaj BeBopDor BeBopMix BluesMin BluesMaj PentaMin PentaMaj HungMin Ukrainian Marva Todi WholeTn Dim SLocrian Hirajoshi InSen Yo Iwato WhlHalf Kumoi Overtone DoubHarm Indian Gypsy NeapoMaj NeapoMin Enigmatic"]
    │
    ▼
[prepend scale]  ─────►  [js medusa-sequencer-engine.js]
```

### Drone Mode
```
[live.toggle @varname drone_mode
             @_parameter_longname "Drone"]
    │
    ▼
[prepend drone]  ─────►  [js medusa-sequencer-engine.js]
```

### Param Lock Record Toggle
```
[live.toggle @varname plock_record
             @_parameter_longname "P-Lock Rec"]
    │
    ▼
[prepend paramLockRecord]  ─────►  [js medusa-param-editor.js]
```

## Step 9: Pattern Slots

```
[live.menu @varname pattern_slot
           @_parameter_longname "Pattern"
           @_parameter_range 0 15
           @_parameter_enum "1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16"]
    │
    ▼
[prepend selectSlot]  ─────►  [js medusa-pattern-storage.js]
```

Save button:
```
[live.button]  ──►  [t b]  ──►  [message getPatternJSON]  ──►  [js medusa-sequencer-engine.js]
```
Then route sequencer outlet 2's `patternJSON` message to pattern storage:
```
[route patternJSON]  ──►  [prepend saveCurrent]  ──►  [js medusa-pattern-storage.js]
```

Load button:
```
[live.button]  ──►  [t b]  ──►  get current slot from live.menu
               ──►  [prepend loadPattern]  ──►  [js medusa-pattern-storage.js]
```

## Step 10: Parameter Category Tabs & Dial Panels

### Tab Switcher
```
[live.tab @varname param_tab @num_lines_patching 1 @num_lines_presentation 1
          @_parameter_longname "Category"
          @_parameter_enum "SEQ OSC FILTER ENV LFO MIXER MOD"]
    │
    ▼
[thispatcher]  (script show/hide panels)
```

Use `[thispatcher]` scripting to show/hide bpatchers:
- Tab 0 (SEQ): show sequencer controls panel
- Tab 1 (OSC): show oscillator dials
- Tab 2 (FILTER): show filter dials
- Tab 3 (ENV): show envelope dials
- Tab 4 (LFO): show LFO dials
- Tab 5 (MIXER): show mixer dials
- Tab 6 (MOD): show modulation dials

### Creating a Dial Panel (example: FILTER)

Create a bpatcher (or subpatcher) called `panel-filter`:

```
[live.dial @varname filter_cutoff @_parameter_longname "Cutoff"
           @min 0 @max 127]
    │
    ▼
[prepend cc 40]  ─────►  (outlet to parent)  ─────►  [js medusa-param-editor.js]
```

```
[live.dial @varname filter_reso @_parameter_longname "Resonance"
           @min 0 @max 127]
    │
    ▼
[prepend cc 41]  ─────►  (outlet to parent)  ─────►  [js medusa-param-editor.js]
```

```
[live.dial @varname filter_type @_parameter_longname "Type"
           @min 0 @max 127]
    │
    ▼
[prepend cc 42]  ─────►  (outlet to parent)  ─────►  [js medusa-param-editor.js]
```

```
[live.dial @varname filter_track @_parameter_longname "Track"
           @min 0 @max 127]
    │
    ▼
[prepend cc 43]  ─────►  (outlet to parent)  ─────►  [js medusa-param-editor.js]
```

### Repeat for Each Category

**OSC panel** — dials for CCs: 5, 7-30, 31, 33-38, 119
**FILTER panel** — dials for CCs: 40-43
**MIXER panel** — dials for CCs: 44-50
**ENV panel** — dials for CCs: 51-58, 59-63, 39, 65-66, 67-74, 75-80, 82, 83-88, 90
**LFO panel** — dials for CCs: 91-115
**MOD panel** — dials for CCs: 1, 64, 116-118

Each dial follows the same pattern:
```
[live.dial @varname <unique_name> @_parameter_longname "<Display Name>"
           @min 0 @max 127]
    │
    ▼
[prepend cc <CC_NUMBER>]  ──►  [js medusa-param-editor.js]
```

## Step 11: Presentation Mode Layout

Switch to Presentation Mode and arrange:

```
┌─────────────────────────────────────────────────┐
│  Medusa Control                                  │
│                                                  │
│  [On/Off] [CH:1▼] [Mode:Fwd▼] [Len:16] [Swing] │
│  [Root:C3] [Scale:Off▼] [Drone] [P-Lock Rec]    │
│                                                  │
│  ┌──────────────────────────────────────┐        │
│  │                                      │        │
│  │         8 x 8 Grid (jsui)           │        │
│  │           480 x 480                  │        │
│  │                                      │        │
│  └──────────────────────────────────────┘        │
│                                                  │
│  [SEQ|OSC|FILTER|ENV|LFO|MIXER|MOD]  tabs       │
│  ┌──────────────────────────────────────┐        │
│  │      Parameter dials panel           │        │
│  │   (switches per tab selection)       │        │
│  └──────────────────────────────────────┘        │
│                                                  │
│  Pattern: [1▼] [Save] [Load]                     │
└─────────────────────────────────────────────────┘
```

## Step 12: Save as .amxd

1. In the Max editor, go to **File → Save As...**
2. Save to: `~/Music/Ableton/User Library/Presets/MIDI Effects/Max MIDI Effect/MedusaControl.amxd`
3. Close the Max editor.
4. The device is now available in Ableton's browser under User Library.

## Testing Checklist

1. **CC output**: Turn a dial → verify the Medusa responds (e.g., Filter Cutoff CC 40)
2. **Sequencer**: Program 4 steps, press play → verify notes play in sync
3. **Param locks**: Enable P-Lock Rec, select step, turn dial → verify CC changes per step
4. **Pattern save/load**: Save to slot 1, modify, load slot 1 → verify restore
5. **Seq modes**: Test Forward, Backward, Ping-Pong, Random
6. **Swing**: Adjust swing, listen for timing offset on odd steps
7. **Scale random**: Set a scale, randomize → verify notes stay in scale
8. **Chords**: Send setChord message to a step → verify multi-note output
9. **Drone**: Enable drone mode → verify notes sustain indefinitely
10. **Transpose**: Send transpose message → verify all notes shift
