# Equipment Request

An employee asks for a laptop, monitor or phone: one in stock is issued from stock, otherwise bought (a manager approves anything over 1,500); it is set up, delivered, and recorded against the employee.

Area: IT. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Check stock | Service `assets.checkStock` |  |
| Manager approves the purchase | Person (Manager) |  |
| Declined | End |  |
| Order it | Service `procurement.order` |  |
| Receive it | Person (ITSupport) |  |
| Set it up | Person (ITSupport) |  |
| Record the asset | Service `assets.assign` |  |
| Delivered | End |  |

## Rules

- InStock → Setup when `data.inStock == true`
- Costly → Manager when `data.price > 1500`
- Approved → Buy when `data.decision == 'approve'`
- InStock → Costly otherwise
- Costly → Buy otherwise
- Approved → Declined otherwise

## Tests

4 scenarios (`Equipment Request.feature`), every step and flow reached.
