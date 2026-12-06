# Dual Control Approval

A sensitive change (a supplier's bank details, a payment limit) is entered by one person and must be checked by a different one; the checker's name is compared with the maker's; the checker approves, returns it for correction, or rejects it; only then is it applied and logged.

Area: Administration. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Second person checks | Person (Checker) |  |
| Same person? | Rule |  |
| Maker corrects | Person (Maker) |  |
| Apply the change | Service `erp.applyChange` |  |
| Log who did what | Service `audit.log` |  |
| Applied | End |  |
| Rejected | End |  |

## Rules

- Independent → Check when `data.samePerson == true`
- Outcome → Apply when `data.decision == 'approve'`
- Outcome → Correct when `data.decision == 'return'`
- Independent → Outcome otherwise
- Outcome → Rejected otherwise

## Tests

3 scenarios (`Dual Control Approval.feature`), every step and flow reached.
