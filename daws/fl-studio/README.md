# FL Studio

**Status: 🟡 Config template + roadmap**

## What exists today

No server is shipped here yet. Templates point at the stub:
`templates/server-template.py --daw fl-studio`.

## Real control surface

FL Studio exposes MIDI scripting: Python controller scripts running
inside FL with access to transport, mixer, channels, and playlist
state. Scripts are loaded as controller types, not as a general
external API, so an MCP server needs a script inside FL plus a local
IPC channel (socket/file) to a stdio MCP process outside it. There is
no supported way to drive arbitrary UI or plug-in GUIs.

## Config

```json
{
  "mcpServers": {
    "fl-studio": {
      "command": "python3",
      "args": ["/ABSOLUTE/PATH/TO/daw-mcps/templates/server-template.py", "--daw", "fl-studio"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw fl-studio` generates one with your
real paths filled in.

## Roadmap / notes

1. In-FL controller script + localhost socket bridge.
2. Transport, tempo, channel/mixer state with readback.
3. Pattern/playlist inspection; note creation where the API allows.
4. Export/render trigger for listening checks.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
