# ChatGPT

**Local stdio MCP: no.** This is the one client here that cannot run a
server on your machine directly. ChatGPT connects to **remote** MCP
servers (HTTPS) through its connector/developer-mode features, subject
to plan and workspace settings.

What that means for DAW control:

1. A DAW lives on your machine; ChatGPT's servers cannot reach it.
2. Bridging the gap means exposing a local process to the internet
   (tunnel/reverse proxy) — a process that can edit and delete tracks
   in your projects. Do not do this without authentication, TLS, and
   a tool allow-list. An unauthenticated tunnel to a DAW MCP server
   is remote control of your studio for anyone who finds the URL.
3. The safer pattern used by local bridges: keep the MCP server and
   DAW on localhost, and let a *local* client (Gemini, Claude, Codex,
   Cursor, Windsurf) drive it. Use ChatGPT for planning, lyrics, and
   mix notes you paste in.

If you do run a remote MCP endpoint you control, register its HTTPS
URL in ChatGPT's connector settings; there is no local config file to
paste, which is why this folder has no JSON template. `./install.sh
--client chatgpt --daw <daw>` copies this README as a reminder rather
than pretending a local config exists.

Delete entries for DAWs you do not use. `logic`, `garageband`, and
`bandlab` point at upstream servers you install separately (edit the
`/ABSOLUTE/PATH/TO/...` placeholders to your checkouts — see
`docs/ATTRIBUTION.md`). `roadmap-daw` is this repo's runnable stub for
template/roadmap DAWs (Ableton, FL Studio, REAPER, Pro Tools, Cubase,
Studio One, Bitwig); it proves wiring and reports status, it does not
control a DAW. `./install.sh --client chatgpt --daw DAW` generates a copy
with this repo's real path and your DAW filled in.
