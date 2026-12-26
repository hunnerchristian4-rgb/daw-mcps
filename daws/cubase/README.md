# Cubase

**Status: 🟡 Config template + roadmap**

## What exists today

No server is shipped here yet. Templates point at the stub:
`templates/server-template.py --daw cubase`.

## Real control surface

Cubase's MIDI Remote API (JavaScript) is controller-oriented:
transport, mixer channels, selected-track parameters, and commands can
be bound from a script Cubase loads. There is no general external
project API, so an MCP server needs an in-Cubase script plus local IPC,
similar to FL Studio. Mackie Control over MIDI covers transport/mixer
basics without scripting.

## Config

```json
{
  "mcpServers": {
    "cubase": {
      "command": "python3",
      "args": ["/ABSOLUTE/PATH/TO/daw-mcps/templates/server-template.py", "--daw", "cubase"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw cubase` generates one with your
real paths filled in.

## Roadmap / notes

1. MIDI Remote script + localhost bridge: transport, tempo, mixer.
2. Selected track/channel parameters with readback.
3. Command bindings for common editing operations.
4. Export path for listening checks.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
