#!/usr/bin/env bash
# DAW MCPs — local-only config generator.
#
# What it does:   checks your platform, takes the config template for the
#                 AI client + DAW you pick, substitutes this repo's real
#                 absolute path, and writes the result to ./generated/
#                 for you to review and copy into your client.
# What it never:  downloads anything, uses sudo, edits your AI client's
#                 live config, or touches a DAW. No network at all.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLIENT=""
DAW=""
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: ./install.sh --client <client> --daw <daw> [--dry-run]

Clients: gemini chatgpt claude muse codex cursor perplexity windsurf
DAWs:    logic garageband ableton fl-studio reaper pro-tools cubase
         studio-one bitwig bandlab

Examples:
  ./install.sh --dry-run --client claude --daw logic
  ./install.sh --client cursor --daw reaper
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --client) CLIENT="${2:-}"; shift 2 ;;
    --daw) DAW="${2:-}"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; usage >&2; exit 2 ;;
  esac
done

if [ -z "$CLIENT" ] || [ -z "$DAW" ]; then
  echo "Both --client and --daw are required." >&2
  usage >&2
  exit 2
fi

case "$CLIENT" in
  gemini|chatgpt|claude|muse|codex|cursor|perplexity|windsurf) ;;
  *) echo "Unknown client: $CLIENT" >&2; exit 2 ;;
esac

case "$DAW" in
  logic|garageband|ableton|fl-studio|reaper|pro-tools|cubase|studio-one|bitwig|bandlab) ;;
  *) echo "Unknown DAW: $DAW" >&2; exit 2 ;;
esac

echo "DAW MCPs installer (local-only, no network, no sudo)"
echo "  platform : $(uname -s) $(uname -m)"
echo "  repo     : $REPO_DIR"
echo "  client   : $CLIENT"
echo "  daw      : $DAW"

if command -v python3 >/dev/null 2>&1; then
  echo "  python3  : $(python3 --version 2>&1)"
else
  echo "  python3  : NOT FOUND (needed for templates/server-template.py and GarageBand)" >&2
fi
if command -v node >/dev/null 2>&1; then
  echo "  node     : $(node --version 2>&1)"
else
  echo "  node     : not found (only needed for the BandLab server)"
fi

# Honest status reminder per DAW.
case "$DAW" in
  logic)      echo "  status   : WORKING MCP (upstream server; see daws/logic/README.md)" ;;
  garageband) echo "  status   : WORKING bridge + MCP (upstream; see daws/garageband/README.md)" ;;
  bandlab)    echo "  status   : WORKING MCP (upstream; needs your own credentials)" ;;
  *)          echo "  status   : CONFIG TEMPLATE + ROADMAP — no DAW control yet (see daws/$DAW/README.md)" ;;
esac

# Pick the template file for this client.
case "$CLIENT" in
  gemini)     TEMPLATE="configs/gemini/settings.json" ;;
  chatgpt)    TEMPLATE="configs/chatgpt/README.md" ;;
  claude)     TEMPLATE="configs/claude/claude_desktop_config.json" ;;
  muse)       TEMPLATE="configs/muse/mcp-servers.json" ;;
  codex)      TEMPLATE="configs/codex/config.toml" ;;
  cursor)     TEMPLATE="configs/cursor/mcp.json" ;;
  perplexity) TEMPLATE="configs/perplexity/mcp.json" ;;
  windsurf)   TEMPLATE="configs/windsurf/mcp_config.json" ;;
esac

SRC="$REPO_DIR/$TEMPLATE"
if [ ! -f "$SRC" ]; then
  echo "Template missing: $TEMPLATE" >&2
  exit 1
fi

OUT_DIR="$REPO_DIR/generated"
OUT="$OUT_DIR/${CLIENT}-${DAW}-$(basename "$TEMPLATE")"

echo "  template : $TEMPLATE"
echo "  output   : generated/$(basename "$OUT")"

if [ "$DRY_RUN" -eq 1 ]; then
  echo
  echo "Dry run — nothing written. Re-run without --dry-run to generate."
  exit 0
fi

mkdir -p "$OUT_DIR"
# Substitute the placeholder install path and the DAW name. Templates use
# /ABSOLUTE/PATH/TO/daw-mcps and the literal token __DAW__.
sed -e "s|/ABSOLUTE/PATH/TO/daw-mcps|$REPO_DIR|g" \
    -e "s|__DAW__|$DAW|g" \
    "$SRC" > "$OUT"

echo
echo "Wrote: $OUT"
echo "Next: read configs/$CLIENT/README.md for where this goes in $CLIENT,"
echo "      review the file, then copy/merge it in yourself and restart $CLIENT."
if [ "$CLIENT" = "chatgpt" ]; then
  echo "Note: ChatGPT cannot run local stdio MCP servers — see configs/chatgpt/README.md."
fi
