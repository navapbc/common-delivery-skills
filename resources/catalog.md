# Resource catalog

The standards, SOPs and tools behind this hub. Each entry says who it's for, how to use it and which skill uses it.

## Quality and UAT

### Front-End Checklist
- **Link:** https://frontendchecklist.io/ ([all rules](https://frontendchecklist.io/rules), [curated checklists](https://frontendchecklist.io/checklists))
- **What it is:** a free, open-source (MIT) list of 380+ web quality rules covering accessibility, performance, SEO, security and more. Each rule has a priority: Critical, High, Medium or Low.
- **Who it's for:** developers and reviewers. Many accessibility and usability items can also be checked by anyone with a browser.
- **How we use it:** the [UAT testing skill](../skills/uat-testing/SKILL.md) uses the **no-code** subset. These are checks a PM can do by clicking, zooming, tabbing and resizing. See [browser-checks.md](../skills/uat-testing/references/browser-checks.md).
- **See it in action:** [UAT skill demo](../examples/uat-skill-demo/), a video plus a sample form to practice on.
- **Hand to your dev team:** the full [Launch Checklist](https://frontendchecklist.io/checklists/launch-checklist) and [Accessibility Essentials](https://frontendchecklist.io/checklists/accessibility-essentials) for items that need code or developer tools.

## Demos

### Record Demo agent skill (Renuo)
- **Link:** https://github.com/renuo/record-demo-agent-skill
- **What it is:** an open-source (MIT) tool that lets an AI agent drive a web app in a real browser and save a sped-up MP4 video. Everything runs on your own computer, with no cloud recording service.
- **Who it's for:** anyone using Claude Code or another agent that can run commands.
- **How we use it:** the [record demo skill](../skills/record-demo/SKILL.md) includes a copy of the recorder and wraps it in plain-language steps. It also adds a "write me a script, I'll record it myself" mode for chat-only tools.
- **See it in action:** [Record demo skill demo](../examples/record-demo-skill-demo/), a video of the skill going from request to finished clip.

## Research operations

### Research Incentives SOP (Grants.gov)
- **Link:** https://navasage.atlassian.net/wiki/spaces/Grantsgov/pages/2956067182/Research+Incentives+SOP
- **Parent process:** [Distribution of Research Incentives at Nava (Sage)](https://navasage.atlassian.net/wiki/spaces/NH/pages/1353089058/Distribution+of+Research+Incentives+at+Nava)
- **What it is:** Nava's step-by-step process for paying research participants with Tremendous. It covers approvals, Eden tickets, W-9s, sending rewards, tracking receipts and returning unused funds.
- **Who it's for:** researchers, designers and PMs who run compensated research.
- **How we use it:** the [research incentives skill](../skills/research-incentives/SKILL.md) generalizes the Grants.gov SOP so any project can use it with its own settings.
- **See it in action:** [Research incentives demo](../examples/research-incentives-demo/), a video of the skill planning a made-up study.

---

## Add a resource

Open a pull request or ask a hub maintainer. Include the link, a one-line description, who it's for and whether it's internal-only or OK to share with clients.
