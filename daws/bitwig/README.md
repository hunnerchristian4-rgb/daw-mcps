# Bitwig Studio

**Status: 🟡 Config template + roadmap — strong candidate**

## What exists today

No server is shipped here yet. Templates point at the stub:
`templates/server-template.py --daw bitwig`.

## Real control surface

Bitwig's Controller API (JavaScript) is one of the deepest available:
transport, tracks, devices and their parameters, clip launcher, and
project structure, with observers for state readback. Bitwig also
supports OSC. Like FL/Cubase, the script runs inside the DAW, so an
MCP server pairs an in-Bitwig controller script with a local socket
bridge to a stdio process. Cross-platform.

## Config

```json
{
  "mcpServers": {
    "bitwig": {
      "command": "python3",
      "args": ["/ABSOLUTE/PATH/TO/daw-mcps/templates/server-template.py", "--daw", "bitwig"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw bitwig` generates one with your
real paths filled in.

## Roadmap / notes

1. Controller script + socket bridge: transport, tracks, devices.
2. Observer-based readback for every write.
3. Clip launcher + arranger inspection.
4. Bounce/export path for listening checks.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
