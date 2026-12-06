---
type: workflow
title: "Expense Claim"
description: "An employee claims expenses"
tags: ["expenses", "reimbursement", "receipts", "travel", "audit", "payroll"]
category: "Finance"
objects: [model/subjects/finance/invoice/expense.md, model/subjects/workforce/worker/employment.md, model/subjects/case/decision/approval.md, model/subjects/finance/payment/payment.md]
industries: [cross-industry]
model: expense-claim.bpmn
tests: expense-claim.feature
---

# Expense Claim

## Purpose

An employee claims expenses; each claim is checked against the category limit (meals 60, hotel 200 a night, travel at cost); a claim over 25 without a receipt goes back to the employee; the manager approves; one over 1,000 or over the limit is audited by finance; it is repaid with the next payroll.

## Business objects

What it acts on (the first, the one it is about):

- [Expense](../../../model/subjects/finance/invoice/expense.md)
- [Employment](../../../model/subjects/workforce/worker/employment.md)
- [Approval](../../../model/subjects/case/decision/approval.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Employee
- Manager
- Finance Audit

## Steps

In the model ([expense-claim.bpmn](expense-claim.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check the policy | `Policy` |
| Attach the receipt | `AddReceipt` |
| Manager approves | `Manager` |
| Finance audits | `Finance` |
| Add to the next payroll | `Payroll` |

## Policies

- [Line manager approval](../../../policies/Line%20manager%20approval.rules)
- [Finance audit](../../../policies/Finance%20audit.rules)

## Scenarios

[expense-claim.feature](expense-claim.feature):

- A lunch with a receipt
- A hotel over the limit, receipt added, audited down
- The manager refuses
