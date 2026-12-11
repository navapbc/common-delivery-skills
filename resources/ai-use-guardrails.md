# AI use guardrails for delivery work

One page to read before you use AI on client work. If anything here conflicts with your contract, your client's policy or Nava's AI policy, **those win**. Check with your contract lead if you're unsure.

## 1. Use the tool your client approved

- Different clients approve different tools. Some allow Microsoft 365 Copilot only, some allow Claude, some allow nothing.
- Don't put client information into a tool your client hasn't approved. **Client information** includes screenshots, tickets, user stories, test results and meeting notes.
- Every skill here also comes as a copy-paste prompt in [`prompts/`](../prompts/), so you can use it in whichever tool *is* approved.

## 2. Keep personal information out

- **UAT and demos:** use test accounts and made-up data. A real person's name, SSN, date of birth, address, case number or health information should never appear in a test script, bug report, screenshot or demo video.
- **Research incentives:** participant names and emails are personal information. Keep them in the approved tracking sheet and Tremendous. Don't paste lists of participants into an AI chat unless that tool is approved for it.

## 3. You stay in charge

- The AI **drafts**. You **review and send**. This applies to emails, Slack messages, Eden tickets, bug reports and gift cards.
- The AI should never type your password, send money or submit a form for you. If it offers to, say no.
- Check the AI's work. It can be confidently wrong, especially about dates, amounts and thresholds.

## 4. Check the source of truth

Skills summarize Nava SOPs and outside standards so they're quicker to use. SOPs change. When a step involves money, tax forms or a client commitment, open the linked SOP and confirm the step is still current.

## 5. Test sites first

Run UAT checks and demo recordings on **staging or test** environments. Record from production only when your client has said it's OK and you're using test data.
