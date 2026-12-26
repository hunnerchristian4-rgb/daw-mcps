# Muse

**Local stdio MCP: check your Muse version's connector support.**
Muse connects to external services through connectors; whether your
build accepts a local stdio MCP server directly, or needs the server
exposed through a connector, depends on the version and plan.

- `mcp-servers.json` here is the canonical `mcpServers` block for this
  repo's servers, ready to paste wherever your Muse build accepts
  MCP configuration.
- If local stdio is not accepted, the honest options are: use a
  client above for DAW control, or expose the server through a
  properly authenticated connector — never an unauthenticated public
  tunnel to a process that can edit your projects (see
  `docs/SAFETY.md`).

Delete entries for DAWs you do not use. `logic`, `garageband`, and
`bandlab` point at upstream servers you install separately (edit the
`/ABSOLUTE/PATH/TO/...` placeholders to your checkouts — see
`docs/ATTRIBUTION.md`). `roadmap-daw` is this repo's runnable stub for
template/roadmap DAWs (Ableton, FL Studio, REAPER, Pro Tools, Cubase,
Studio One, Bitwig); it proves wiring and reports status, it does not
control a DAW. `./install.sh --client muse --daw DAW` generates a copy
with this repo's real path and your DAW filled in.
