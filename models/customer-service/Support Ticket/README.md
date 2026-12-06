# Support Ticket

A ticket must get a first response within four hours (the team lead is told when it does not); the agent solves it, waits on the customer (closed after seven days without a reply), or passes it to second-tier support; the customer confirms, and is sent a short survey.

Area: Customer service. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| First response | Person (Agent) |  |
| Four hours | Timer |  |
| Tell the team lead | Service `notify.slaBreach` |  |
| Breach reported | End |  |
| Customer replies | Person (Customer) |  |
| Seven days | Timer |  |
| Closed, no reply | End |  |
| Agent works it | Person (Agent) |  |
| Second tier solves it | Person (Tier2) |  |
| Customer confirms | Person (Customer) |  |
| Send the survey | Service `survey.send` |  |
| Closed | End |  |

## Rules

- Status → Solved when `data.status == 'solved'`
- Status → Customer when `data.status == 'waiting'`
- Confirmed → Survey when `data.confirmed == true`
- Status → Tier2 otherwise
- Confirmed → Work otherwise

## Tests

3 scenarios (`Support Ticket.feature`), every step and flow reached.
