#!/usr/bin/env bash
set -euo pipefail

# Dev-only maintainer script: symlink every skill in this repo into Claude
# Code's personal skill directory (~/.claude/skills), so a `git pull` keeps
# installed skills current. Re-run after adding, removing, or renaming a skill.

REPO="$(cd "$(dirname "$0")/.." && pwd)"
DESTS=("$HOME/.claude/skills")

for dest in "${DESTS[@]}"; do
  mkdir -p "$dest"
  for skill in "$REPO"/skills/*/*/; do
    [ -f "$skill/SKILL.md" ] || continue
    name="$(basename "$skill")"
    ln -sfn "${skill%/}" "$dest/$name"
    echo "linked $dest/$name"
  done
done
