# Ableton Live

**Status: 🟡 Config template + roadmap**

## What exists today

No server is shipped here yet. The config templates point at
`templates/server-template.py --daw ableton`, a runnable stub that
proves client wiring and honestly reports roadmap status.

## Real control surface

Live has no official general-purpose API. Realistic surfaces, in
order of power: (1) an OSC bridge inside Live (the AbletonOSC approach:
a MIDI Remote Script exposing Live's object model over UDP/OSC),
(2) MIDI Remote Scripts (Python, controller-oriented), (3) Max for
Live devices (Suite/Max license), (4) plain MIDI/Mackie for transport
and mixer only. A credible MCP server wraps (1) and must handle Live's
main-thread constraints and version differences.

## Config

```json
{
  "mcpServers": {
    "ableton": {
      "command": "python3",
      "args": ["/ABSOLUTE/PATH/TO/daw-mcps/templates/server-template.py", "--daw", "ableton"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw ableton` generates one with your
real paths filled in.

## Roadmap / notes

1. OSC bridge: transport, tempo, track list, clip launch, mixer.
2. Readback for every write (query state after setting it).
3. Device parameters for the selected track; scenes/clips next.
4. Bounce/export path so audio-capable models can listen.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
