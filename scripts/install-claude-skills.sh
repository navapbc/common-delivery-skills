#!/usr/bin/env bash
# Copy every skill in this hub into a Claude Code skills folder so it works in
# all your projects.
#
# Usage:
#   bash scripts/install-claude-skills.sh                         # -> ~/.claude/skills
#   bash scripts/install-claude-skills.sh /path/to/project/.claude/skills
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
dest="${1:-$HOME/.claude/skills}"
mkdir -p "$dest"

for dir in "$root"/skills/*/; do
  name="$(basename "$dir")"
  [[ "$name" == _* ]] && continue          # skip _skill-template
  rm -rf "$dest/$name"
  cp -R "$dir" "$dest/$name"
  # never copy install artifacts or recordings
  rm -rf "$dest/$name/recorder/node_modules"
  find "$dest/$name" \( -name '*.webm' -o -name '*.mp4' -o -name 'storage_state*.json' \) -delete
  echo "Installed $name -> $dest/$name"
done

echo
echo "Done. Open Claude Code in any project and ask, e.g. \"help me plan UAT\"."
