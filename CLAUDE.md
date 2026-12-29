# CLAUDE.md — MedusaControl

Max for Live MIDI Effect (Ableton) that controls a Polyend Medusa over MIDI. It has two halves: 112 CC parameter controls in 8 tabs, and an 8×8 step sequencer. See `README.md` for features and the file roles.

**This is a PUBLIC repo.** Never commit personal paths, emails, tokens or local settings. `.claude/settings.local.json` is ignored by the global gitignore. Keep it that way.

## Commands

```bash
node generate-maxpat.js   # regenerate MedusaControl.maxpat + MedusaControl.amxd; prints a CC-coverage check
```

There is no package.json, build step or test suite. Verification is manual, in Ableton Live with the hardware. Use the checklist at the bottom of `PATCHER-ASSEMBLY.md`.

## Key rules

- **Generated artefacts.** `MedusaControl.maxpat` and `MedusaControl.amxd` are outputs of `generate-maxpat.js`. Change the generator, never the outputs, then rerun it and commit both files. A rerun changes only `creationdate`/`modificationdate`, so a diff beyond those means a real change. The `.amxd` is the JSON patcher with a 32-byte `ampf`/`meta`/`ptch` header prepended.
- **CC map is the source of truth.** Parameter controls come from `medusa-cc-map.json` (each entry has `cc`, `name`, `min`, `max`, `category`). The generator's coverage check must stay at `112/112`.
- **Max `[js]` runtime.** The `medusa-*.js` files run in Max's legacy JS engine (ES5-style: `var`, `inlets`/`outlets`, `outlet(n, ...)`, `autowatch = 1`). Don't use ES6+ syntax or Node APIs in them. Only `generate-maxpat.js` is Node.
- **MIDI out is messages, not bytes.** The engine and editor emit `ctlout` / `noteon` / `noteoff` / `bend` / `touch` messages. The patcher routes these to `ctlout`/`noteout`/`bendout`/`touchout`, so output follows Live's track routing. Some file header comments still say "raw MIDI bytes to [midiout]". That is stale. `midiin → midiout` passthrough is kept for the monitor.
- **Patcher conventions in the generator.** Every live.* control has `parameter_enable: 1`, so Push 2 auto-discovers it. `parameterbanks` is left empty on purpose so Push auto-generates banks. Sub-patcher IDs must be globally unique. Avoid background panels, because they hide controls through z-order. Init values are set via `loadbang`.
- `PATCHER-ASSEMBLY.md` describes the older hand-built layout (7 tabs, raw `midiout`). Treat it as background, not current wiring.

## State (2026-12-29)

- `main` only, 2 commits. The last one (2026-05-08) added the generator, the 8-tab UI, Push 2 support and track MIDI routing.
- Nothing is in flight and there are no open PRs or issues.
