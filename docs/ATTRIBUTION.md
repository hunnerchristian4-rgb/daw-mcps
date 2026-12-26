# Attribution

This repository is an original meta-package: documentation, config
templates, an installer, and a stub server. It does **not** vendor,
copy, or redistribute any upstream project's code. The working
servers it points at are separate projects by their own authors,
each MIT-licensed at the time of writing — install them from their
own repositories and keep their license notices.

| Project | DAW | Author (per its LICENSE) | License |
|---|---|---|---|
| Logician | Logic Pro | Alexander Banning | MIT |
| Logic Pro MCP (`logic-pro-mcp`) | Logic Pro | Rosa Synthesiz (Vivek Saro) | MIT |
| GarageBand LLM Bridge | GarageBand | GarageBand LLM Bridge contributors | MIT |
| bandlab-mcp | BandLab | Berkant Acun | MIT |

Notes:

- Copyright lines above are copied from each project's `LICENSE`
  file as found in a local checkout; check the upstream repo for the
  current notice before redistributing anything.
- Local setups also commonly include small personal bridge processes
  (e.g. a per-client proxy with a local auth token). Those are
  described generically in `docs/ARCHITECTURE.md`; no personal
  bridge code, tokens, or machine-specific paths are included here.
- DAW and AI product names are trademarks of their respective
  owners. Nothing here is affiliated with or endorsed by them.
