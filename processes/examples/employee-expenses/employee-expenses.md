---
type: workflow
title: "employee-expenses"
description: "An employee submits an expense claim"
tags: ["expenses", "expense claim", "approval", "financial review", "reimbursement", "resubmit"]
category: "Examples"
objects: [model/subjects/finance/invoice/expense.md, model/subjects/case/decision/approval.md, model/subjects/finance/payment/payment.md]
industries: [examples]
model: employee-expenses.bpmn
tests: employee-expenses.feature
audit-accepted: ["M5 UserTask_07xphjx: the employee decides each round whether to resubmit a rejected claim or cancel it, and the manager and Finance review each resubmission; the rule is that a claim can be resubmitted as many times as needed"]
---

# employee-expenses

## Purpose

An employee submits an expense claim; the manager approves or rejects it; an approved claim is reviewed by Finance and paid only when Finance accepts it. A claim rejected by the manager or by Finance goes back to the employee, who resubmits it or cancels it (cancelling ends the claim).

## Business objects

What it acts on (the first, the one it is about):

- [Expense](../../../model/subjects/finance/invoice/expense.md)
- [Approval](../../../model/subjects/case/decision/approval.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

## Industry

An OWF teaching example: no industry.

## Steps

In the model ([employee-expenses.bpmn](employee-expenses.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Submit Claim | `UserTask_15cxksq` |
| Approve Claim | `UserTask_1ol4fws` |
| Make Payment | `ServiceTask_0z0gmra` |
| Cancel Claim | `UserTask_1a7g1n4` |
| Resubmit | `UserTask_19lc7mm` |
| Financial Review | `UserTask_07xphjx` |

## Scenarios

[employee-expenses.feature](employee-expenses.feature):

- Approved and reviewed: paid
- Rejected by the manager, resubmitted, then paid
- Rejected by Finance and cancelled
- Finance gives no answer: not paid, back to the employee
