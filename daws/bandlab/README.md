# BandLab (bonus)

**Status: ✅ Working MCP (upstream)**

## What exists today

An upstream Node/TypeScript MCP server (MIT) talks to BandLab's web
API. It is included because it was part of the original local setup,
even though BandLab is a browser DAW rather than a desktop one.

## Real control surface

HTTPS API with your own account credentials. Credentials live in a
local `.env` that must never be committed (this repo's `.gitignore`
blocks it); an `.env.example` with blank values is the only safe thing
to share. An empty/unconfigured `.env` means the server starts but
cannot act — configure it before judging it broken.

## Config

```json
{
  "mcpServers": {
    "bandlab": {
      "command": "node",
      "args": ["/ABSOLUTE/PATH/TO/bandlab-mcp/dist/index.js"]
    }
  }
}
```

Per-AI-client versions of this config live in `../../configs/`;
`./install.sh --client <client> --daw bandlab` generates one with your
real paths filled in.

## Roadmap / notes

- Build the upstream project first so `dist/index.js` exists.
- Treat the credential file like a password; rotate if ever shared.

## Safety

Work on a duplicate project first, require approval before edits, and
treat "confirmed" as "read back from the DAW" — anything else is a
guess. Full rules: `../../docs/SAFETY.md`.
