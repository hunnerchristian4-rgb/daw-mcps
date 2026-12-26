# DAW MCPs

**Give your AI assistant hands in your DAW — honestly labeled, per DAW.**

One place for Model Context Protocol (MCP) configs, bridges, and roadmaps
that connect AI clients (Gemini, ChatGPT, Claude, Muse, Codex, Cursor,
Perplexity, Windsurf) to the major digital audio workstations (Logic Pro,
GarageBand, Ableton Live, FL Studio, REAPER, Pro Tools, Cubase, Studio One,
Bitwig Studio — plus BandLab as a bonus).

> **Honesty rule:** every DAW below is labeled with what actually exists
> today — a working MCP server, a working bridge, a config template, or a
> roadmap. Nothing here claims control that has not been built. DAWs do
> not ship public APIs, so "working" always means "works through the
> control surface that DAW actually exposes" (see `docs/ARCHITECTURE.md`).

## Why

- **Your AI can't hear or touch your session by default.** An MCP server
  is the missing wire: transport, tracks, mixer, plug-ins, bounce — and,
  where the client supports audio, a rendered bounce the model can listen
  to and iterate on.
- **Every DAW is different.** Logic needs Mackie Control + Accessibility;
  REAPER has real scripting; Pro Tools gates its SDK. Pretending one
  integration fits all produces broken demos. This repo maps the real
  surface per DAW.
- **Every AI client is different too.** Claude/Cursor/Windsurf take local
  stdio servers; ChatGPT takes remote connectors only. Configs for all
  eight are in `configs/`, with the differences stated plainly.
- **Local-first, $0.** Servers run on your machine, next to your DAW.
  No account, no telemetry in anything shipped here, no paid tier.

## Status at a glance

| DAW | Status | What you get today |
|---|---|---|
| Logic Pro | ✅ **Working MCP** | Two upstream MCP servers (Logician, Logic Pro MCP) + local bridge pattern — `daws/logic/` |
| GarageBand | ✅ **Working bridge + MCP** | Upstream zero-dependency bridge/MCP (Accessibility + AppleScript) — `daws/garageband/` |
| BandLab (bonus) | ✅ **Working MCP** (upstream) | Node MCP server; needs your own BandLab credentials — `daws/bandlab/` |
| Ableton Live | 🟡 Config template + roadmap | OSC / MIDI Remote Script path documented; no server shipped — `daws/ableton/` |
| FL Studio | 🟡 Config template + roadmap | MIDI-scripting path documented; no server shipped — `daws/fl-studio/` |
| REAPER | 🟡 Config template + roadmap | ReaScript/OSC path documented — best next build — `daws/reaper/` |
| Pro Tools | 🟡 Config template + roadmap | PTSL/EUCON/HUI path documented; SDK is gated — `daws/pro-tools/` |
| Cubase | 🟡 Config template + roadmap | MIDI Remote (JS) path documented; no server shipped — `daws/cubase/` |
| Studio One | 🟡 Config template + roadmap | Macro/MIDI/Mackie path documented; no server shipped — `daws/studio-one/` |
| Bitwig Studio | 🟡 Config template + roadmap | Controller API (JS)/OSC path documented — strong candidate — `daws/bitwig/` |

"Config template" means: a ready-to-paste MCP client config pointing at
`templates/server-template.py` (a runnable, dependency-free MCP stub that
answers `initialize`/`tools/list` and reports its own roadmap status), so
your client wiring is proven before the real server exists. It does
**not** control the DAW, and it says so in every response.

Full matrix, including per-AI-client support: `docs/STATUS.md`.

## Get it

```bash
git clone <this-repo-url> daw-mcps
cd daw-mcps
./install.sh --dry-run          # see exactly what it would do
./install.sh --client claude --daw logic
```

`install.sh` is local-only: no network, no sudo, no downloads. It checks
your platform, substitutes your real install path into the chosen config
template, and writes the result to `./generated/` for you to review and
copy into your AI client. It never edits your client's live config
behind your back.

For a working DAW today, also install that DAW's upstream server from
its own repository (links and attribution in `docs/ATTRIBUTION.md`) —
this repo deliberately does **not** vendor other projects' code.

## Use it

1. Open your DAW and a **duplicate** of a project (never first-test on
   the only copy of a song).
2. Paste the generated config into your AI client (per-client locations
   in `configs/<client>/README.md`), restart the client.
3. Ask for a health check first, then something read-only
   ("list my tracks"), then one small change with approval.
4. Example prompts: `examples/prompts.md`. Safety rules that apply to
   every DAW: `docs/SAFETY.md`.

## Repository layout

```
configs/     one folder per AI client (Gemini, ChatGPT, Claude, Muse,
             Codex, Cursor, Perplexity, Windsurf)
daws/        one folder per DAW: status, real control surface, config,
             roadmap
docs/        STATUS, ARCHITECTURE, SAFETY, ADDING-A-DAW, ATTRIBUTION
servers/     what is (and is not) vendored here, and why
templates/   runnable MCP stub for template/roadmap DAWs
examples/    prompts that work well, per capability level
scripts/     validate.py — JSON/config + secret/path scanner
install.sh   local-only config generator
```

## Contributing

The fastest useful contribution is turning a 🟡 into a ✅: pick REAPER or
Bitwig (real scripting APIs), follow `docs/ADDING-A-DAW.md`, and keep
the honesty rule — label exactly what is verified, on which DAW version.

## License

MIT — see `LICENSE`. Upstream projects referenced here keep their own
licenses and copyrights; see `docs/ATTRIBUTION.md`.

*Not affiliated with or endorsed by Apple, Ableton, Image-Line, Cockos,
Avid, Steinberg, PreSonus, Bitwig, BandLab, or any AI vendor named here.
All product names are trademarks of their respective owners.*
