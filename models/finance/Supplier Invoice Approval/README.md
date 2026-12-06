# Supplier Invoice Approval

A supplier invoice checked before it is paid: duplicates are stopped, invoices that match their order within tolerance are approved automatically, the rest go to the budget holder, and large ones to the finance director as well.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Look for a duplicate | Service `ap.findInvoice` |  |
| Tell the supplier | Service `ap.notifySupplier` |  |
| Duplicate rejected | End |  |
| Read the order | Service `procurement.orderAmount` |  |
| Within 2% of the order? | Rule |  |
| Budget holder approves | Person (BudgetHolder) |  |
| Five days | Timer |  |
| Finance manager approves | Person (FinanceManager) |  |
| Finance director approves | Person (FinanceDirector) |  |
| Dispute with the supplier | Service `ap.notifySupplier` |  |
| Invoice disputed | End |  |
| Schedule for payment | Service `ap.schedulePayment` |  |
| Scheduled for payment | End |  |

## Rules

- IsDuplicate → RejectDuplicate when `data.duplicate == true`
- Route → Schedule when `data.withinTolerance == true && data.amount <= 10000`
- HolderSaid → Large when `data.holderDecision == 'approve'`
- Large → DirectorApproves when `data.amount > 10000`
- DirectorSaid → Schedule when `data.directorDecision == 'approve'`
- IsDuplicate → OrderAmount otherwise
- Route → HolderApproves otherwise
- HolderSaid → Dispute otherwise
- Large → Schedule otherwise
- DirectorSaid → Dispute otherwise

## Tests

6 scenarios (`Supplier Invoice Approval.feature`), every step and flow reached.
