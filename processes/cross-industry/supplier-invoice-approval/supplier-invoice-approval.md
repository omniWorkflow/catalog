---
type: workflow
title: "Supplier Invoice Approval"
description: "A supplier invoice checked before it is paid: duplicates are stopped, invoices within 2% of their order and no more than 10,000 are approved automatically, the rest go to the budget holder (the finance manager when the holder has not decided in five days), and those over 10,000 to the finance director as well."
tags: ["accounts payable", "invoice approval", "suppliers", "matching", "finance", "payment"]
category: "Finance"
objects: [model/subjects/finance/invoice/invoice.md, model/subjects/request/order/order.md, model/subjects/case/decision/approval.md, model/subjects/finance/payment/payment.md]
industries: [cross-industry]
model: supplier-invoice-approval.bpmn
tests: supplier-invoice-approval.feature
---

# Supplier Invoice Approval

## Purpose

A supplier invoice checked before it is paid: duplicates are stopped, invoices within 2% of their order and no more than 10,000 are approved automatically, the rest go to the budget holder (the finance manager when the holder has not decided in five days), and those over 10,000 to the finance director as well.

## Business objects

What it acts on (the first, the one it is about):

- [Invoice](../../../model/subjects/finance/invoice/invoice.md)
- [Order](../../../model/subjects/request/order/order.md)
- [Approval](../../../model/subjects/case/decision/approval.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Budget Holder
- Finance Manager
- Finance Director

## Steps

In the model ([supplier-invoice-approval.bpmn](supplier-invoice-approval.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Look for a duplicate | `FindDuplicate` |
| Tell the supplier | `RejectDuplicate` |
| Read the order | `OrderAmount` |
| Within 2% of the order? | `Tolerance` |
| Budget holder approves | `HolderApproves` |
| Finance manager approves | `ManagerApproves` |
| Finance director approves | `DirectorApproves` |
| Dispute with the supplier | `Dispute` |
| Schedule for payment | `Schedule` |

## Scenarios

[supplier-invoice-approval.feature](supplier-invoice-approval.feature):

- Matches its order: scheduled without anyone
- A duplicate is rejected
- Off its order, large: holder and director approve
- The holder does not answer: the finance manager disputes it
- Approved by the holder, small: scheduled; the director disputes a large one
- Off its order but small: the holder approves, scheduled
- Matches its order but over 10,000: the holder and the director approve
