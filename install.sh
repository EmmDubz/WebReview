#!/usr/bin/env bash
set -euo pipefail
URL="https://raw.githubusercontent.com/EmmDubz/WebReview/main/review-full/SKILL.md"
SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi
LOCAL_SRC="${SCRIPT_DIR:+$SCRIPT_DIR/review-full/SKILL.md}"

for DIR in "$HOME/.gemini/config/skills/review-full" "$HOME/.cursor/skills/review-full"; do
  mkdir -p "$DIR"
  if [ -n "$LOCAL_SRC" ] && [ -f "$LOCAL_SRC" ]; then
    cp "$LOCAL_SRC" "$DIR/SKILL.md"
  else
    curl -fsSL "$URL" -o "$DIR/SKILL.md"
  fi
  echo "Installed: $DIR/SKILL.md"
done
