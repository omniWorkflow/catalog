---
type: workflow
title: "Purchase Order Approval"
description: "A purchase order is approved by spend band: under 1,000 automatically, up to 25,000 by the budget holder, above that by the budget holder and then the CFO"
tags: ["purchase order", "procurement", "approval", "spend control", "purchase requisition", "CFO"]
category: "Procurement"
objects: [model/subjects/request/order/order.md, model/subjects/case/decision/approval.md, model/subjects/party/customer-account/supplier-account.md]
industries: [cross-industry]
model: purchase-order-approval.bpmn
tests: purchase-order-approval.feature
---

# Purchase Order Approval

## Purpose

A purchase order is approved by spend band: under 1,000 automatically, up to 25,000 by the budget holder, above that by the budget holder and then the CFO; any approver can send it back for changes; an approved order goes to the supplier.

## Business objects

What it acts on (the first, the one it is about):

- [Order](../../../model/subjects/request/order/order.md)
- [Approval](../../../model/subjects/case/decision/approval.md)
- [Supplier Account](../../../model/subjects/party/customer-account/supplier-account.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Budget Holder
- CFO
- Requester

## Steps

In the model ([purchase-order-approval.bpmn](purchase-order-approval.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Spend band | `Band` |
| Budget holder approves | `Holder` |
| CFO approves | `Cfo` |
| Change the order | `Change` |
| Send to the supplier | `Send` |

## Policies

- [Spend approval](../../../policies/Spend%20approval.rules)

## Scenarios

[purchase-order-approval.feature](purchase-order-approval.feature):

- Small: approved automatically
- Mid: the holder approves
- Large: the CFO asks for a smaller order, which the holder then approves alone
- Large: the CFO approves
- The holder sends it back, then rejects it
- Large: the CFO rejects
