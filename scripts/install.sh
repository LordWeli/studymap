#!/usr/bin/env bash
# Copies the skill folder to your agent's skills directory.
# Usage: scripts/install.sh [target-dir]   (default: ~/.claude/skills)
set -euo pipefail
src="$(cd "$(dirname "$0")/.." && pwd)/skills/studymap"
dest="${1:-${SKILLS_DIR:-$HOME/.claude/skills}}"
mkdir -p "$dest"
rm -rf "$dest/studymap"
cp -r "$src" "$dest/studymap"
echo "Installed to $dest/studymap"
