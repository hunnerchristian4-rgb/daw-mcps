# Pro Tools

**Status: 🟡 Config template + roadmap**

## What exists today

No server is shipped here yet. Templates point at the stub:
`templates/server-template.py --daw pro-tools`.

## Real control surface

The deep surface is Avid's Scripting SDK (PTSL, gRPC), which is
gated behind Avid's developer program — you cannot just download and
ship against it. Without SDK access, realistic surfaces are EUCON
(control-surface protocol, also licensed), HUI/Mackie over MIDI
(transport, faders, mutes — eight strips at a time), and OS-level UI
automation (fragile, version-sensitive). Any honest Pro Tools MCP
must state which of these it uses.

## Config

```json
{
  "mcpServers": {
    "pro-tools": {
      "command": "python3",
      "args": ["/ABSOLUTE/PATH/TO/daw-mcps/templates/server-template.py", "--daw", "pro-tools"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw pro-tools` generates one with your
real paths filled in.

## Roadmap / notes

1. HUI/MIDI transport + mixer MVP (no SDK needed).
2. PTSL path for developers with Avid SDK access: session/track/clip ops.
3. Bounce/export workflow for listening checks.
4. Explicit per-version verification; Pro Tools UI automation is brittle.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
