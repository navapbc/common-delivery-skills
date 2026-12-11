# Example: the record demo skill in action

A worked example of the [record demo skill](../../skills/record-demo/SKILL.md) turning "Record a demo of the new apply form for Thursday's sprint review" into a demo script, a steps file and a finished video. The skill also recorded this walkthrough video itself.

▶️ **Watch:** [record-demo-skill-demo.mp4](record-demo-skill-demo.mp4) (58 seconds, no audio)

## What happens in the video

1. **The request:** the PM asks in plain words. The skill asks who's watching, where the app runs, whether it needs a login, and whether they want a script, a video or both.
2. **Demo script:** a click-by-click path with a benefit-first talk track and a "before you present" checklist. This works in any AI tool.
3. **Steps file:** in Claude Code, the script becomes `steps.json` for the browser to follow.
4. **Recording:** the skill checks for Node.js, ffmpeg and Chromium, then drives a real browser on the computer. For apps that need a login, the person signs in themselves, and the AI never sees the password. The recorder output shown is from a real run.
5. **Result:** the 9-second clip it made, playing on screen.
6. **Two ways to use it:** script only in any approved AI tool, or script plus video in Claude Code.

The clip records the sample apply form from the [UAT example](../uat-skill-demo/). All data is made up.

## Files

| File | What it is |
| --- | --- |
| [`record-demo-skill-demo.mp4`](record-demo-skill-demo.mp4) | The finished walkthrough video |
| [`demo-script.md`](demo-script.md) | Talk track for presenting the video live or adding voice-over |
| [`outputs.html`](outputs.html) | The six screens. Open it in a browser and add `?s=1` to `?s=6` to the address to move between screens. |
| [`clip/steps.json`](clip/steps.json) | The steps file the skill wrote for the apply-form clip |
| [`clip/recorder-log.txt`](clip/recorder-log.txt) | Recorder output from the latest run |
| `clip/apply-form-demo.webm` | The clip shown on screen 5, in WebM format so the recorder's browser can play it |
| `steps.json`, `record.sh` | What the walkthrough shows, and a one-line command to re-record both videos |

## Re-record the videos

In Claude Code, ask: *"Re-record the record-demo skill demo."* Or run:

```bash
bash examples/record-demo-skill-demo/record.sh
```

This needs Node.js and ffmpeg. See the [record demo skill](../../skills/record-demo/SKILL.md) for one-time setup.
