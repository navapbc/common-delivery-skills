#!/usr/bin/env bash
# Re-record the UAT skill demo video from the files in this folder.
# Needs Node.js 18+ and ffmpeg, and the recorder installed once:
#   cd skills/record-demo/recorder && npm install && npx playwright install chromium
#
# Usage: bash examples/uat-skill-demo/record.sh [speed=1.5]
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
recorder="$here/../../skills/record-demo/recorder"
speed="${1:-1.5}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# steps.json uses APP and RESULTS placeholders so it works from any folder.
sed -e "s#APP?#file://$here/app/index.html?#g" \
    -e "s#RESULTS#file://$here/results.html#" \
    "$here/steps.json" > "$work/steps.json"

node "$recorder/record.mjs" --url "file://$here/script.html" \
  --steps "$work/steps.json" --out "$work/demo.webm"
bash "$recorder/postprocess.sh" "$work/demo.webm" "$here/uat-skill-demo.mp4" "$speed" 60
