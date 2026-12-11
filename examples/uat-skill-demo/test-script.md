# UAT test script: Benefits application, step 1 (contact information)

*Written by the `uat-testing` skill using `templates/uat-test-script.md`.*

| | |
| --- | --- |
| **Release / sprint** | Sample sprint 12 |
| **Test environment URL** | Local sample app (test only) |
| **Tester(s)** | PM |
| **Test accounts** | None needed (public form) |
| **Stories covered** | APPLY-101 |

**Story APPLY-101:** As an applicant, I can enter my contact information so the agency can reach me.
- AC1: First name, last name, email and phone are required, and each missing field shows a clear error.
- AC2: Phone accepts common formats, such as 555-010-1234, (555) 010-1234 and 5550101234.
- AC3: After a successful submit, I see a confirmation that includes my name.

> Use made-up test data only.

## Functional tests

| ID | Story | Priority | Steps | Expected result | Result | Notes / bug link |
| --- | --- | --- | --- | --- | --- | --- |
| UAT-01 | APPLY-101 AC3 | Must pass | 1. Type "Jane" in **First name**<br>2. Type "Testuser" in **Last name**<br>3. Type "jane.testuser@example.com" in **Email**<br>4. Type "5550101234" in **Phone number**<br>5. Click **Submit application** | The "Application received" message shows "Thank you, Jane." | | |
| UAT-02 | APPLY-101 AC1 | Must pass | 1. Leave every field empty<br>2. Click **Submit application** | Each field shows its own error next to it, such as "Enter your first name", and the cursor moves to the first error. | | |
| UAT-03 | APPLY-101 AC2 | Must pass | 1. Fill in the name and email as in UAT-01<br>2. Type "555-010-1234" in **Phone number** (the format shown in the hint)<br>3. Click **Submit application** | The form is accepted and the confirmation appears. | | |

## Browser quality checks

| ID | Page | Check | Result | Notes |
| --- | --- | --- | --- | --- |
| K4 | Apply form | "Skip to main content" link appears on the first Tab | | |
| K1/K2 | Apply form | Every field and the button can be reached with Tab, with a visible focus outline | | |
| F1 | Apply form | Every field has a visible label | | |
| F2 | Apply form | Errors say what's wrong, sit next to the field and don't rely on color alone | | |
| Z1 | Apply form | Works at 400% zoom | | Run by hand. The recorder can't change browser zoom. |

## Questions for the product owner
- AC2: should international numbers (+1, +44) be accepted?

## Ask the dev team to confirm
- Error messages are linked to their fields for screen readers (`aria-describedby` on every field, not just phone)
- Automated accessibility scan (axe or Lighthouse)
