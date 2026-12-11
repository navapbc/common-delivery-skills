# CLAUDE.md

@AGENTS.md

## Claude-specific notes

- **Skills load automatically** in Claude Code when you open this folder, because `.claude/skills/` links to every folder in `skills/`. If a skill doesn't show up, read `skills/<name>/SKILL.md` directly and follow it.
- **To use these skills in every project**, the user can run `bash scripts/install-claude-skills.sh`. It copies the skills to `~/.claude/skills/`. Ask before you run it.
- **Claude desktop app or claude.ai (no terminal):** the user uploads each skill as a `.zip` under **Settings → Capabilities → Skills**. Point them to the "Use it in the Claude app" steps in `README.md`.
- **Browser tools:** if you have a browser tool, such as Claude in Chrome or the app's built-in browser, you can walk through a UAT script or a demo path with the user watching. Stay on the test site they gave you. Stop at any login screen and let the user sign in.
- **Speak plainly.** The person you are helping is probably not a developer. Summarize command output. Don't paste it.
