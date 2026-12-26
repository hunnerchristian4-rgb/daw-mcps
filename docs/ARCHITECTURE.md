# Architecture

```
AI client ──MCP (stdio)──▶ MCP server ──control surface──▶ DAW
(Gemini, Claude,            (local process)   (MCU/OSC/AX/    (your
 Codex, Cursor…)                               scripting)     project)
                                  ▲
                                  └── rendered audio / measurements
                                      flow back for listening
```

## Why it looks like this

No major DAW ships a public, general-purpose API for AI agents. Every
working integration therefore speaks a language the DAW already
understands:

| Surface | Used by | Strengths | Limits |
|---|---|---|---|
| Mackie Control (MCU) over MIDI | Logic, Pro Tools (HUI), Cubase, Studio One | Transport, faders, mute/solo/arm, readback via LED/LCD/fader echo | 8 strips at a time; bank state must be read, never assumed |
| OSC control surface | Logic, REAPER, Bitwig, Ableton (via bridge) | Named parameters, values with readback | Surface must be installed/bound in the DAW |
| Accessibility / UI automation | Logic, GarageBand | Anything visible: menus, dialogs, values | Fragile across versions/languages; needs OS permission |
| Key commands | Logic, GarageBand, Studio One macros | Broad command coverage | No readback by itself |
| In-DAW scripting | REAPER (ReaScript), Bitwig (Controller API), FL (MIDI scripting), Cubase (MIDI Remote), Ableton (Remote Scripts) | Deepest project access, observers | Script runs inside DAW; needs IPC bridge to the MCP process |
| Vendor SDK | Pro Tools (PTSL) | Deepest Pro Tools access | Gated developer program |
| Web API | BandLab | No local DAW needed | Your credentials; API limits |

## The honest contract

Every write should return one of:

- **confirmed** — the change was read back from the DAW;
- **uncertain** — sent, but readback was missing or ambiguous;
- **failed** — refused or errored, with the reason.

Anything else lets an agent confidently report edits that never
happened — or happened to the wrong track. Destructive operations
(delete track, overwrite bounce) should require an explicit target and
a confirmed selection, or refuse.

## Listening loop

1. Render a short range (or stems) to a file.
2. Return it to the client (MCP audio content and/or file path).
3. Audio-capable model listens; other models get measurements
   (LUFS, true peak, crest, spectrum) instead.
4. Propose → approve → change → render again → compare.

Step 2 is where clients differ most; see `docs/STATUS.md`.

## Bridges

A bridge is an optional local process between client and server:
protocol translation, per-client tool allow-lists, or authentication.
Rules: bind localhost only, authenticate with a token stored outside
the repo (never committed), and log what was forwarded. A bridge that
listens on the network without auth is a remote-control hole — see
`docs/SAFETY.md`.
