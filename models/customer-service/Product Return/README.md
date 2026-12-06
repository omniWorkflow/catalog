# Product Return

A customer returns a product: faulty or wrong items are always taken back, a change of mind within 30 days; a label is sent, the parcel is expected within 21 days, inspected, restocked or written off, and the customer refunded.

Area: Customer service. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Can it come back? | Rule |  |
| Explain the refusal | Service `crm.declineReturn` |  |
| Return declined | End |  |
| Send a return label | Service `logistics.returnLabel` |  |
| Receive the parcel | Person (Warehouse) |  |
| 21 days | Timer |  |
| Return expired | End |  |
| Inspect it | Person (Warehouse) |  |
| Restock | Service `inventory.restock` |  |
| Write it off | Service `inventory.writeOff` |  |
| Refund the customer | Service `payments.refund` |  |
| Refunded | End |  |

## Rules

- IsEligible → Label when `data.eligible == true`
- Condition → Restock when `data.condition == 'resellable'`
- IsEligible → Decline otherwise
- Condition → WriteOff otherwise

## Tests

4 scenarios (`Product Return.feature`), every step and flow reached.
