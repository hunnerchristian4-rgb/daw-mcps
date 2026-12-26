# Status matrix

Last reviewed: 2026-12-26. Statuses describe what exists in or through
this repository today — not what is planned, rumored, or possible.

## By DAW

| DAW | Status | Server | Control surface | Platforms |
|---|---|---|---|---|
| Logic Pro | ✅ Working MCP | Logician (Swift) / Logic Pro MCP (Python), upstream | MCU + OSC + Accessibility + keys + AppleScript | macOS |
| GarageBand | ✅ Working bridge + MCP | GarageBand LLM Bridge (Python), upstream | Accessibility + AppleScript `renderPreview` + MIDI seeds | macOS |
| BandLab | ✅ Working MCP | bandlab-mcp (Node), upstream | BandLab web API, your credentials | Any (browser DAW) |
| Ableton Live | 🟡 Template + roadmap | `templates/server-template.py` stub | Planned: OSC bridge / Remote Scripts | macOS/Windows |
| FL Studio | 🟡 Template + roadmap | stub | Planned: MIDI scripting + IPC | macOS/Windows |
| REAPER | 🟡 Template + roadmap | stub | Planned: ReaScript + OSC | macOS/Windows/Linux |
| Pro Tools | 🟡 Template + roadmap | stub | Planned: HUI first; PTSL if SDK access | macOS/Windows |
| Cubase | 🟡 Template + roadmap | stub | Planned: MIDI Remote JS + IPC | macOS/Windows |
| Studio One | 🟡 Template + roadmap | stub | Planned: Mackie/MIDI + macros | macOS/Windows |
| Bitwig Studio | 🟡 Template + roadmap | stub | Planned: Controller API JS + OSC | macOS/Windows/Linux |

## By AI client

| Client | Local stdio MCP | Config in this repo | Can listen to a bounce? |
|---|---|---|---|
| Gemini (CLI) | Yes | `configs/gemini/settings.json` + extension template | Client/mode-dependent — verify |
| ChatGPT | **No — remote HTTPS connectors only** | `configs/chatgpt/README.md` (no local file exists) | Not via local server |
| Claude (Desktop/Code) | Yes | `configs/claude/claude_desktop_config.json` | No — use measurements |
| Muse | Version/plan-dependent — check connector support | `configs/muse/mcp-servers.json` | Depends on client |
| Codex (CLI) | Yes | `configs/codex/config.toml` | No — use measurements |
| Cursor | Yes | `configs/cursor/mcp.json` | No |
| Perplexity | Desktop app, version-dependent | `configs/perplexity/mcp.json` | No |
| Windsurf | Yes | `configs/windsurf/mcp_config.json` | No |

"Can listen" means the client forwards rendered audio to a model that
understands it. A healthy MCP connection does not prove audio reaches
the model — always run a short bounce test and ask what was heard.

## Definitions

- **Working MCP** — a real MCP server exists (upstream), installs
  locally, and has been used against the DAW. Still verify on your
  exact DAW version.
- **Working bridge** — a local process mediating between an AI client
  and the DAW/server (protocol translation, tool filtering, auth).
- **Config template** — paste-ready client config pointing at this
  repo's runnable stub. Proves wiring; controls nothing.
- **Roadmap** — documented control surface and build order, no code yet.
