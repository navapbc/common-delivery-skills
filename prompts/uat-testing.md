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

## Starting points for a team

If a team's AI plan isn't agreed yet, start with these two practice runs. Each works on its own, uses a public demo site and needs no client data.

| Starting point | What you get |
| --- | --- |
| [UAT practice run on GitHub](#try-it-first-a-practice-run-on-github) | A four-step test of a public repo, a results table, and a video and GIF ([example](../examples/copilot-uat-practice/)) |
| [Accessibility practice run on a W3C demo](#try-it-first-a-practice-run-on-a-w3c-demo) | A keyboard pass of a page with problems on purpose, a results table, and a captioned video and GIF ([example](../examples/copilot-a11y-practice/)) |

Share them as starting points while the plan is still a draft, and say plainly which parts are agreed and which aren't. A shared Copilot Space with the project's standards and documents makes a good third starting point; it isn't covered here.

---

## Run UAT in Chrome with the GitHub Copilot app

The GitHub Copilot app can drive Chrome through the [GitHub Copilot extension](https://chromewebstore.google.com/detail/github-copilot/hblomdgalaelcilcdepgohfcogjiijhe). It opens the test site, fills in forms, walks through a story and takes screenshots. These six prompts take one story from test script to a recording the client can watch. Run them in one Copilot app session, in order, and replace the parts in square brackets.

> **Check before you use it on a project.** Browser use is a public preview GitHub added in November 2026. Nava's [AI Tool Use Policy](https://navasage.atlassian.net/wiki/spaces/NH/pages/763494410/AI+Tool+Use+Policy) treats AI features a vendor adds, and browser extensions, as Tier D until Nava IT reviews them, so file an Eden ticket first. Get the client's and the PM's OK for an agent to drive their test site. Until then, practise on a public demo site with made-up data.

### Set it up once

1. **Install the basics.** Browser use needs three things on your computer: the Copilot app, Chrome and Node.js. Recordings (prompt 4) need two more: Homebrew and ffmpeg. Check each one first; you may already have it. These steps are for a Mac, and you don't need to be a developer to follow them.

<details>
<summary>How to check for and download each one</summary>

**First: how to use Terminal**

- **Open it:** press Cmd+Space, type *Terminal* and press Return. A window with a blinking cursor opens.
- **Run a command:** type it, or copy it from this page and paste with Cmd+V. Then press Return.
- **Passwords:** if it asks for a password, type your Mac login password and press Return. Nothing shows on screen while you type. That's normal.
- **When it's done** you'll see the blinking cursor again. You can close the window.

| What | Why | Check if you have it | How to get it |
| --- | --- | --- | --- |
| GitHub Copilot app | Runs the prompts and drives the browser | Look in your Applications folder for *GitHub Copilot*. If it offers an update, take it | Download the Mac installer from the app's [latest release on GitHub](https://github.com/github/app/releases/latest): `GitHub-Copilot-darwin-arm64.dmg` for Apple Silicon Macs, `GitHub-Copilot-darwin-x64.dmg` for Intel ones. Apple menu › About This Mac tells you which: "Chip: Apple M…" means Apple Silicon. Open the file, drag the app into Applications, open it and sign in with your Nava GitHub account. Copilot seats come automatically with Nava's engineering group; anyone else asks their lead |
| Google Chrome 127 or later | The browser Copilot drives | In Chrome, open the Chrome menu (three dots, top right) › Help › About Google Chrome. It shows the version and updates itself | Download from [google.com/chrome](https://www.google.com/chrome/), open the file and drag Chrome into Applications |
| Node.js 22 or later | Copilot uses it to run the browser plugin | In Terminal, run `node -v`. You need v22 or higher. "command not found" means it isn't installed | Go to [nodejs.org/en/download](https://nodejs.org/en/download), choose the LTS version and the macOS Installer (.pkg). Open the downloaded file and click Continue until it finishes. Then close Terminal, open it again and check |
| Homebrew | A free installer for tools like ffmpeg. Only needed for recordings | In Terminal, run `brew --version`. "command not found" means it isn't installed | Follow "Install Homebrew" below. About 10 to 15 minutes, most of it waiting |
| ffmpeg | Turns the recording into an MP4 and a GIF. Only needed for recordings | In Terminal, run `ffmpeg -version` | Once Homebrew is installed, follow "Install ffmpeg" below |

**Install Homebrew**

1. Open Terminal. Copy this command (it's the one on [brew.sh](https://brew.sh)), paste it and press Return.

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. When it asks for a password, type your Mac login password (nothing shows) and press Return.
3. When it says "Press RETURN to continue", press Return.
4. If a box pops up asking to install the command line developer tools, choose Install and agree. This part can take several minutes.
5. When it finishes, look for **Next steps** near the end. On newer Macs it lists two or three lines to run, starting with `echo` and `eval`. Copy those lines exactly as Terminal shows them, paste them and press Return. Skip this if there are no next steps.
6. Close Terminal, open it again and run `brew --version`. A version number means it worked.

Homebrew needs an administrator account on your Mac. If it says you aren't an administrator, or your Nava laptop blocks the install, ask Nava IT through Eden. Don't work around it.

**Install ffmpeg**

1. In Terminal, copy this, paste it and press Return. It downloads for a few minutes.

   ```bash
   brew install ffmpeg
   ```

2. Run `ffmpeg -version`. Text starting "ffmpeg version" means it worked.

Playwright, the tool that records the browser, needs no download of its own: the record-demo skill installs it the first time, about 100 MB, after asking you. You can also ask Copilot to install any of these; it asks before installing anything, and you type any password yourself. On Windows, use the Windows installers on the Chrome and Node.js pages, and ask Nava IT about ffmpeg.

</details>

2. **Add the extension.** In Chrome, open the [GitHub Copilot extension](https://chromewebstore.google.com/detail/github-copilot/hblomdgalaelcilcdepgohfcogjiijhe) in the Chrome Web Store (it's published by GitHub) and choose Add to Chrome, then Add extension. To find it again, click the puzzle-piece icon at the top right of Chrome and pin it.
3. In the Copilot app, open Settings › Computer Use. Turn on **Enable Computer Use**, then **Enable Browser Use**. Both are off by default.
4. In the extension's site permissions, allow the test site and block everything else. Use a Chrome profile that is signed in to the test site only: Copilot can act on any site where you're signed in.

Browser use can't sign in for you and doesn't record video. A person still does the keyboard-only and screen reader checks.

### Try it first: a practice run on GitHub

Before you use the prompts on a real story, try the tool on [octocat/Hello-World](https://github.com/octocat/Hello-World), GitHub's public test repo. It only reads pages, so it needs no sign-in and no real data.

- **Get ready.** Open a Copilot app session in a new, empty folder, for example `uat-practice` on your Desktop. Allow `github.com` in the extension's site permissions.
- **Stay signed out.** Use a Chrome profile that isn't signed in to GitHub. Copilot can act on any site where you're signed in.
- **Find the files.** If you start a chat without picking a folder, Copilot saves everything in a hidden folder. Ask it to move them, for example: "Move the MP4, GIF and screenshots to ~/Documents/Copilot." See [Saving files where you want them](#saving-files-where-you-want-them).

**Practice 1: run the test and take screenshots**

```text
Run a quick practice UAT test in Chrome. Don't sign in to anything, and don't click any button that creates, edits, stars, forks or follows.

User story: As a visitor, I can find a project's README and its open issues.
Site: https://github.com/octocat/Hello-World

Steps:
1. Open the site. Expected: the repo page loads and shows the file list.
2. Scroll to the README. Expected: README text is visible.
3. Click the "Issues" tab. Expected: a list of issues loads.
4. Type "test" in the issues search box and press Enter. Expected: the list filters.

Take a screenshot after each step and save it in this folder as step-1.png, step-2.png and so on.
Then give me a table: step, expected, what happened, Pass or Fail.
```

**Practice 2: make the video and GIF**

```text
Now record the same four steps as a video. Browser use can't record, so use Playwright instead.
Ask me before you install anything.
Playwright starts recording before the first page loads, so cut any blank frames from the start. Check that the first frame of each file shows the page, not a white screen.
Run it in a visible browser with slow motion so a viewer can follow, and pause about 1 second after each step.
Save the video as uat-practice.mp4 (H.264, under 10 MB).
Also make uat-practice.gif with ffmpeg (about 800px wide, under 10 MB).
Tell me where both files are when you're done.
```

What to expect: Chrome opens and walks through the steps, and you get a pass/fail table and four screenshots in the folder. For the video, Copilot asks before installing Playwright (about 100 MB), and you need ffmpeg from the setup above. You end up with an MP4 and a GIF small enough to drag into a PR comment, an email or a Teams chat. This is only a trial run: don't point browser use at a client's test site until Nava IT has reviewed it and the client has agreed.

**What you get.** A real run of practice 2, with the blank start cut, from [the example folder](../examples/copilot-uat-practice/):

![GitHub's octocat/Hello-World repo: the page loads, scrolls to the README, opens the Issues tab and filters the list by searching for test.](../examples/copilot-uat-practice/uat-practice.gif)

### Saving files where you want them

A chat that isn't in a folder works in a hidden folder, `~/.copilot/chats/<date>/<random name>`, for example `2026-12-22/scaling-fishstick-d0948415`. The dot at the start hides it in Finder. Screenshots, scripts, videos and GIFs all land there.

| Way | How | When |
|---|---|---|
| Start the chat in your own folder | Make a folder such as `Documents/Copilot/UAT`, add it in the Copilot app as a folder project, and start UAT chats from it. Copilot then works and saves in that folder | Best for regular use |
| Say where in the prompt | Add a line: "Save every file in ~/Documents/Copilot/[story or page name]." | A one-off chat |
| Move them afterwards | Ask Copilot: "Move the MP4, GIF and screenshots to ~/Documents/Copilot." | You forgot, or the chat is done |
| Find the hidden folder | In Finder, press Cmd+Shift+G, type `~/.copilot/chats` and press Return. Cmd+Shift+. shows hidden files | Looking for an old file |

There's no setting to change that hidden folder. We checked the app's settings file, GitHub's docs and the app's issues for version 1.8.0 on December 22, 2026. GitHub has open requests about these folders: [#5100](https://github.com/github/app/issues/5100) (meaningful folder names) and [#6638](https://github.com/github/app/issues/6638) (move chats into a folder project).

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
Playwright starts recording before the first page loads, so cut any blank frames from the start. Check that the first frame of each file shows the page, not a white screen.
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

## Check accessibility with the GitHub Copilot app

The UAT prompts add a few accessibility checks to each test script. These go further: six prompts that check one page with the keyboard, at high zoom and on a narrow screen, read its structure, record what happens as a video and a GIF, and write up the issues. They use Nava's [Accessibility at Nava](https://navasage.atlassian.net/wiki/spaces/AAN/overview) guide and the [no-code browser checks](../skills/uat-testing/references/browser-checks.md) in the UAT skill. Copilot finds and shows the problems. A person still tests with a screen reader and signs off.

> **Check before you use it on a project.** The same rules as the UAT prompts above apply: browser use is Tier D until Nava IT reviews it, and you need the client's and the PM's OK before it touches their test site. Manual accessibility testing is still required; these prompts help with it and never replace it. Nava's [accessibility guide](https://navasage.atlassian.net/wiki/spaces/AAN/overview) recommends Axe for automated scans, but the [AI Tool Use Policy](https://navasage.atlassian.net/wiki/spaces/NH/pages/763494410/AI+Tool+Use+Policy) lists Axe as Tier C, and it isn't clear whether that means the open-source library. Ask in #ai or #accessibility before using it.

### Set it up once

It's the same setup as UAT: the Copilot app, Chrome, Node.js, the extension with browser use turned on, and Homebrew and ffmpeg for the videos. Follow [Set it up once](#set-it-up-once) above. For the screen reader recording you also need VoiceOver, which comes with every Mac.

### What Copilot can and can't check

| Check | Copilot | A person |
| --- | --- | --- |
| Keyboard only and visible focus | Tabs through the page, notes focus order, traps and hidden focus, and records it | Watches the video and confirms |
| Zoom, reflow and text spacing | Checks 200% and 400% zoom, 320 pixels wide and wider text spacing; screenshots and records | Confirms anything borderline |
| Forms and errors | Submits with empty and wrong made-up data and checks the messages | Judges whether the messages are clear |
| Headings, labels, link names, alt text | Reads the accessibility tree and lists what's missing | Judges whether names and alt text make sense |
| Screen reader | Can't listen like a user. Turns a person's recording into an MP4 and a GIF | Tests with VoiceOver or NVDA and records it |
| Phones | Can make the page phone-sized, but that isn't a real phone | Tests on a real phone. Phone simulators haven't been tried yet |
| Sign-off | Never | Always |

### Try it first: a practice run on a W3C demo

Before you check a real page, try this on W3C's [Before and After Demonstration](https://www.w3.org/WAI/demos/bad/), a public site built with accessibility problems on purpose, so you know Copilot should find some. It only reads pages, so it needs no sign-in and no real data.

- **Get ready.** Open a Copilot app session in a new, empty folder, for example `a11y-practice` on your Desktop. Allow `w3.org` in the extension's site permissions.
- **Stay signed out.** Use a Chrome profile that's signed in to nothing.
- **Find the files.** If you start a chat without picking a folder, Copilot saves everything in a hidden folder. Ask it to move them, for example: "Move the MP4, GIF and screenshots to ~/Documents/Copilot." See [Saving files where you want them](#saving-files-where-you-want-them).

**Practice 1: keyboard check with screenshots**

```text
Run a quick practice accessibility check in Chrome. Don't sign in to anything or submit any form.

Page: https://www.w3.org/WAI/demos/bad/before/home.html
This is a W3C demo page with accessibility problems on purpose.

Using the keyboard only (no clicks):
1. Press Tab from the top of the page, up to 20 times. At each stop, note what has focus and whether you can see the focus outline.
2. Check whether a "skip to main content" link appears on the first Tab.
3. Zoom the page to 200%. Is anything cut off or overlapping?
4. List the page's headings in order, and any images with no alt text.

Take a screenshot of each problem and save it in this folder as issue-1.png, issue-2.png and so on.
Then give me a table: check, what happened, Pass or Fail, and the WCAG success criterion it relates to.
```

**Practice 2: make the video and GIF**

```text
Now record the keyboard check as a video. Browser use can't record, so use Playwright instead.
Ask me before you install anything.
Playwright starts recording before the first page loads, so cut any blank frames from the start. Check that the first frame of each file shows the page, not a white screen.
Run it in a visible browser at 1280x720. Press Tab about once a second, up to 20 times.
Show a caption bar at the bottom with the Tab number and what has focus, for example "Tab 4 · link · Home".
When focus can't be seen, pause 2 seconds and show "Issue: focus not visible" in the caption.
Save the video as a11y-practice.mp4 (H.264, under 10 MB).
Also make a11y-practice.gif with ffmpeg (about 800px wide, under 10 MB).
Tell me where both files are when you're done.
```

What to expect: a table with several fails, such as no skip link, images without alt text or weak focus, and screenshots in the folder. The video and GIF show focus moving and where it disappears. To compare, run both again with `before` changed to `after` in the URL; most fails should turn into passes. If the demo page has moved, start from the demo's home page and pick the Before version. This is only a trial run: a person still does the screen reader test.

**What you get.** A real run of Practice 2, 32 seconds. The caption bar names each Tab stop, and turns red when focus leaves the page content.

![W3C's inaccessible demo page. A caption bar names each Tab stop, from Tab 1, a link to skip to the demo page, to Tab 14, the quick menu. From Tab 15 the bar turns red and reads: focus left the page content.](../examples/copilot-a11y-practice/a11y-practice.gif)

### The six prompts

Run them in one Copilot app session, in a folder for this page, in order. Replace the parts in square brackets. If browser use won't press keys on your setup, prompt 5's Playwright script does the same keyboard pass.

#### 1. Plan the checks for a page

```text
Use Nava's Accessibility at Nava guide (WCAG 2.1 AA and Section 508 are the minimum) and the no-code browser checks in the UAT testing skill from navapbc/common-delivery-skills.
Page or story to check: [test site URL, or the story and its acceptance criteria].
The client's accessibility target, if they've set one: [paste, or say WCAG 2.1 AA].
Write an accessibility test plan for this page. Split it into checks you can run in the browser (keyboard and focus, zoom and reflow, forms and errors, page structure) and checks a person must do (screen reader, a real phone, judgment calls such as whether alt text makes sense).
Give each check its WCAG success criterion and its browser-check ID (K1, Z1 and so on).
Use made-up test data only.
```

#### 2. Keyboard pass in Chrome

```text
In Chrome, on [test site URL] only, check the page with the keyboard alone. Don't click.
Press Tab from the top of the page to the end, then Shift+Tab back. Open each menu, dialog and form control with Enter or Space, and close dialogs with Esc.
At each stop, note what has focus, whether you can see the focus outline, and whether the order follows the reading order.
Flag anything you can't reach or use, focus you can't see, focus that gets stuck, focus hidden behind a sticky header, and dialogs that don't send focus back when they close.
Take a screenshot of every problem. Then give me a table: check, WCAG criterion, what happened, Pass or Fail.
```

#### 3. Zoom, reflow and form errors

```text
On the same page, check these and add the rows to the table. Use Playwright for anything you can't do in the browser directly, and ask me before installing it.
- Zoom to 200% and 400%. Is everything still there and usable, scrolling up and down only?
- Make the page 320 pixels wide. Does content reflow with no sideways scrolling?
- Increase text spacing: line height 1.5, letter spacing 0.12em, word spacing 0.16em, paragraph spacing 2em. Is any text cut off or overlapping?
- Submit each form empty, then with wrong formats, using made-up data. Does each error say what's wrong and how to fix it, sit next to its field, and use more than color?
Screenshot each failure.
```

#### 4. Check the page structure

```text
Use Playwright to read the page's accessibility tree (its aria snapshot) and list:
- the heading outline: one h1, no skipped levels
- the landmarks: header, navigation, main, footer
- every form field and its label
- every button and link and its name
- every image and its alt text
Flag missing labels, empty or vague names such as "click here" or "learn more", images with no alt text, and anything you can't name.
This shows roughly what a screen reader gets, not what it says. Don't run axe or any other scanner until the team confirms it's allowed.
```

#### 5. Record the video and GIF

```text
Write a Playwright script I can rerun that records the keyboard pass on [test site URL] as a video. Ask me before installing anything.
- Viewport 1280×720. About 1 second per key press so a viewer can follow.
- Show a caption bar at the bottom with the step number, the key pressed, and the focused element's role and name, for example "Tab 4 · button · Continue".
- At each failure from the table, pause 2 seconds and show "Issue: [short description]" in the caption.
- Record it twice: once as the page really looks, so its own focus style (or the lack of one) shows, and once with a thick, high-contrast outline added around whatever has focus.
- Then record a short clip at 400% zoom and one at 320 pixels wide.
- Put "Test site, made-up data" on the first frame of each.
Playwright starts recording before the first page loads, so cut any blank frames from the start. Check that the first frame of each file shows the page, not a white screen.
Save keyboard-pass.mp4 and reflow.mp4 (H.264, under 10 MB each). Make keyboard-pass.gif with ffmpeg (about 800 pixels wide, under 10 MB).
Tell me where the files are.
```

#### 6. Write up the issues

```text
For each failure, write a bug report: title, page, WCAG success criterion and level, who it affects (keyboard, screen reader, low vision, cognitive), steps to reproduce, expected and actual result, and severity. Point to the GIF or the time in the video where it shows.
Then list what a person still has to check before this page can pass: a screen reader (VoiceOver or NVDA), a real phone, and anything you weren't sure of.
Don't mark the page as passing. A person signs it off.
```

### Record a screen reader test

Copilot can't do this part, but it can turn your recording into a video and a GIF to share.

1. **Turn on VoiceOver.** Press Cmd+F5. To see what it says on screen, open VoiceOver Utility › Visuals and turn on the caption panel. Then the video makes sense without sound.
2. **Start recording.** Press Cmd+Shift+5, choose Record Selected Portion, drag a box around the browser and click Record.
3. **Test the page.** Use the screen reader steps in Nava's [screen reader testing](https://navasage.atlassian.net/wiki/spaces/AAN/pages/1182466056/Screen+reader+testing) page. Say out loud, or note down, anything that's confusing.
4. **Stop.** Click the stop button in the menu bar. The recording is saved to your Desktop as a .mov file. Move it into the Copilot session's folder.
5. **Turn it into an MP4 and a GIF** with this prompt:

```text
Here is a screen recording of a VoiceOver test: [file name].mov in this folder.
Trim it to [start time] to [end time].
Make an MP4 (H.264, under 10 MB) and a GIF (about 800 pixels wide, under 10 MB) with ffmpeg. Ask me before installing anything.
Add a 2-second title card: "[page name] · VoiceOver · test site, made-up data".
Tell me where the files are.
```

### Sending the videos

The same as UAT recordings: a GIF in the pull request, an MP4 by email with the steps written out, and the client's own rules for Teams. See [Sending the recording](#sending-the-recording) above. Give every GIF alt text that says what it shows and which issue.
