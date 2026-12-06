# Purchase Order Approval

A purchase order is approved by spend band: under 1,000 automatically, up to 25,000 by the budget holder, above that by the budget holder and then the CFO; any approver can send it back for changes; an approved order goes to the supplier.

Area: Procurement. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Spend band | Rule |  |
| Budget holder approves | Person (BudgetHolder) |  |
| CFO approves | Person (CFO) |  |
| Change the order | Person (Requester) |  |
| Order rejected | End |  |
| Send to the supplier | Service `erp.sendPo` |  |
| Order sent | End |  |

## Rules

- Route → Send when `data.band == 'auto'`
- HolderSays → NeedsCfo when `data.decision == 'approve'`
- HolderSays → Change when `data.decision == 'change'`
- NeedsCfo → Cfo when `data.band == 'cfo'`
- CfoSays → Send when `data.decision == 'approve'`
- CfoSays → Change when `data.decision == 'change'`
- Route → Holder otherwise
- HolderSays → Rejected otherwise
- NeedsCfo → Send otherwise
- CfoSays → Rejected otherwise

## Tests

6 scenarios (`Purchase Order Approval.feature`), every step and flow reached.
