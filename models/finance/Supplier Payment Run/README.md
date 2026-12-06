# Supplier Payment Run

The weekly run that pays approved supplier invoices: what is due is selected, the cash is checked, treasury releases the run, the bank file is sent, and a file the bank rejects is corrected and sent again.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Select invoices due | Service `ap.selectDue` |  |
| Nothing to pay | End |  |
| Read the cash position | Service `treasury.cashPosition` |  |
| Is it covered? | Rule | The run plus a 10% buffer. |
| Choose what to pay now | Person (Treasury) |  |
| Release the run | Person (Treasury) |  |
| Run held | End |  |
| Send the bank file | Service `bank.sendPaymentFile` |  |
| Correct the rejected payments | Person (AccountsPayable) |  |
| Send remittance advice | Service `ap.sendRemittances` |  |
| Suppliers paid | End |  |

## Rules

- AnyDue → CashPosition when `data.count > 0`
- Covered → Release when `data.covered == true`
- Released → SendFile when `data.released == true`
- Accepted → Remit when `data.accepted == true`
- AnyDue → NothingDue otherwise
- Covered → Prioritise otherwise
- Released → Held otherwise
- Accepted → FixFile otherwise

## Tests

4 scenarios (`Supplier Payment Run.feature`), every step and flow reached.
