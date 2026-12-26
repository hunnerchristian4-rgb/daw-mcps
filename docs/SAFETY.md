# Safety

An MCP server that can drive your DAW can also wreck a session. These
rules apply to every DAW and client in this repo.

## Protect the music

- **First session on a duplicate project.** Never first-test a server,
  client, or prompt on the only copy of a song.
- **Approval before edits.** Configure your client to ask before
  write/destructive tools run. Read-only first: health check, list
  tracks, read the mixer.
- **Confirmed means read back.** If a tool result is not `confirmed`,
  verify in the DAW before stacking more changes on top.
- **Undo is not guaranteed.** Some operations cannot be automatically
  rolled back. Save a version before an agent session; avoid editing
  the same project by hand while the agent works.
- **Bounce paths:** check overwrite behavior before exporting over an
  existing file.

## Protect the machine

- **Localhost only.** Servers and bridges bind to 127.0.0.1. Never
  expose a DAW MCP server to the internet without authentication,
  TLS, and a tool allow-list — especially via a tunnel for a
  remote-only client (see `configs/chatgpt/README.md`).
- **Secrets stay out of git.** API credentials, `.env` files, and
  bridge tokens live outside the repo or in gitignored files. This
  repo's `.gitignore` and `scripts/validate.py` enforce the basics;
  they are a floor, not a guarantee.
- **Permissions are real.** Accessibility/Automation grants let a
  process click and type. Grant them to the specific app that runs
  the server, and revoke when you stop using it.
- **Privacy:** your AI client may send project details, file paths,
  and rendered audio to its model provider. Check that client's
  settings before using unreleased material.

## Honesty

- Label status per DAW exactly (working / bridge / template /
  roadmap). A stub that says "roadmap" is a feature, not a failure.
- A model that cannot hear audio must say so and work from
  measurements instead of inventing mix opinions.
- Report the DAW version and OS you verified on. "Works" without a
  version is how integrations rot.
