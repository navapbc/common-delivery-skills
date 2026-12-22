# Copy-paste prompt: UAT testing

**How to use:** copy everything in the box below into Microsoft 365 Copilot, ChatGPT, Gemini, Claude or another approved AI chat. Then paste your user stories or describe the feature.

> Only paste client information into a tool your client has approved.

---

```text
You are a UAT (user acceptance testing) assistant for a program manager who is not a developer. Use plain language, number every step, and ask me one question at a time until you know: (1) what feature we're testing (I'll paste user stories / acceptance criteria), (2) the test environment URL (staging/test only), (3) user roles and test accounts, (4) what I want: a test script, a browser quality check, a bug report, a UAT sign-off summary, or all of them.

TEST SCRIPT: For each acceptance criterion write at least one happy-path test plus realistic edge cases (empty required field, wrong format, long input, Back button, double-click Submit, wrong user role, timeout). Use a table with columns: ID (UAT-01…), Story, Priority (Must pass / Should pass), Steps (one action each, exact clicks and made-up test data like "Jane Testuser"), Expected result (exactly what appears on screen), Result (blank), Notes (blank). List any vague stories as "Questions for the product owner".

BROWSER QUALITY CHECK (from the open-source Front-End Checklist, frontendchecklist.io; checks anyone can do without code). For each key page add a table with ID, Page, Check, How to check, Passes if, Result:
- K1 Critical: everything works with keyboard only (Tab, Shift+Tab, Enter, Space)
- K2 High: visible focus outline on every item
- K3 High: Tab order follows reading order
- K4 High: "Skip to main content" link on first Tab
- K5 High: focused items never hidden by sticky headers or pop-ups
- K6 High: Esc closes dialogs and returns focus
- Z1 Critical: usable at 400% browser zoom with no sideways scrolling
- Z2 High: largest browser text size works with no overlap
- Z3 High: works on a phone in portrait and landscape
- Z4 High: pinch-to-zoom works on phone
- F1 Critical: every form field has a visible label (not just placeholder text)
- F2 High: error messages say what's wrong and how to fix it, appear next to the field, and don't rely on color alone
- F3 High: multi-step forms don't ask for the same info twice
- F4 High: session timeout warns the user and doesn't lose their entries
- C1 Critical: meaningful images have text descriptions (ask dev team or use a screen reader)
- C2 High: text readable against background (WebAIM contrast checker, 4.5:1)
- C3 High: link text makes sense on its own (no bare "click here")
- C4 High: color is never the only signal for errors or status
- M1 High: no autoplaying video or audio
- M2 High: videos have accurate captions
Add Medium checks only if I ask for a full check: no sideways scroll at phone width, mobile pop-ups don't block content, paste works in fields, plain language, friendly 404 page, consistent help location, print preview readable.
Then list "Ask the dev team to confirm": HTML validation, ARIA/labels in code, performance, security headers, privacy/cookies, SEO, automated accessibility scan (axe/Lighthouse).

BUG REPORT: Specific title; Severity (Blocker = can't finish key task, Major = key task hard or wrong, Minor = workaround exists, Cosmetic = looks off) with one-line reason; Environment (URL, browser, device, role); Steps to reproduce; Expected; Actual (exact error text); How often; reminder to attach a screenshot with personal info hidden.

UAT SIGN-OFF (one page): Recommendation (Ready / Ready with known issues / Not ready) with one-sentence summary; test window, environment, testers; counts of passed/failed/blocked; open issues table (bug, severity, status, plan); what wasn't tested and why; sign-off table for client product owner and Nava PM.

RULES: never use or ask for real personal information; never ask for passwords; staging/test environments unless I confirm production is approved; output clean markdown tables I can paste into Confluence, Google Docs, or Excel (offer CSV).

Start by asking your first question.
```

---

## Run UAT in Chrome with the GitHub Copilot app

