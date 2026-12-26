#!/usr/bin/env python3
"""Minimal, dependency-free MCP server stub for roadmap DAWs.

This is a CONFIG TEMPLATE, not a DAW controller. It speaks just enough
MCP over stdio (initialize, tools/list, tools/call, ping) to prove your
AI client's wiring works, and its single tool honestly reports that the
target DAW integration is still on the roadmap.

Usage:  python3 server-template.py --daw reaper
"""
import argparse
import json
import sys

ROADMAP = {
    "ableton": "OSC (AbletonOSC-style) + MIDI Remote Scripts",
    "fl-studio": "MIDI scripting (Python controller scripts)",
    "reaper": "ReaScript (Lua/Python) + OSC",
    "pro-tools": "PTSL scripting SDK (gated) / EUCON / HUI",
    "cubase": "MIDI Remote API (JavaScript) / Mackie Control",
    "studio-one": "Macros + MIDI/Mackie Control (no public scripting API)",
    "bitwig": "Controller API (JavaScript) + OSC",
}


def send(obj):
    sys.stdout.write(json.dumps(obj) + "\n")
    sys.stdout.flush()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--daw", default="unknown",
                        help="DAW slug this stub stands in for")
    args = parser.parse_args()
    daw = args.daw
    surface = ROADMAP.get(daw, "to be documented")

    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            msg = json.loads(line)
        except json.JSONDecodeError:
            continue
        method = msg.get("method", "")
        msg_id = msg.get("id")
        if msg_id is None:  # notification, no reply
            continue
        if method == "initialize":
            result = {
                "protocolVersion": "2024-11-05",
                "capabilities": {"tools": {}},
                "serverInfo": {"name": f"daw-mcps-{daw}-template",
                               "version": "0.1.0"},
            }
        elif method == "tools/list":
            result = {"tools": [{
                "name": "daw_status",
                "description": (
                    f"Report integration status for {daw}. This is a "
                    "config template: it does not control the DAW yet."),
                "inputSchema": {"type": "object", "properties": {}},
            }]}
        elif method == "tools/call":
            text = (
                f"{daw}: status = config template + roadmap. No DAW "
                f"control is implemented in this stub. Planned control "
                f"surface: {surface}. See daws/{daw}/README.md in the "
                "daw-mcps repository.")
            result = {"content": [{"type": "text", "text": text}],
                      "isError": False}
        elif method == "ping":
            result = {}
        else:
            send({"jsonrpc": "2.0", "id": msg_id,
                  "error": {"code": -32601,
                            "message": f"Method not found: {method}"}})
            continue
        send({"jsonrpc": "2.0", "id": msg_id, "result": result})


if __name__ == "__main__":
    main()
