# UAT test script: [Feature name]

| | |
| --- | --- |
| **Release / sprint** | |
| **Test environment URL** | (staging or test only) |
| **Tester(s)** | |
| **Test window** | [start date] – [end date] |
| **Test accounts** | [role] – [username, no passwords in this doc] |
| **Stories covered** | [ticket links] |

> Use made-up test data only. Don't enter or capture real personal information.

## How to use this script
1. Do each test in order, following the steps exactly.
2. Mark **Result** as Pass, Fail or Blocked. Blocked means you couldn't run the test.
3. For any Fail, write a bug report and put its link in **Notes**.

## Functional tests

| ID | Story | Priority | Steps | Expected result | Result | Notes / bug link |
| --- | --- | --- | --- | --- | --- | --- |
| UAT-01 | [ABC-123] | Must pass | 1. Go to …<br>2. Click …<br>3. Type "Jane Testuser" in … | … appears with … | | |
| UAT-02 | | Should pass | | | | |

## Browser quality checks
(From `references/browser-checks.md`. Run them on each key page.)

| ID | Page | Check | Result | Notes |
| --- | --- | --- | --- | --- |
| K1 | [page] | Everything works with a keyboard | | |
| Z1 | [page] | Works at 400% zoom | | |

## Questions for the product owner
- [anything vague or untestable in the stories]

## Ask the dev team to confirm
- [developer-only checks]
