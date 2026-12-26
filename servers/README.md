# Servers

No third-party server code is vendored in this repository.

| DAW | Server | Where it lives |
|---|---|---|
| Logic Pro | Logician / Logic Pro MCP | Upstream repos (see `docs/ATTRIBUTION.md`) |
| GarageBand | GarageBand LLM Bridge | Upstream repo |
| BandLab | bandlab-mcp | Upstream repo |
| Ableton, FL Studio, REAPER, Pro Tools, Cubase, Studio One, Bitwig | — | Roadmap; `templates/server-template.py` stub only |

Why not vendor? Upstream projects move fast, carry their own
licenses and release processes, and are large (build artifacts,
dependencies). A meta-package that points at them — with configs for
every AI client and honest status per DAW — stays correct longer
than a frozen copy.

When a roadmap DAW gets a real server built *for* this repo, it
lands here as `servers/<daw>/` with its own README, tests, and a
status update in `docs/STATUS.md`. See `docs/ADDING-A-DAW.md`.
