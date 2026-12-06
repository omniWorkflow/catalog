# Sales Order

An order is checked against the customer's credit (an order beyond the limit is held for credit control or prepayment), stock is reserved (a shortfall is backordered with the customer's consent), then invoiced and released to the warehouse.

Area: Sales. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Check credit | Service `finance.creditAvailable` |  |
| Credit control decides | Person (CreditControl) |  |
| Wait for prepayment | Person (Finance) |  |
| 7 days | Timer |  |
| Order cancelled | End |  |
| Reserve stock | Service `inventory.reserve` |  |
| Customer agrees to a backorder | Person (Customer) |  |
| Invoice | Service `finance.invoice` |  |
| Release to the warehouse | Service `warehouse.release` |  |
| Released | End |  |

## Rules

- Within → Reserve when `data.amount <= data.available`
- Hold → Reserve when `data.decision == 'release'`
- Hold → Prepay when `data.decision == 'prepay'`
- Short → Consent when `data.shortfall > 0`
- Agree → Invoice when `data.agree == true`
- Within → Control otherwise
- Hold → Cancelled otherwise
- Short → Invoice otherwise
- Agree → Cancelled otherwise

## Tests

5 scenarios (`Sales Order.feature`), every step and flow reached.
