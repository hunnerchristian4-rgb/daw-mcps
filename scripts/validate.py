#!/usr/bin/env python3
"""Validate this repo: JSON configs parse; no secrets/personal paths.

Run: python3 scripts/validate.py   (exit 1 on any problem)
"""
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SKIP_DIRS = {".git", "generated", "__pycache__", "node_modules"}

# Patterns that must never appear in a public package.
FORBIDDEN = [
    (re.compile(r"/Users/[A-Za-z0-9._-]+/"), "personal macOS home path"),
    (re.compile(r"/home/[A-Za-z0-9._-]+/"), "personal Linux home path"),
    (re.compile(r"(?i)\b(api[_-]?key|access[_-]?token|secret|password)\s*[:=]\s*['\"][^'\"]{8,}"),
     "possible inline secret"),
    (re.compile(r"\bsk-[A-Za-z0-9]{20,}\b"), "possible API key"),
    (re.compile(r"\bghp_[A-Za-z0-9]{20,}\b"), "possible GitHub token"),
]

problems = []
for path in sorted(ROOT.rglob("*")):
    if any(part in SKIP_DIRS for part in path.parts):
        continue
    if not path.is_file():
        continue
    if path.name == ".env" or path.name.endswith(".token"):
        problems.append(f"{path.relative_to(ROOT)}: secret file present")
        continue
    try:
        text = path.read_text(encoding="utf-8")
    except (UnicodeDecodeError, OSError):
        continue
    if path.suffix == ".json":
        try:
            json.loads(text)
        except json.JSONDecodeError as exc:
            problems.append(f"{path.relative_to(ROOT)}: invalid JSON ({exc})")
    for pattern, label in FORBIDDEN:
        if pattern.search(text):
            problems.append(f"{path.relative_to(ROOT)}: {label}")

if problems:
    print("VALIDATION FAILED:")
    for problem in problems:
        print(" -", problem)
    sys.exit(1)
print("OK: JSON configs parse; no secrets or personal paths found.")
