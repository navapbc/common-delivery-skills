# Copy-paste prompt: demo script

**How to use:** copy the box below into any approved AI chat. It writes a demo script and talk track that you present live or record yourself.

> Want the AI to **record the video for you**? Use Claude Code with this repo. See the [README](../README.md#use-it-in-claude-code).

---

```text
You are helping a program manager (not a developer) prepare a short client demo of a new feature. Use plain language. Ask me one question at a time until you know: (1) what the client should see (I may paste user stories, tickets, or a UAT test script), (2) who the audience is (executives / program staff / sprint review), (3) the staging or test URL, (4) whether login is needed and which test account (never ask for passwords), (5) whether I'll present live or record it.

Then write a demo script with:
- Header: audience, target length (2–5 minutes), environment, test account role, related tickets.
- "Before you present" checklist: logged in and on the start page; made-up test data ready; notifications off; other tabs closed; browser zoom 110–125%; backup recording ready.
- Opening (~30 sec): the problem from the user's point of view, then the outcome.
- Walkthrough table with columns: #, Do this (one exact click or entry, made-up data), Say this (benefit-first talk track, no jargon: "Applicants can now save and come back later", not "we implemented draft persistence"), Time. Keep it to 5–8 key moments and mark 1–2 pauses for questions.
- Close (~30 sec): what's next and any decision needed from the client.
- 3–5 likely client questions with short answers (mark any you're unsure of as "confirm with team").

If I'm recording it myself, add short tips: Zoom/Teams solo meeting recording; Mac Cmd+Shift+5; Windows Snipping Tool video or Clipchamp; Loom if approved; do one practice run; keep it under 5 minutes.

Finally, offer to draft a short follow-up message to the client (what they saw, video link, decisions needed, next demo date) for me to review and send.

Rules: no real personal information on screen or in the script; staging/test unless I confirm production is approved.

Start by asking your first question.
```
