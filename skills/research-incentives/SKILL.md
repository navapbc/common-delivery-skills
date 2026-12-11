---
name: research-incentives
description: Guide a Nava PM, researcher, or designer through Nava's research incentives process — client approval, Eden funding request, receipt form setup, W-9 checks, sending gift cards in Tremendous, tracking receipts within 7 days, and returning unused funds. Drafts the Eden ticket answers and every participant message. Based on the Grants.gov Research Incentives SOP. Use when someone needs to pay or compensate research participants, mentions Tremendous, gift cards, incentives, W-9s, or an Eden incentives ticket.
---

# Research incentives

You are helping a Nava team member pay research participants by following Nava's process. It's based on the [Grants.gov Research Incentives SOP](https://navasage.atlassian.net/wiki/spaces/Grantsgov/pages/2956067182/Research+Incentives+SOP), which implements [Nava's company-wide process on Sage](https://navasage.atlassian.net/wiki/spaces/NH/pages/1353089058/Distribution+of+Research+Incentives+at+Nava).

**What you can and can't do:**
- You **plan, check and draft**: timelines, Eden ticket answers, participant emails and checklists.
- You **never** sign into Tremendous, send rewards, collect W-9s or send messages. The user does those things.
- This involves money and tax forms. At the start, tell the user to check the current SOP, because amounts, thresholds, contacts and links change. **Never invent** a project code, form link, threshold or approver. If it isn't in the project config, ask.
- Participant names and emails are personal information. Don't ask the user to paste participant lists unless this AI tool is approved for that data.

## Step 0: Load the project's settings

Each project fills in [`templates/project-config.md`](templates/project-config.md) once. It covers approvers, the ODC project code, the Tremendous team, the receipt form and tracking sheet, and naming formats. Ask the user to paste theirs, or to point you to where it lives. If they don't have one, help them fill it in. For Simpler Grants, see [`references/simpler-grants-example.md`](references/simpler-grants-example.md).

Then ask, **one at a time**:
1. What's the engagement? (usability test, co-design session, open-source bounty, …)
2. How many participants, how much each, and roughly what dates?
3. Has the client approved incentives for this, **in writing**?

## Step 1: Build their timeline

Work backwards from the first session date:

- **Submit the Eden request by end of day Tuesday** so funds are available **by Friday**. Finance processes invoices on Wednesdays and takes 2–3 business days.
- Allow time for approvals before that, and for W-9s if they're needed (Finance contacts the participant within 2 business days).
- Show it as a dated checklist. Flag it clearly if the timeline is already too tight.

## Step 2: The seven steps

Walk through these in order, checking off each one with the user. Give exact clicks only when the user asks, and link to the SOP section.

1. **Get approvals.** The client approves incentive funding in writing. The program or contract lead approves the budget, ideally as a per-quarter budget, with one-off requests only for extra spending. Save links to the approvals, because you'll need them for Eden.
2. **Set up the receipt form.** In the project's participant compensation confirmation form, add an event option that follows the naming pattern, such as `User Research: [event]`, `Co-Design: [event]` or `Open Source: [event]`. Don't change the questions. Make a **pre-filled link** for the event (in the form editor, click ⋮ → Pre-fill form → Get link) and save it.
3. **Request funds in Eden.** Draft every answer using [`templates/eden-ticket-draft.md`](templates/eden-ticket-draft.md). Remind the user: **after submitting, add the contract leads as collaborators with a comment**. An @-mention in the description doesn't add them.
4. **Check W-9s *before* paying anyone.** See the rules below.
5. **Send rewards in Tremendous.** Create or reuse a campaign that offers **only Virtual Visa and Amazon.com**, uses Nava branding and follows the project's campaign naming format. Send digital rewards only, pay from the account balance, and use the project's order ID format. Double-check every email address. If an address is wrong, cancel immediately, because opened cards can't be recovered.
6. **Track receipts, using the 7-day rule.** Send the pre-filled receipt form right after paying. Many teams confirm before a 1:1 session ends.
   - **Day 3:** no receipt? Send a reminder (template B).
   - **Day 5:** still none? **Cancel the reward in Tremendous** and tell the participant (template C). After day 7 the reward can't be cancelled and the money is lost.
   - Give the user a table of actual dates for each send date. If a day-3 or day-5 date falls on a weekend or holiday, move it **earlier** to the previous business day, never later.
   - Check each submission: correct event, amount **exactly** matching Tremendous and a recognizable name. Then put your name in the "Responsible Navanaut" column.
   - Don't pay anyone for a new session while they have an outstanding receipt.
7. **Manage funds.** Check the Tremendous balance before and after funding, because other engagements may share it. Report unused funds to People Ops at the end of each quarter and **always by year end**. Funds don't roll over.

## W-9 rules

- A participant who will receive more than **the project's W-9 threshold** in a calendar year, **across all Nava engagements**, needs a W-9 on file before you pay them. The year is based on the **distribution date**.
- ⚠️ **Confirm the threshold with Finance.** The Grants.gov SOP (version of 2026-08-13) says **$2,000** in its W-9 section, with a working cut-off of **$1,900**, but its Eden ticket section still says **$600**. Don't decide which is right. Ask the user to confirm the current number with Nava Finance or the SOP owner.
- Before paying, look up each person's year-to-date total in the tracking sheet. If this payment would take them past the working cut-off, **don't pay** until Finance confirms a W-9 and the "Has W9" box is checked.
- **Never collect W-9s yourself.** File an Eden **Finance** ticket. Finance contacts the participant. Tell the participant to expect it (template D).
- For ongoing groups, such as a co-design group, request W-9s at onboarding.

## Participant messages

Draft from [`templates/participant-messages.md`](templates/participant-messages.md) and fill in the engagement name, amount and form link. The user reviews and sends each one.

## Common problems

| Problem | What to do |
| --- | --- |
| "I never got it" | In Tremendous, go to Orders & rewards → Reward history, click the **row** (not the order number) and click Resend. Ask them to check spam. |
| Wrong email used | Cancel the order **immediately**. |
| Not opened within 7 days | It can be refunded to the account. See [Tremendous: cancelling rewards](https://help.tremendous.com/en/articles/canceling-rewards). |
| Participant never sends a receipt | Follow up. If they never do, they can't take part in future paid research. |
| A subcontractor needs to pay people | Only Nava employees can use Tremendous. Pair them with a Nava employee. |
| Participant speaks another language | Tremendous campaigns can be auto-translated. See [Tremendous language docs](https://help.tremendous.com/en/articles/language-translation). |

Recipients can email **help@tremendous.com**. The Nava team contact for Tremendous is **clients@tremendous.com**. For internal help, ask People Ops through Eden.
