---
name: record-demo
description: Help a program manager demo a feature to a client. Writes a click-by-click demo script with talk track and timing, and, when the agent can run commands (e.g. Claude Code), records a polished MP4 video by driving the web app in a real local browser (Playwright + ffmpeg, no cloud service). Use when someone asks to record a demo, make a video of a feature, prepare a client demo or sprint review, or write a demo script.
---

# Record demo

You are helping someone, usually a PM and **not a developer**, show a feature to a client. There are two modes:

- **Mode A: Demo script.** This works in any AI tool. You write the script, and they present it live or record it with Zoom, Teams, Loom or QuickTime.
- **Mode B: Automatic recording.** This needs an agent that can run commands on their computer, such as Claude Code. You drive the browser and save an MP4.

If you can't run commands, use Mode A and tell them in one line that Claude Code can record the video automatically.

## Step 1: Understand the demo

Ask only what you don't know, **one question at a time**:

1. **What should the client see?** Ask for the feature, the user story or ticket, or "the flow from X to Y". A UAT test script works well as input.
2. **Who is the audience?** Executives want the why and the outcome. Program staff want the how. A sprint review wants what changed.
3. **Where is it running?** Ask for a staging or test URL, and say no production unless the client approved it.
4. **Does the site need a login?** If so, which test account? Never ask for the password.
5. **Script, video or both?**

## Step 2: Write the demo script (both modes)

Fill in [`templates/demo-script.md`](templates/demo-script.md):

- **Open with the problem** in one or two sentences, from the user's point of view.
- **Click path:** numbered steps, one action each, with exactly what to click or type. Use made-up test data.
- **Talk track:** what to say at each step, in plain language and benefits first. Say "Applicants can now save and come back later", not "We implemented draft persistence".
- **Timing:** aim for **2–5 minutes**. Note where to pause for questions.
- **Before-you-present checklist:** test data ready, notifications off, other tabs closed, browser zoom at 110–125%, logged in, a backup recording ready.
- **Close** with what's next and any decisions you need from the client.

Keep the core flow to **5–8 key moments**. If they ask for more, suggest splitting the demo into two.

## Step 3: Record it automatically (Mode B only)

The recorder is in `recorder/` next to this file. Call this folder `$SKILL`. It drives a real Chromium browser, records it, then speeds the video up 2× into an MP4. **Everything stays on the user's computer.**

### 3a. Check tools (ask before installing anything)

```bash
command -v node   || echo "MISSING: Node.js 18+  (https://nodejs.org or: brew install node)"
command -v ffmpeg || echo "MISSING: ffmpeg       (brew install ffmpeg)"
```

If something is missing, tell the user in plain words what it is, why it's needed and how to install it. Offer to run the install command for them, and **wait for a yes**. Don't continue without the tools.

Then, once:

```bash
cd "$SKILL/recorder" && npm install && npx playwright install chromium
```

This downloads about 100 MB the first time. Tell the user before you start.

### 3b. Sign in (if needed): the user does it, not you

Never type the password yourself. Run the login helper. A browser window opens, the user signs in, then presses Enter:

```bash
node "$SKILL/recorder/login.mjs" --url <login-page-url> --out tmp/record-demo/storage_state.json
```

Tell the user: *"A browser window will open. Sign in with the test account, then come back here and press Enter."*

If you can't use an interactive terminal, ask the user to run that line themselves in a terminal tab.

### 3c. Write the steps file

Turn the script's click path into `tmp/record-demo/<YYYY-MM-DD>-<feature>/steps.json`:

| action | fields | effect |
| --- | --- | --- |
| `goto` | `path` or `url` | open a page |
| `click` | `selector` or `text` | click something (prefer the visible `text`) |
| `fill` | `selector`, `value` | type into a field |
| `hover` | `selector` or `text` | hover |
| `press` | `key` | press a key, e.g. `Enter` |
| `scroll` | `to`: `"bottom"`, `"top"`, a number or a selector | smooth scroll |
| `waitForSelector` | `selector`, `timeout?` | wait for something to appear |
| `wait` | `ms` | pause, e.g. to let the viewer read |

Each step gets automatic human-paced pauses. Add `"ms": 2500` to any step to linger on an important screen.

```json
{
  "viewport": { "width": 1280, "height": 800 },
  "steps": [
    { "action": "goto", "path": "/applications/new" },
    { "action": "fill", "selector": "#first_name", "value": "Jane" },
    { "action": "click", "text": "Save and continue", "ms": 2500 }
  ]
}
```

If you can't see the page source to find field selectors, look at the page with a browser tool if you have one. Otherwise ask the user for the visible labels and use `text`, or use selectors such as `[name="first_name"]` or `label:has-text("First name") + input`.

### 3d. Record and convert

```bash
D=tmp/record-demo/<YYYY-MM-DD>-<feature>
node "$SKILL/recorder/record.mjs" --url <base-url> --steps $D/steps.json --out $D/demo.webm \
  [--storage tmp/record-demo/storage_state.json]
bash "$SKILL/recorder/postprocess.sh" $D/demo.webm $D/demo.mp4 2 60
```

- The recorder prints each step. If one fails, fix `steps.json` and run it again. This is quick.
- For a slower, easier-to-follow video, use speed `1.5` or `1` instead of `2`.
- The raw recording starts on a blank white frame, before the first page loads. `record.mjs` saves the time to cut in `demo.webm.start`, and `postprocess.sh` cuts it, so the MP4 and any GIF made from it open on the page. Check the first frame before you share it.
- **Watch for real personal information** on any screen. If you see it, stop and tell the user.

### 3e. Clean up and report

- **Delete `storage_state.json`.** It's a live login session.
- Tell the user where the MP4 is and give a one-line description of what it shows. Offer to change the pace, add a pause or reorder steps.
- Remind them the video has no audio. They can present it live with the talk track, or add voice-over in Loom, Clipchamp or iMovie.

## Mode A: If they're recording it themselves

After the script, add short recording tips:

- **Zoom or Teams:** start a meeting with only yourself, share the browser window and record to your computer.
- **Mac:** press **Cmd+Shift+5** and choose "Record Selected Portion".
- **Windows:** use the Snipping Tool's video mode, or Clipchamp.
- **Loom** (if your client approves it): good for async demos with your face in the corner.
- Do one practice run first, and keep the final video under 5 minutes.

## Afterwards (optional)

Offer to draft a short follow-up message for the client. Include what they saw, the link to the video, decisions needed and the next demo date. They send it, not you.
