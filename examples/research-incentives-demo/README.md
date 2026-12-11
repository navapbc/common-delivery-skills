# Example: the research incentives skill in action

A worked example of the [research incentives skill](../../skills/research-incentives/SKILL.md) planning payments for a **made-up** usability study: 6 participants at $75 each, with sessions Wednesday to Friday, March 10–12, 2027. The [record demo skill](../../skills/record-demo/SKILL.md) recorded the output as a video.

▶️ **Watch:** [research-incentives-demo.mp4](research-incentives-demo.mp4) (57 seconds, no audio)

> The project, ODC code, people and links are all **placeholders**, so the video is safe to share. For real values, use your project config and the current [Research Incentives SOP](https://navasage.atlassian.net/wiki/spaces/Grantsgov/pages/2956067182/Research+Incentives+SOP).

## What happens in the video

1. **The request:** the PM describes the study in one sentence and pastes the project config. The skill works out the total: 6 × $75 = $450.
2. **Timeline:** worked back from the first session. Submit the Eden request by Tue Feb 23 for a week of slack, and by Tue Mar 2 at the latest, so funds arrive Fri Mar 5.
3. **Eden draft:** every answer is ready to paste, with the reminder to add contract leads **by comment**.
4. **W-9 check:** P4 is already at $1,850 this year, so one more $75 crosses the $1,900 cut-off. The skill says **hold** until Finance has a W-9 on file.
5. **Receipt plan:** reminder and cancel dates for each session day. Weekend dates move earlier, so no reward passes day 7.
6. **Messages:** the thank-you email with receipt link and the W-9 notice, drafted for the PM to review and send.

## Files

| File | What it is |
| --- | --- |
| [`research-incentives-demo.mp4`](research-incentives-demo.mp4) | The finished video |
| [`demo-script.md`](demo-script.md) | Talk track for presenting the video live or adding voice-over |
| [`outputs.html`](outputs.html) | The skill's output, one screen per step. Open it in a browser and add `?s=1` to `?s=6` to the address to move between screens. |
| `steps.json`, `record.sh` | What the recorder shows, and a one-line command to re-record |

## Re-record the video

In Claude Code, ask: *"Re-record the research incentives demo."* Or run:

```bash
bash examples/research-incentives-demo/record.sh
```

This needs Node.js and ffmpeg. See the [record demo skill](../../skills/record-demo/SKILL.md) for one-time setup.
