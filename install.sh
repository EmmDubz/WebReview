#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/review-full/SKILL.md"

for DIR in "$HOME/.gemini/config/skills/review-full" "$HOME/.cursor/skills/review-full"; do
  mkdir -p "$DIR"
  cp "$SRC" "$DIR/SKILL.md"
  echo "Installed: $DIR/SKILL.md"
done
