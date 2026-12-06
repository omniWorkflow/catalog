# Month-End Close

Closing the books for a period: payables, receivables and accruals are closed in parallel, the trial balance is checked, a material variance is investigated and adjusted, the controller signs off or reopens, and the period is locked.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Close payables | Person (AccountsPayable) |  |
| Close receivables | Person (AccountsReceivable) |  |
| Post accruals | Service `gl.postAccruals` |  |
| Run the trial balance | Service `gl.trialBalance` |  |
| Material variance? | Rule | Over 1,000 either way is material. |
| Investigate the variance | Person (Accountant) |  |
| Post the adjustment | Service `gl.postAdjustment` |  |
| Controller review | Person (Controller) |  |
| Three days | Timer |  |
| Tell the CFO the close is late | Service `notify.cfo` |  |
| CFO told | End |  |
| Lock the period | Service `gl.lockPeriod` |  |
| Period closed | End |  |

## Rules

- Material → Investigate when `data.material == true`
- SignedOff → LockPeriod when `data.signOff == 'sign-off'`
- Material → Review otherwise
- SignedOff → Investigate otherwise

## Tests

2 scenarios (`Month-End Close.feature`), every step and flow reached.
