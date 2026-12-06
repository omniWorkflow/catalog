# Overdue Payment Collection

An unpaid invoice past its due date gets a friendly reminder, then after ten days a firmer one with a late fee, then a call from a collector; a promise to pay is given 14 days; a dispute is passed to the account manager; a customer who cannot be reached or breaks the promise goes to the collection agency.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Send a reminder | Service `notify.paymentReminder` |  |
| Next stage | Rule |  |
| Payment received? | Person (CreditControl) |  |
| 10 days | Timer |  |
| Paid | End |  |
| Collector calls | Person (Collector) |  |
| Promised payment arrives | Person (CreditControl) |  |
| 14 days | Timer |  |
| Account manager settles the dispute | Person (AccountManager) |  |
| Settled by credit note | End |  |
| Pass to the agency | Service `collections.refer` |  |
| With the agency | End |  |

## Rules

- Paid → Settled when `data.paid == true`
- Which → Call when `data.stage >= 2`
- Outcome → Promise when `data.outcome == 'promise'`
- Outcome → Dispute when `data.outcome == 'dispute'`
- Paid → Which otherwise
- Which → Stage otherwise
- Outcome → Agency otherwise

## Tests

5 scenarios (`Overdue Payment Collection.feature`), every step and flow reached.
