# REAPER

**Status: 🟡 Config template + roadmap — best next build**

## What exists today

No server is shipped here yet. Templates point at the stub:
`templates/server-template.py --daw reaper`. REAPER is the strongest
roadmap candidate because it has a real scripting API.

## Real control surface

ReaScript (Lua, Python, EEL) exposes most of the project: tracks,
items, envelopes, FX parameters, markers, rendering. REAPER also
speaks OSC natively and can run scripts at startup, so an MCP server
can be a stdio process talking to a resident ReaScript over a local
socket/file, or generate and invoke scripts per request. Cross-platform
(macOS/Windows/Linux), unlike the Apple-only DAWs.

## Config

```json
{
  "mcpServers": {
    "reaper": {
      "command": "python3",
      "args": ["/ABSOLUTE/PATH/TO/daw-mcps/templates/server-template.py", "--daw", "reaper"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw reaper` generates one with your
real paths filled in.

## Roadmap / notes

1. Resident ReaScript bridge (Lua) + stdio MCP server.
2. Tracks/items/FX read + write with readback; undo points per edit.
3. Render ranges/stems to files for listening.
4. OSC fallback for transport/mixer when scripting is unavailable.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
