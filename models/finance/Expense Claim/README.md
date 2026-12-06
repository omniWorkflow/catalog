# Expense Claim

An employee claims expenses; each claim is checked against the category limit (meals 60, hotel 200 a night, travel at cost); a claim over 25 without a receipt goes back to the employee; the manager approves; one over 1,000 or over the limit is audited by finance; it is repaid with the next payroll.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Check the policy | Rule |  |
| Attach the receipt | Person (Employee) |  |
| Manager approves | Person (Manager) |  |
| Not repaid | End |  |
| Finance audits | Person (FinanceAudit) |  |
| Add to the next payroll | Service `payroll.addExpense` |  |
| Repaid | End |  |

## Rules

- Receipt → AddReceipt when `data.needsReceipt == true`
- ManagerOk → Audit when `data.decision == 'approve'`
- Audit → Finance when `data.amount > 1000 || data.overLimit == true`
- Receipt → Manager otherwise
- ManagerOk → Rejected otherwise
- Audit → Payroll otherwise

## Tests

3 scenarios (`Expense Claim.feature`), every step and flow reached.
