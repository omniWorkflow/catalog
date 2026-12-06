# Employee Grievance

An employee raises a grievance: HR triages it, a minor one is first tried informally by the manager, a serious or unresolved one is investigated, an upheld one is acted on, the employee is told and has ten days to appeal to a panel.

Area: HR. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Triage | Person (HR) |  |
| Resolve informally | Person (Manager) |  |
| Investigate | Person (Investigator) |  |
| Take action | Person (HR) |  |
| Tell the employee | Service `hr.notifyEmployee` |  |
| Appeal? | Person (Employee) |  |
| Ten days | Timer |  |
| Closed, no appeal | End |  |
| Appeal panel decides | Person (AppealPanel) |  |
| Closed | End |  |

## Rules

- Serious → Investigate when `data.severity == 'serious'`
- Resolved → Outcome when `data.resolved == true`
- Finding → TakeAction when `data.finding == 'upheld'`
- Appealed → Panel when `data.appeal == true`
- Serious → Informal otherwise
- Resolved → Investigate otherwise
- Finding → Outcome otherwise
- Appealed → Closed otherwise

## Tests

3 scenarios (`Employee Grievance.feature`), every step and flow reached.
