# Logic Pro

**Status: ✅ Working MCP**

## What exists today

Two independent upstream MCP servers exist and are the recommended path;
this repo does not vendor either one (see `docs/ATTRIBUTION.md`).

- **Logician** (Swift, MIT) — control-surface automation with rendered-audio
  return, so an audio-capable model can listen to a bounce, propose an
  edit, and listen again. macOS 14.5+, Swift 6 toolchain to build.
- **Logic Pro MCP** (Python, MIT) — 12 tools / 7 resources over OSC
  (fake TouchOSC surface), Mackie Control over virtual CoreMIDI,
  Accessibility, CGEvent key commands, AppleScript, and MIDI. Every
  write returns `confirmed | uncertain | failed` read back from Logic.
  Works with desktop Logic Pro and the Creator Studio build.

A third pattern seen in the wild is a small local **bridge** process that
proxies/filter MCP traffic between a specific AI client and one of the
servers above (e.g. to restrict which tools a client may call). Bridges
must authenticate locally (a token file outside the repo, never
committed) and bind to localhost only — see `docs/SAFETY.md`.

## Real control surface

Apple ships no DAW API. The working channels are: Mackie Control (MCU)
over virtual MIDI, OSC control-surface emulation, macOS Accessibility,
synthetic key commands, AppleScript (launch/open/quit only), and
rendered-audio files for listening. Permissions needed: Accessibility
and Automation for the process running the server.

## Config

Point your client at the upstream server you installed. Example shape
(adjust the path to your checkout; `install.sh` fills this in):

```json
{
  "mcpServers": {
    "logic": {
      "command": "uv",
      "args": ["run", "--directory", "/ABSOLUTE/PATH/TO/logic-pro-mcp", "logic-pro-mcp"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw logic` generates one with your
real paths filled in.

## Roadmap / notes

- Verify on your exact Logic version first (upstream live checks were on
  Logic Pro 12.3.x, English UI; other versions/languages are best-effort).
- First session on a duplicate project; require approval before edits.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
