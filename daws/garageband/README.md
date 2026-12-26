# GarageBand

**Status: ✅ Working bridge + MCP**

## What exists today

An upstream zero-dependency bridge (Python 3.10+, MIT) provides both a
CLI and a minimal MCP server that drive the installed GarageBand app on
macOS. It is not a fake project-file editor: it automates the real app.

## Real control surface

GarageBand's AppleScript dictionary exposes essentially one useful
command (`renderPreview`), so control goes through macOS Accessibility
(menus, shortcuts, UI elements), normal file opening for `.band`/audio/
MIDI files, and generated MIDI seeds (tab-to-MIDI, MusicXML/score-spec
to MIDI) that GarageBand imports as tracks. Optional Vision OCR can
extract guitar tab from an image. First UI action may prompt for
Accessibility permission.

## Config

```json
{
  "mcpServers": {
    "garageband": {
      "command": "python3",
      "args": ["/ABSOLUTE/PATH/TO/garageband-llm-bridge/garageband_mcp.py"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw garageband` generates one with your
real paths filled in.

## Roadmap / notes

- Prefer high-level recipes (score/tab -> MIDI -> import) over raw UI
  clicks; verify with a UI snapshot or screenshot after each action.
- Ambiguous UI matches should fail, not click the first match.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
