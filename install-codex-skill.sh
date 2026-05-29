#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$REPO_ROOT/plugins/android-reverse-engineering/skills/android-reverse-engineering"
DEST_ROOT="${CODEX_SKILLS_DIR:-$HOME/.agents/skills}"
DEST="$DEST_ROOT/android-reverse-engineering"

if [[ ! -f "$SRC/SKILL.md" ]]; then
  echo "Error: skill source not found: $SRC" >&2
  exit 1
fi

mkdir -p "$DEST_ROOT"
rm -rf "$DEST"
cp -R "$SRC" "$DEST"

# Preserve executable bits for shell scripts.
chmod +x "$DEST"/scripts/*.sh 2>/dev/null || true

echo "Installed Codex skill to: $DEST"
echo 'Use it in Codex with: $android-reverse-engineering'
echo "Restart Codex if it does not appear immediately."
