# Monthly Report Distribution

At month end the figures are collected from each source; sources still missing are waited for one working day, then the report is built marked partial; a partial report needs the controller's approval before it is sent to the distribution list.

Area: Administration. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Collect the figures | Service `bi.collect` |  |
| Chase the missing sources | Person (ReportingAnalyst) |  |
| One working day | Timer |  |
| Mark it partial | Rule |  |
| Build the report | Service `bi.buildReport` |  |
| Controller approves sending it partial | Person (Controller) |  |
| Held back | End |  |
| Send to the list | Service `mail.distribute` |  |
| Distributed | End |  |

## Rules

- AllIn → Partial when `data.missingSources == 0`
- IsPartial → Controller when `data.partial == true`
- Ok → Distribute when `data.decision == 'approve'`
- AllIn → Chase otherwise
- IsPartial → Distribute otherwise
- Ok → Held otherwise

## Tests

4 scenarios (`Monthly Report Distribution.feature`), every step and flow reached.
