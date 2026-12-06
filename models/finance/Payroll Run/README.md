# Payroll Run

Paying staff for a period: missing timesheets are chased, pay is calculated, exceptions are reviewed and pay recalculated, finance approves (the CFO if the cut-off passes), net pay is paid and payslips issued.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Collect timesheets | Service `payroll.collectTimesheets` |  |
| Chase missing timesheets | Person (PayrollAdmin) |  |
| Calculate pay | Service `payroll.calculate` |  |
| Review exceptions | Person (PayrollAdmin) |  |
| Approve the payroll | Person (FinanceManager) |  |
| Bank cut-off | Timer |  |
| CFO approves | Person (CFO) |  |
| Pay net salaries | Service `payroll.payNet` |  |
| Issue payslips | Service `payroll.issuePayslips` |  |
| Staff paid | End |  |

## Rules

- Missing → ChaseManagers when `data.missing > 0`
- Exceptions → ReviewExceptions when `data.exceptions > 0`
- Approved → Pay when `data.approved == true`
- Missing → Calculate otherwise
- Exceptions → Approve otherwise
- Approved → ReviewExceptions otherwise

## Tests

3 scenarios (`Payroll Run.feature`), every step and flow reached.
