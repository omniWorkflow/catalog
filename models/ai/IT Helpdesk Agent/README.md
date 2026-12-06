# IT Helpdesk Agent

An AI agent works a helpdesk chat step by step: each turn it chooses to search the knowledge base, reset a password, answer, or hand over; it is given at most five turns, then a person takes the chat.

Area: AI. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Choose the next step | Service `ai.nextStep` |  |
| Count the turns | Rule |  |
| Search the knowledge base | Service `kb.search` |  |
| Reset the password | Service `iam.resetPassword` |  |
| Answer the user | Service `chat.reply` |  |
| Answered by the agent | End |  |
| A person takes the chat | Person (ServiceDesk) |  |
| Handled by a person | End |  |

## Rules

- Act → Human when `data.turns > 5 || data.action == 'handover'`
- Act → Search when `data.action == 'search'`
- Act → Reset when `data.action == 'reset'`
- Act → Reply otherwise

## Tests

3 scenarios (`IT Helpdesk Agent.feature`), every step and flow reached.
