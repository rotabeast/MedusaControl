# MedusaControl

A Max for Live MIDI Effect for controlling the **Polyend Medusa** hybrid synth from Ableton Live. It combines two things:

- **Full parameter control.** All 112 Medusa MIDI CCs are exposed as native `live.dial` / `live.menu` / `live.toggle` controls, grouped into 8 tabs: SEQ, OSC, FILTER, AMP, ENV, LFO, MIX and MOD. Every control is automatable and visible to Push 2.
- **A step sequencer.** It has an 8×8 grid (up to 64 steps), Forward/Backward/Ping-Pong/Random modes, swing, 40 scales, chords of up to 6 notes, drone mode, per-step parameter locks, and 16 pattern slots that are saved with the Live Set.

CC and note output goes through `ctlout`/`noteout`, so it follows the track's normal MIDI routing in Live.

## Install

1. Copy the whole folder (the `.amxd` plus all `medusa-*.js` / `medusa-*.json` files) into your Live User Library, for example `User Library/Presets/MIDI Effects/Max MIDI Effect/MedusaControl/`. The device loads the JS and JSON files by name, so they must sit next to the `.amxd`.
2. Drop **MedusaControl** onto a MIDI track. Set the track's MIDI To to the Medusa, then pick the channel in the device.

## Build

`MedusaControl.maxpat` and `MedusaControl.amxd` are **generated**. Don't hand-edit them. Regenerate them with:

```bash
node generate-maxpat.js
```

No dependencies are needed beyond Node. The script reads `medusa-cc-map.json`, writes both files, and prints a CC-coverage check. It should report `112/112 ✓ All covered`.

## Files

| File | Role |
|---|---|
| `generate-maxpat.js` | Builds the full patcher: layout, tabs, bpatchers, controls and wiring |
| `medusa-cc-map.json` | Medusa CC definitions (number, name, range, category). This is the source of truth for the controls. |
| `medusa-scales.json` | Scale definitions for the sequencer |
| `medusa-sequencer-engine.js` | `[js]` step sequencer: clocked by a 16th-note `metro`, handles steps, modes, swing, scales, chords and p-locks |
| `medusa-grid-ui.js` | `[jsui]` 8×8 grid. Click selects a step, Shift+Click toggles it, Alt/Option+Click edits its p-locks. |
| `medusa-param-editor.js` | `[js]` CC output, parameter-lock recording and channel handling |
| `medusa-pattern-storage.js` | `[js]` 16 pattern slots in the `medusa_patterns` Dict |
| `medusa-midi-monitor.js` | `[js]` parses incoming aftertouch, pitch bend and CC 1 |
| `PATCHER-ASSEMBLY.md` | The original guide for assembling the patcher by hand, from before the generator existed. Reference only. |

## Testing

There is no automated test suite. Use the manual checklist at the end of `PATCHER-ASSEMBLY.md`: CC output, sequencer sync, p-locks, pattern save/load, modes, swing, scales, chords, drone and transpose. Run it against real hardware in Live.
