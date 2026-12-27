#!/usr/bin/env bash
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/skills"
DEST="${1:-$HOME/.claude/skills}"
mkdir -p "$DEST"
for d in "$SRC"/*/; do name="$(basename "$d")"; rm -rf "$DEST/$name"; cp -R "$d" "$DEST/$name"; echo "installed $name"; done
echo "Done. Restart Claude Code, then ask: use ran-kpi-analysis to review this KPI file."
