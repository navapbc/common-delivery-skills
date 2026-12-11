# Contributing to the hub

Most good skills start as something you already do over and over: a checklist, an SOP, a prompt you keep re-pasting or a template.

## You don't code? Start here

Send a hub maintainer (or open a GitHub issue with):
1. **What it helps with**, in one sentence
2. **Who uses it**: PMs, researchers, designers or client staff
3. **The source**: your doc, checklist or Confluence page, or a link to the outside resource
4. **Internal only, or OK to share with clients?**

A maintainer (or Claude) can turn it into a skill.

## Adding a skill yourself

1. Copy `skills/_skill-template/` to `skills/<your-skill-name>/`. Use lowercase with hyphens.
2. Fill in `SKILL.md`:
   - The `description` says **what it does and when to use it**. The AI uses it to decide when to load the skill.
   - Write for a non-developer: plain language, one question at a time, numbered steps.
   - Put long checklists and templates in `references/` and `templates/` inside the skill folder.
   - Link the source of truth, with a version or date.
3. Write a **copy-paste version** at `prompts/<your-skill-name>.md` that doesn't depend on any files, so it works in M365 Copilot or ChatGPT.
4. Link it for Claude Code: `ln -s ../../skills/<your-skill-name> .claude/skills/<your-skill-name>`
5. Add it to the tables in `README.md` and `AGENTS.md`, and to `resources/catalog.md`.
6. Test it: open a new chat, upload or paste the skill and try three real requests.

## Rules for every skill
- Never have the AI enter passwords, send money or send messages for the user. It drafts, and the user acts.
- Default to test environments and made-up data.
- Keep outside licenses and attribution, as in `skills/record-demo/recorder/NOTICE.md`.
- Follow [AI use guardrails](resources/ai-use-guardrails.md).
