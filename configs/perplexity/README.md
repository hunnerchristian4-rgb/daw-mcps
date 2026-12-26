# Perplexity

**Local stdio MCP: desktop app only, version-dependent.** Perplexity's
desktop app has offered local MCP server support (added as JSON in its
settings); the web app cannot run local servers. Check your installed
version's settings for an MCP/connectors section before relying on
this — if it is absent, this config has nowhere to go yet.

- Where supported, the shape is the same `mcpServers` JSON as
  `mcp.json` here; paste it into the app's MCP settings.
- Expect search/answer workflows, not long agentic DAW sessions.

Delete entries for DAWs you do not use. `logic`, `garageband`, and
`bandlab` point at upstream servers you install separately (edit the
`/ABSOLUTE/PATH/TO/...` placeholders to your checkouts — see
`docs/ATTRIBUTION.md`). `roadmap-daw` is this repo's runnable stub for
template/roadmap DAWs (Ableton, FL Studio, REAPER, Pro Tools, Cubase,
Studio One, Bitwig); it proves wiring and reports status, it does not
control a DAW. `./install.sh --client perplexity --daw DAW` generates a copy
with this repo's real path and your DAW filled in.
