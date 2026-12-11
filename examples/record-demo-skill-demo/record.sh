#!/usr/bin/env bash
# Re-record the record-demo skill demo. Two passes:
#   1. Use the skill's recorder to make the short apply-form clip shown on screen 5.
#   2. Record the six-screen walkthrough (outputs.html) that plays that clip.
# Needs Node.js 18+ and ffmpeg, and the recorder installed once:
#   cd skills/record-demo/recorder && npm install && npx playwright install chromium
#
# Usage: bash examples/record-demo-skill-demo/record.sh
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
recorder="$repo/skills/record-demo/recorder"
clipdir="$repo/tmp/record-demo/apply-form"     # the skill's usual working folder (gitignored)
mkdir -p "$clipdir"

# 1. The clip: the sample apply form from the UAT example, happy path.
node "$recorder/record.mjs" --url "file://$repo/examples/uat-skill-demo/app/index.html" \
  --steps "$here/clip/steps.json" --out "$clipdir/clip.webm" 2> "$clipdir/log.txt"
bash "$recorder/postprocess.sh" "$clipdir/clip.webm" "$clipdir/apply-form-demo.mp4" 1.5 30 >> "$clipdir/log.txt"
sed "s#$repo/##g" "$clipdir/log.txt" > "$here/clip/recorder-log.txt"
# WebM (VP9) so the recorder's Chromium can play it inside outputs.html.
ffmpeg -v error -y -i "$clipdir/apply-form-demo.mp4" -c:v libvpx-vp9 -b:v 0 -crf 40 -an \
  -vf scale=960:-1 "$here/clip/apply-form-demo.webm"

# 2. The walkthrough.
page="file://$here/outputs.html"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
sed "s#PAGE?#$page?#g" "$here/steps.json" > "$work/steps.json"
node "$recorder/record.mjs" --url "$page?s=1" --steps "$work/steps.json" --out "$work/demo.webm"
bash "$recorder/postprocess.sh" "$work/demo.webm" "$here/record-demo-skill-demo.mp4" 1 30
