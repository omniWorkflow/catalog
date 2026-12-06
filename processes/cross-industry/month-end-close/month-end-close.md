---
type: workflow
title: "Month-End Close"
description: "Closing the books for a period: payables, receivables and accruals are closed in parallel, the trial balance is checked, a material variance is investigated and adjusted, the controller signs off or reopens, and the period is locked."
tags: ["month end", "close", "reconciliation", "accounting", "journals", "reporting"]
category: "Finance"
objects: [model/subjects/accounting/journal-entry/accounting-period.md, model/subjects/accounting/journal-entry/journal-entry.md, model/subjects/accounting/ledger-account/ledger-account.md, model/subjects/finance/payment/reconciliation.md]
industries: [cross-industry]
model: month-end-close.bpmn
tests: month-end-close.feature
---

# Month-End Close

## Purpose

Closing the books for a period: payables, receivables and accruals are closed in parallel, the trial balance is checked, a material variance is investigated and adjusted, the controller signs off or reopens, and the period is locked.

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
