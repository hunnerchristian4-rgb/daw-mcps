# Claude

**Local stdio MCP: yes** (Claude Desktop and Claude Code).

- Claude Desktop config: `~/Library/Application Support/Claude/claude_desktop_config.json`
  on macOS (merge the `mcpServers` block from
  `claude_desktop_config.json` here), then restart Claude Desktop.
- Claude Code: project `.mcp.json` with the same `mcpServers` shape, or
  register from the terminal, e.g.
  `claude mcp add --scope user logic -- uv run --directory /ABSOLUTE/PATH/TO/logic-pro-mcp logic-pro-mcp`
- Claude cannot listen to audio; pair it with bounce measurements
  (LUFS/peak/spectrum tools) and your own ears.

Delete entries for DAWs you do not use. `logic`, `garageband`, and
`bandlab` point at upstream servers you install separately (edit the
`/ABSOLUTE/PATH/TO/...` placeholders to your checkouts — see
`docs/ATTRIBUTION.md`). `roadmap-daw` is this repo's runnable stub for
template/roadmap DAWs (Ableton, FL Studio, REAPER, Pro Tools, Cubase,
Studio One, Bitwig); it proves wiring and reports status, it does not
control a DAW. `./install.sh --client claude --daw DAW` generates a copy
with this repo's real path and your DAW filled in.
