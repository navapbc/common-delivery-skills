# Example: the UAT skill in action

A worked example you can watch, share with your team or practice on. It shows the [UAT testing skill](../../skills/uat-testing/SKILL.md) turning one user story into a test script and running that script on a sample form. The [record demo skill](../../skills/record-demo/SKILL.md) recorded the result as a video.

▶️ **Watch:** [uat-skill-demo.mp4](uat-skill-demo.mp4) (40 seconds, no audio)

## What happens in the video

1. **Test script:** from story APPLY-101 and its three acceptance criteria, the skill writes three must-pass tests plus keyboard and form checks from the Front-End Checklist.
2. **Tests run on a sample "Sample State Benefits" form:**
   - UAT-01, normal submit: ✓ pass
   - UAT-02, empty form shows clear errors: ✓ pass
   - UAT-03, phone typed as `555-010-1234`: ✗ **fail**. The form rejects the format its own hint shows.
   - K4 + K1, keyboard only (skip link, visible focus): ✓ pass
3. **Results:** the skill writes a bug report and a one-page sign-off: **Not ready**, one Major bug.

> The phone bug is **planted on purpose** so the demo has something to find. All data is made up.

## Files

| File | What it is |
| --- | --- |
| [`uat-skill-demo.mp4`](uat-skill-demo.mp4) | The finished video |
| [`demo-script.md`](demo-script.md) | Talk track for presenting the video live or adding voice-over |
| [`test-script.md`](test-script.md) | The full test script the UAT skill wrote, built from its template |
| [`app/index.html`](app/index.html) | The sample form. Open it in any browser to practice. |
| `script.html`, `results.html` | The opening and closing pages shown in the video |
| `steps.json`, `record.sh` | What the recorder clicks and types, and a one-line command to re-record |

## Practice on it yourself

1. Open `app/index.html` in your browser by double-clicking it.
2. Paste the story from `test-script.md` into the [UAT prompt](../../prompts/uat-testing.md) in your AI tool, or ask Claude to "plan UAT for this form".
3. Run the tests it gives you. Can you find the phone bug? Try the 400% zoom check (Z1), which the video couldn't show.

## Re-record the video

In Claude Code, ask: *"Re-record the UAT skill demo."* Or run:

```bash
bash examples/uat-skill-demo/record.sh
```

This needs Node.js and ffmpeg. See the [record demo skill](../../skills/record-demo/SKILL.md) for one-time setup.
