#!/usr/bin/env bash
# Re-record the research incentives skill demo video from the files in this folder.
# Needs Node.js 18+ and ffmpeg, and the recorder installed once:
#   cd skills/record-demo/recorder && npm install && npx playwright install chromium
#
# Usage: bash examples/research-incentives-demo/record.sh [speed=1]
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
recorder="$here/../../skills/record-demo/recorder"
speed="${1:-1}"
page="file://$here/outputs.html"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# steps.json uses a PAGE placeholder so it works from any folder.
sed "s#PAGE?#$page?#g" "$here/steps.json" > "$work/steps.json"

node "$recorder/record.mjs" --url "$page?s=1" \
  --steps "$work/steps.json" --out "$work/demo.webm"
bash "$recorder/postprocess.sh" "$work/demo.webm" "$here/research-incentives-demo.mp4" "$speed" 30
