# Customer Complaint Resolution

A complaint is acknowledged at once, handled by an agent (a senior agent when serious), resolved with an apology or a goodwill credit (over 200 needs a supervisor), escalated to the complaints manager when the agent cannot settle it; the team lead hears of one waiting two days.

Area: Customer service. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Acknowledge | Service `crm.acknowledge` |  |
| Handle the complaint | Person (Agent) |  |
| Two days | Timer |  |
| Tell the team lead | Service `notify.teamLead` |  |
| Team lead told | End |  |
| Handle the serious complaint | Person (SeniorAgent) |  |
| Complaints manager decides | Person (ComplaintsManager) |  |
| Approve the credit | Person (Supervisor) |  |
| Issue the credit | Service `billing.credit` |  |
| Reply to the customer | Service `crm.respond` |  |
| Complaint resolved | End |  |

## Rules

- Serious → SeniorAgent when `data.severity == 'serious'`
- Resolution → Large when `data.resolution == 'credit'`
- Resolution → Manager when `data.resolution == 'escalate'`
- Large → Supervisor when `data.credit > 200`
- Approved → IssueCredit when `data.decision == 'approve'`
- Serious → Agent otherwise
- Resolution → Respond otherwise
- Large → IssueCredit otherwise
- Approved → Manager otherwise

## Tests

4 scenarios (`Customer Complaint Resolution.feature`), every step and flow reached.
