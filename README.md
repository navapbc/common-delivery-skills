# Nava Common Delivery Skills

**AI helpers and standards for program managers and delivery teams. You don't need to know how to code.**

Use this hub to:

- 🧪 **Run UAT**: turn user stories into test scripts, check pages with a standard browser checklist, log bugs and write the sign-off.
- 🎬 **Demo new features to clients**: get a click-by-click demo script and talk track, or have the AI record the video for you.
- 💳 **Pay research participants**: follow Nava's research incentives process (Tremendous, Eden, W-9s, receipts) without missing a step.

Everything here works with **Claude**, **GitHub Copilot**, **ChatGPT**, **Microsoft 365 Copilot** or whichever AI tool your client approves.

> ⚠️ **Before you start:** only put client information into AI tools your client has approved. Read the one-page [AI use guardrails](resources/ai-use-guardrails.md).

---

## Pick how you want to use it

| I use… | Do this | Time |
| --- | --- | --- |
| **Any chat AI** (M365 Copilot, ChatGPT, Gemini, Claude chat) | Open a prompt in [`prompts/`](prompts/), copy it and paste it into your chat. | 1 min |
| **The Claude desktop app or claude.ai** | Upload the skill once. Claude then uses it whenever you ask. [Steps below](#use-it-in-the-claude-app). | 5 min |
| **Claude Code** | Open this folder in Claude Code. The skills are already set up. [Steps below](#use-it-in-claude-code). | 5 min |
| **GitHub Copilot in VS Code** | Open this folder in VS Code. Copilot reads `AGENTS.md` automatically. | 5 min |

### Copy-paste prompts (works anywhere)

| I want to… | Open this prompt |
| --- | --- |
| Plan UAT, write test cases, check a page or log a bug | [prompts/uat-testing.md](prompts/uat-testing.md) |
| Try UAT or accessibility with AI before a plan is agreed | [prompts/uat-testing.md](prompts/uat-testing.md#starting-points-for-a-team) |
| Run UAT in Chrome with the GitHub Copilot app, and record it | [prompts/uat-testing.md](prompts/uat-testing.md#run-uat-in-chrome-with-the-github-copilot-app) |
| Check a page's accessibility in Chrome with the GitHub Copilot app, and record it | [prompts/uat-testing.md](prompts/uat-testing.md#check-accessibility-with-the-github-copilot-app) |
| Write a demo script and talk track for a client demo | [prompts/record-demo.md](prompts/record-demo.md) |
| Work through research incentives step by step | [prompts/research-incentives.md](prompts/research-incentives.md) |

### Use it in the Claude app

1. Go to the [**latest release**](https://github.com/navapbc/common-delivery-skills/releases/tag/latest) and download the `.zip` for the skill you want, such as `uat-testing.zip`.
   *No release yet?* Click the green **Code** button → **Download ZIP** and unzip it. Open the `skills` folder, right-click a skill folder and choose **Compress** on a Mac or **Send to → Compressed (zipped) folder** on Windows.
2. Don't unzip the skill file. Claude needs the `.zip`.
3. In Claude, go to **Settings → Capabilities → Skills**, click **Upload skill** and choose the `.zip` file.
4. Start a new chat and ask, for example: *"Help me plan UAT for the new appeals form."*

> Skills that run tools on your computer, like automatic demo recording, only work in Claude Code. In the Claude app, the demo skill writes the script and you record the video yourself.

### Use it in Claude Code

1. Install [Claude Code](https://claude.com/claude-code) if you don't have it. In the Claude desktop app, open the **Code** tab.
2. Download this repo (green **Code** button → **Download ZIP**) or clone it.
3. Open the folder in Claude Code and ask what you need: *"Record a demo of the search page on staging."*
4. *(Optional)* To use the skills in **all** your projects, ask Claude: *"Install these skills globally."* It runs `scripts/install-claude-skills.sh` for you.

---

## What's inside

| Skill | What it does for you | Built from |
| --- | --- | --- |
| [**UAT testing**](skills/uat-testing/SKILL.md) | Turns user stories into step-by-step test scripts. Adds no-code browser checks for accessibility, mobile and errors. Writes bug reports and a UAT sign-off summary. | [Front-End Checklist](https://frontendchecklist.io/) (MIT) plus Nava UAT practice |
| [**Record demo**](skills/record-demo/SKILL.md) | Turns "show the client the new form" into a demo script with timing and talk track. In Claude Code it can also record a polished video of the browser for you. | [renuo/record-demo-agent-skill](https://github.com/renuo/record-demo-agent-skill) (MIT) |
| [**Research incentives**](skills/research-incentives/SKILL.md) | Walks you through approvals, the Eden request, W-9 checks, sending gift cards in Tremendous and tracking receipts. Drafts every message for you. | [Research Incentives SOP (Grants.gov)](https://navasage.atlassian.net/wiki/spaces/Grantsgov/pages/2956067182/Research+Incentives+SOP) |

🎬 **See it in action:**
- [UAT skill demo](examples/uat-skill-demo/) is a 40-second video of the UAT skill writing a test script and catching a bug on a sample form. It also includes the sample form, so you can practice on it yourself.
- [Record demo skill demo](examples/record-demo-skill-demo/) is a 58-second video, made with the skill itself, that goes from "record a demo of the apply form" to a demo script, a steps file, a local recording and the finished clip.
- [Research incentives demo](examples/research-incentives-demo/) is a 57-second video of the incentives skill planning a made-up study. It builds the timeline and the Eden draft, holds a payment that would go past the W-9 cut-off, plans receipt dates and drafts participant emails.
- [Copilot UAT practice run](examples/copilot-uat-practice/) is a 14-second video and GIF from the GitHub Copilot app's practice UAT run on a public GitHub repo, from the prompts in `prompts/uat-testing.md`.
- [Copilot accessibility practice run](examples/copilot-a11y-practice/) is a 32-second video and GIF of the GitHub Copilot app tabbing through W3C's inaccessible demo page, with a caption naming each focus stop, from the accessibility prompts in `prompts/uat-testing.md`.

There's more in [`resources/`](resources/):

- [Resource catalog](resources/catalog.md): the standards and tools behind each skill, plus other useful links
- [AI use guardrails](resources/ai-use-guardrails.md): what you can and can't put into AI tools on client work

## Folder map

```
README.md          ← you are here
AGENTS.md          ← instructions any AI tool reads automatically
CLAUDE.md          ← extra notes for Claude
prompts/           ← copy-paste versions for any chat AI
skills/            ← the skills (one folder each)
resources/         ← catalog of standards, guardrails
examples/          ← worked examples and demo videos
scripts/           ← helper scripts (Claude can run these for you)
```

## Add a skill or suggest one

Do you have a checklist, SOP or prompt your team keeps reusing? It probably belongs here. See [CONTRIBUTING.md](CONTRIBUTING.md). You don't need to code. A clear Google Doc is enough to start.