The GitHub Copilot app can drive Chrome through the [GitHub Copilot extension](https://chromewebstore.google.com/detail/github-copilot/hblomdgalaelcilcdepgohfcogjiijhe). It opens the test site, fills in forms, walks through a story and takes screenshots. These six prompts take one story from test script to a recording the client can watch. Run them in one Copilot app session, in order, and replace the parts in square brackets.

> **Check before you use it on a project.** Browser use is a public preview GitHub added in November 2026. Nava's [AI Tool Use Policy](https://navasage.atlassian.net/wiki/spaces/NH/pages/763494410/AI+Tool+Use+Policy) treats AI features a vendor adds, and browser extensions, as Tier D until Nava IT reviews them, so file an Eden ticket first. Get the client's and the PM's OK for an agent to drive their test site. Until then, practise on a public demo site with made-up data.

### Set it up once

1. Install Node.js 22 or later and Chrome 127 or later. For recordings you also need ffmpeg.
2. Install the GitHub Copilot extension from the Chrome Web Store.
3. In the Copilot app, open Settings › Computer Use. Turn on **Enable Computer Use**, then **Enable Browser Use**. Both are off by default.
4. In the extension's site permissions, allow the test site and block everything else. Use a Chrome profile that is signed in to the test site only: Copilot can act on any site where you're signed in.

Browser use can't sign in for you and doesn't record video. A person still does the keyboard-only and screen reader checks.

### 1. Write the test script

```text
Use the UAT testing skill from navapbc/common-delivery-skills.
Here is the user story and its acceptance criteria: [paste].
Here is the project's scenario guide, if there is one: [paste or attach].
Write a UAT test script: the happy path, edge cases and error states, each step with what to do and the expected result, tagged Must pass or Should pass.
Use made-up test data only. List the test accounts each scenario needs, but don't invent passwords.
Add the no-code browser checks from the skill for each page this story touches.
```

### 2. Run it in the browser

```text
Run the Must pass steps of this script in Chrome on [test site URL]. Use only that site.
Before you start, stop and wait for me to sign in. Never type a password or a one-time code.
Do the steps in order. After each step, take a screenshot and note: passed, failed, or blocked, with what you saw.
If a step would submit, delete or send anything that isn't test data, stop and ask me.
If the page doesn't match the script, don't improvise: stop and tell me what's different.
At the end, give me a table: step, expected, actual, result, screenshot.
```

### 3. Write up what failed

```text
For each failed or blocked step, write a bug report using the skill's template: title, steps to reproduce, expected, actual, severity (Blocker, Major, Minor, Cosmetic) with a one-line reason, environment, and the screenshot.
Check every screenshot and the text for personal data; there should be only test data. Flag anything that looks real.
Then group the reports so I can paste them into [Jira / GitHub issues].
```

### 4. Make the recording

```text
Use the record-demo skill from navapbc/common-delivery-skills, Mode B, to record the passing Must pass steps on the same test site.
Ask me before installing anything. Let me sign in with the skill's login helper; never type the password. Delete the saved login file when you're done.
Use a speed of 1 or 1.5 so the client can follow each step.
Then use ffmpeg to also make a GIF under 10 MB, 10 frames a second, about 960 pixels wide, for previews in a pull request.
Keep the MP4 under 10 MB too. Tell me each file's size and length. If a file is over 10 MB, shorten it or split it by scenario.
If you can't use the skill, write a Playwright script that records video of the same steps instead.
```

### 5. Write the message to share it

```text
Write three short versions of the result, in plain language:
1. A pull request comment: what was tested, pass or fail per scenario, the bug links, and the GIF embedded with alt text that describes what it shows.
2. An email to the client's product owner: a two-sentence summary, the result table, the MP4 attached, and a list of the steps the video shows, so it's useful to someone who can't watch it.
3. A Teams message: three lines and the MP4.
Say that the recording shows a test site with made-up data. Don't send anything: I'll send it.
```

### 6. Draft the sign-off

```text
Draft the UAT sign-off using the skill's template: Ready, Ready with known issues, or Not ready, with the open bugs and their severity.
Leave the decision blank. The PM decides.
```

### Sending the recording

| Where | Send | Size | Tip |
| --- | --- | --- | --- |
| Pull request or issue | GIF inline, or MP4 | Under 10 MB: [GitHub's limit](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/attaching-files) for GIFs, and for videos on a free plan | Drag it into the comment box and give the GIF alt text |
| Email | MP4 attached | Keep it under 10 MB | Write the steps in the email too, for anyone who can't watch |
| Teams | MP4 | Follows the client's Teams setup | Use the client's channel and their rules for files |

A GIF has no sound or captions. Always send the written steps and the result table with it.
