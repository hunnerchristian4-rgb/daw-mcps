# Gemini

**Local stdio MCP: yes** (Gemini CLI). Gemini can also *listen* to
rendered audio in clients/modes that forward audio to the model —
verify with a short bounce before trusting a mix opinion; some
non-interactive modes drop audio.

- Config file: `~/.gemini/settings.json` (merge the `mcpServers` block
  from `settings.json` here), or project-level `.gemini/settings.json`.
- Extension form: `gemini-extension.json` in this folder is a template
  for packaging a server as a Gemini extension.
- Restart Gemini CLI after editing; ask it to list MCP tools to verify.

Delete entries for DAWs you do not use. `logic`, `garageband`, and
`bandlab` point at upstream servers you install separately (edit the
`/ABSOLUTE/PATH/TO/...` placeholders to your checkouts — see
`docs/ATTRIBUTION.md`). `roadmap-daw` is this repo's runnable stub for
template/roadmap DAWs (Ableton, FL Studio, REAPER, Pro Tools, Cubase,
Studio One, Bitwig); it proves wiring and reports status, it does not
control a DAW. `./install.sh --client gemini --daw DAW` generates a copy
with this repo's real path and your DAW filled in.
