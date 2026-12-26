# Studio One

**Status: 🟡 Config template + roadmap**

## What exists today

No server is shipped here yet. Templates point at the stub:
`templates/server-template.py --daw studio-one`.

## Real control surface

Studio One has no public scripting API. Available surfaces: macros
(recorded command sequences inside Studio One), MIDI/Mackie Control
for transport and mixer, and OS UI automation. That makes deep,
verifiable control the hardest of the DAWs listed here; an honest MVP
is transport + mixer + macro triggering, clearly labeled as such.

## Config

```json
{
  "mcpServers": {
    "studio-one": {
      "command": "python3",
      "args": ["/ABSOLUTE/PATH/TO/daw-mcps/templates/server-template.py", "--daw", "studio-one"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw studio-one` generates one with your
real paths filled in.

## Roadmap / notes

1. Mackie/MIDI transport + mixer MVP.
2. Macro pack for common operations, triggered via MIDI/key commands.
3. UI-automation readback where the platform allows it.
4. Revisit if PreSonus ships a scripting surface.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
