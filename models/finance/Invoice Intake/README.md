# Invoice Intake

A supplier invoice arrives by email; its fields are read automatically, and a clerk confirms them when the reading is unsure; an invoice quoting a purchase order is matched to it (a mismatch goes to the buyer), one without is coded by the budget holder; then it is posted for payment.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Read the fields | Service `capture.readInvoice` |  |
| Clerk confirms the fields | Person (PayablesClerk) |  |
| Match to the PO | Service `erp.matchInvoice` |  |
| Buyer resolves the mismatch | Person (Buyer) |  |
| Dispute with the supplier | Service `notify.supplierDispute` |  |
| Disputed | End |  |
| Budget holder codes it | Person (BudgetHolder) |  |
| Post for payment | Service `erp.postInvoice` |  |
| Posted | End |  |

## Rules

- Sure → Merge when `data.confidence >= 0.9`
- HasPo → Match when `data.poNumber != ''`
- Matched → Post when `data.matched == true`
- Resolved → Post when `data.resolution == 'accept'`
- Sure → Confirm otherwise
- HasPo → Code otherwise
- Matched → Buyer otherwise
- Resolved → Dispute otherwise

## Tests

4 scenarios (`Invoice Intake.feature`), every step and flow reached.
