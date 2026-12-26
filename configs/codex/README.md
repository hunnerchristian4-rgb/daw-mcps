# Codex

**Local stdio MCP: yes** (Codex CLI).

- Config file: `~/.codex/config.toml`. Merge the `[mcp_servers.*]`
  blocks from `config.toml` here.
- Restart Codex after editing; ask it to list MCP tools to verify.
- Codex cannot listen to audio; use bounce measurements + your ears.

Delete entries for DAWs you do not use. `logic`, `garageband`, and
`bandlab` point at upstream servers you install separately (edit the
`/ABSOLUTE/PATH/TO/...` placeholders to your checkouts — see
`docs/ATTRIBUTION.md`). `roadmap-daw` is this repo's runnable stub for
template/roadmap DAWs (Ableton, FL Studio, REAPER, Pro Tools, Cubase,
Studio One, Bitwig); it proves wiring and reports status, it does not
control a DAW. `./install.sh --client codex --daw DAW` generates a copy
with this repo's real path and your DAW filled in.
