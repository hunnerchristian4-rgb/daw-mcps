# Cursor

**Local stdio MCP: yes.**

- Config file: `~/.cursor/mcp.json` (global) or `.cursor/mcp.json`
  (project). Merge the `mcpServers` block from `mcp.json` here.
- Restart Cursor / refresh MCP servers in Settings, then check the
  server shows as connected with its tools listed.

Delete entries for DAWs you do not use. `logic`, `garageband`, and
`bandlab` point at upstream servers you install separately (edit the
`/ABSOLUTE/PATH/TO/...` placeholders to your checkouts — see
`docs/ATTRIBUTION.md`). `roadmap-daw` is this repo's runnable stub for
template/roadmap DAWs (Ableton, FL Studio, REAPER, Pro Tools, Cubase,
Studio One, Bitwig); it proves wiring and reports status, it does not
control a DAW. `./install.sh --client cursor --daw DAW` generates a copy
with this repo's real path and your DAW filled in.
