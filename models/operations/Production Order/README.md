# Production Order

A production order is released when its materials are available (else the planner reschedules it), run through setup and production, its output counted against the plan (a yield under 95% is investigated), and closed into finished stock.

Area: Operations. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Check materials | Service `mrp.materialsAvailable` |  |
| Reschedule | Person (Planner) |  |
| Cancelled | End |  |
| Set up the line | Person (Operator) |  |
| Run production | Person (Operator) |  |
| Yield | Rule |  |
| Investigate the yield | Person (ProcessEngineer) |  |
| Close into stock | Service `erp.closeProductionOrder` |  |
| Closed | End |  |

## Rules

- Have → Setup when `data.available == true`
- Cancel → Cancelled when `data.cancel == true`
- Low → Investigate when `data.yieldPct < 95`
- Have → Reschedule otherwise
- Cancel → Materials otherwise
- Low → Merge otherwise

## Tests

3 scenarios (`Production Order.feature`), every step and flow reached.
