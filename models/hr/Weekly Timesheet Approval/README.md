# Weekly Timesheet Approval

A weekly timesheet: hours that do not add up go back to be corrected, up to 40 hours is approved automatically, overtime needs the manager (a deputy after two days), and approved hours are posted to payroll and projects.

Area: HR. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Check the hours | Rule |  |
| Correct the timesheet | Person (Employee) |  |
| Approve the overtime | Person (Manager) |  |
| Two days | Timer |  |
| Deputy approves | Person (DeputyManager) |  |
| Post the hours | Service `timesheets.post` |  |
| Hours posted | End |  |

## Rules

- Valid → Overtime when `data.valid == true`
- Overtime → ManagerApproves when `data.overtime == true`
- Decided → Post when `data.decision == 'approve'`
- Valid → Correct otherwise
- Overtime → Post otherwise
- Decided → Correct otherwise

## Tests

3 scenarios (`Weekly Timesheet Approval.feature`), every step and flow reached.
