# Stock Replenishment

Each night stock below its reorder point is reordered: the quantity tops it up to the maximum, rounded to the supplier's pack size; an order over 10,000 is checked by the planner; a supplier who does not confirm in two days is chased.

Area: Operations. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Read the levels | Service `inventory.levels` |  |
| Enough stock | End |  |
| How many | Rule |  |
| Planner checks | Person (Planner) |  |
| Order from the supplier | Service `erp.replenish` |  |
| Supplier confirms | Person (Supplier) |  |
| Two days | Timer |  |
| Chase the supplier | Service `notify.supplierChase` |  |
| Chased | End |  |
| Reordered | End |  |

## Rules

- Below → Quantity when `data.onHand < data.reorderPoint`
- Big → Planner when `data.value > 10000`
- Below → Fine otherwise
- Big → Order otherwise

## Tests

3 scenarios (`Stock Replenishment.feature`), every step and flow reached.
