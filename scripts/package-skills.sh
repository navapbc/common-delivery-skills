#!/usr/bin/env bash
# Build one .zip per skill in dist/, ready to upload in the Claude app
# (Settings -> Capabilities -> Skills -> Upload skill).
#
# Usage: bash scripts/package-skills.sh
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/dist"
rm -rf "$out" && mkdir -p "$out"

cd "$root/skills"
for dir in */; do
  name="${dir%/}"
  [[ "$name" == _* ]] && continue
  zip -qr "$out/$name.zip" "$name" \
    -x "*/node_modules/*" "*.webm" "*.mp4" "*storage_state*.json" "*.DS_Store"
  echo "dist/$name.zip"
done
