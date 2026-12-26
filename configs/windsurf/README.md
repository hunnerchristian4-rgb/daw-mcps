# Windsurf

**Local stdio MCP: yes.**

- Config file: `~/.codeium/windsurf/mcp_config.json`. Merge the
  `mcpServers` block from `mcp_config.json` here.
- Refresh MCP servers from Windsurf's settings after editing.

Delete entries for DAWs you do not use. `logic`, `garageband`, and
`bandlab` point at upstream servers you install separately (edit the
`/ABSOLUTE/PATH/TO/...` placeholders to your checkouts — see
`docs/ATTRIBUTION.md`). `roadmap-daw` is this repo's runnable stub for
template/roadmap DAWs (Ableton, FL Studio, REAPER, Pro Tools, Cubase,
Studio One, Bitwig); it proves wiring and reports status, it does not
control a DAW. `./install.sh --client windsurf --daw DAW` generates a copy
with this repo's real path and your DAW filled in.
