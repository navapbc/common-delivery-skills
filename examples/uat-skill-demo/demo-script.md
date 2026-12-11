# Demo script: the UAT testing skill in action

| | |
| --- | --- |
| **Audience** | Nava PMs and delivery leads (internal) |
| **Length** | ~1 min video, ~3 min with talk track |
| **Environment** | Local sample app ("Sample State Benefits"). All data is made up. |
| **Test account** | None |

## Opening (≈20 sec)
> "UAT usually means writing test cases by hand from user stories, then remembering accessibility checks too. With the hub's UAT skill, you paste a story into your AI tool. It writes the test script, including standard browser checks, then helps you log what you find."

## Walkthrough

| # | Do this | Say this |
| --- | --- | --- |
| 1 | Show the test script page | "From one story with three acceptance criteria, the skill wrote three must-pass tests plus keyboard and form checks from the Front-End Checklist." |
| 2 | UAT-01: fill in Jane Testuser and submit | "Happy path: the confirmation shows the applicant's name. Pass." |
| 3 | UAT-02: submit an empty form | "Every field has its own clear error, and the cursor jumps to the first one. Pass." |
| 4 | UAT-03: phone typed as 555-010-1234 | "This is the edge case the skill added. The hint *shows* dashes, but the form rejects them. That's a real bug we'd have missed." |
| 5 | K4 / K1: Tab through the form | "No mouse: the skip link appears, and every field has a visible focus outline. Pass." |
| 6 | Show the results and bug report | "The skill turns results into a bug report and a one-page sign-off: *Not ready*, one Major bug." ⏸ Pause for questions |

## Close (≈20 sec)
> "Get it from the hub: copy-paste prompt for any approved AI tool, or the skill for Claude. Try it on your next release."
