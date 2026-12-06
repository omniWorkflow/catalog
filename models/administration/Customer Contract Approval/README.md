# Customer Contract Approval

A customer contract on standard terms under 250,000 is approved by the deal desk alone; non-standard terms go to legal and a large value to the sales director as well; the approved contract is sent for signature.

Area: Administration. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Deal desk checks | Person (DealDesk) |  |
| Legal approves the terms | Person (Legal) |  |
| Sales director approves | Person (SalesDirector) |  |
| Account executive reworks it | Person (AccountExecutive) |  |
| Send for signature | Service `esign.send` |  |
| Out for signature | End |  |

## Rules

- DeskOk → Terms when `data.decision == 'approve'`
- Terms → Value when `data.standardTerms == true`
- LegalOk → Value when `data.decision == 'approve'`
- Value → Director when `data.value > 250000`
- DirectorOk → Sign when `data.decision == 'approve'`
- DeskOk → Rework otherwise
- Terms → Legal otherwise
- LegalOk → Rework otherwise
- Value → Sign otherwise
- DirectorOk → Rework otherwise

## Tests

4 scenarios (`Customer Contract Approval.feature`), every step and flow reached.
