# Support Reply Drafting

An AI drafts a reply to a customer's email and a second AI pass scores it against the house style; a draft scoring under 8 is revised with the critique, at most three times, then a support agent writes it; a good draft is checked and sent by an agent.

Area: AI. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Draft a reply | Service `ai.draftReply` |  |
| Count the drafts | Rule |  |
| Score against the house style | Service `ai.scoreReply` |  |
| Agent checks and sends | Person (SupportAgent) |  |
| Agent writes the reply | Person (SupportAgent) |  |
| Send | Service `mail.send` |  |
| Replied | End |  |

## Rules

- Good → Check when `data.score >= 8`
- Good → Write when `data.drafts >= 3`
- Good → Draft otherwise

## Tests

2 scenarios (`Support Reply Drafting.feature`), every step and flow reached.
