# Purchase-to-Pay Cycle

From a request to buy, through budget, ordering and receipt, to paying the supplier: spend within budget goes straight to an order, the rest needs its budget owner; goods received are matched to what was ordered before anyone is paid.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Work out the total | Rule | Quantity times unit price. |
| Check the budget | Service `finance.checkBudget` | What the cost centre has left this period. |
| Approve the spend | Person (BudgetOwner) | Over what the cost centre has left: its owner decides. |
| Spend declined | End |  |
| Raise the purchase order | Service `procurement.raiseOrder` |  |
| Record what arrived | Person (Warehouse) |  |
| Two weeks, nothing yet | Timer |  |
| Chase the supplier | Service `procurement.chaseSupplier` |  |
| Supplier chased | End |  |
| Match receipt to order | Rule |  |
| Resolve the difference | Person (AccountsPayable) |  |
| Pay for what arrived | Rule |  |
| Order cancelled | End |  |
| Pay the supplier | Service `finance.paySupplier` |  |
| Supplier paid | End |  |

## Rules

- BudgetOk → RaiseOrder when `data.available >= data.total`
- Approved → RaiseOrder when `data.decision == 'approve'`
- Matched → PaySupplier when `data.matched == true`
- Resolution → Reprice when `data.resolution == 'pay-for-received'`
- BudgetOk → ApproveSpend otherwise
- Approved → Declined otherwise
- Matched → Resolve otherwise
- Resolution → Cancelled otherwise

## Tests

4 scenarios (`Purchase-to-Pay Cycle.feature`), every step and flow reached.
