# Budget Request Approval

A department asks for budget: an incomplete request goes back to its author, finance gives a recommendation, the department head decides up to 50,000 and the executive committee above it; an approved request becomes a budget line.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Is it complete? | Rule |  |
| Complete the request | Person (Requester) |  |
| Finance recommends | Person (FinanceAnalyst) |  |
| Department head decides | Person (DepartmentHead) |  |
| Executive committee decides | Person (ExecutiveCommittee) |  |
| Create the budget line | Service `budget.allocate` |  |
| Budget allocated | End |  |
| Tell the requester | Service `budget.notifyRequester` |  |
| Not allocated | End |  |

## Rules

- Complete → FinanceReview when `data.complete == true`
- Recommendation → Tier when `data.recommendation == 'support'`
- Tier → Committee when `data.amount > 50000`
- Decided → Allocate when `data.decision == 'approve'`
- Complete → ReturnToAuthor otherwise
- Recommendation → Inform otherwise
- Tier → DeptHead otherwise
- Decided → Inform otherwise

## Tests

3 scenarios (`Budget Request Approval.feature`), every step and flow reached.
