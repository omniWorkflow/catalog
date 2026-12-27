---
type: workflow
title: "Month-End Close"
description: "Closing the books for a period: payables, receivables and accruals are closed in parallel, the trial balance is checked, a material variance is investigated and adjusted and the trial balance run again until no material variance is left, the controller signs off or reopens, and the period is locked."
tags: ["month end", "close", "reconciliation", "accounting", "journals", "reporting"]
category: "Finance"
objects: [model/subjects/accounting/journal-entry/accounting-period.md, model/subjects/accounting/journal-entry/journal-entry.md, model/subjects/accounting/ledger-account/ledger-account.md, model/subjects/finance/payment/reconciliation.md]
industries: [cross-industry]
model: month-end-close.bpmn
tests: month-end-close.feature
audit-accepted: ["M5 PayablesClosed: accounts payable decides each round; the trial balance must not run on payables that are not closed, so the task comes back until they are", "M5 ReceivablesClosed: accounts receivable decides each round; the trial balance must not run on receivables that are not closed, so the task comes back until they are"]
---

# Month-End Close

## Purpose

Closing the books for a period: payables, receivables and accruals are closed in parallel, the trial balance is checked, a material variance is investigated and adjusted and the trial balance run again until no material variance is left, the controller signs off or reopens, and the period is locked.

## Business objects

What it acts on (the first, the one it is about):

- [Accounting Period](../../../model/subjects/accounting/journal-entry/accounting-period.md)
- [Journal Entry](../../../model/subjects/accounting/journal-entry/journal-entry.md)
- [Ledger Account](../../../model/subjects/accounting/ledger-account/ledger-account.md)
- [Reconciliation](../../../model/subjects/finance/payment/reconciliation.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Accounts Payable
- Accounts Receivable
- System
- Accountant
- Controller

## Steps

In the model ([month-end-close.bpmn](month-end-close.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Close payables | `CloseAP` |
| Close receivables | `CloseAR` |
| Post accruals | `Accruals` |
| Run the trial balance | `TrialBalance` |
| Material variance? | `Variance` |
| Investigate the variance | `Investigate` |
| Post the adjustment | `PostAdjustment` |
| Controller review | `Review` |
| Tell the CFO the close is late | `TellCFO` |
| Lock the period | `LockPeriod` |

## Scenarios

[month-end-close.feature](month-end-close.feature):

- A clean close
- A material variance, reopened once, late: the CFO is told
- Payables not yet closed: the task comes back and the trial balance waits
- Receivables not yet closed: the task comes back and the trial balance waits
- An adjustment that does not clear the variance is investigated again
