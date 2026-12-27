---
type: workflow
title: "Product Return"
description: "A customer returns a product: faulty or wrong items are always taken back, a change of mind within 30 days"
tags: ["returns", "RMA", "refund", "warehouse", "inspection", "e-commerce"]
category: "Customer service"
objects: [model/subjects/fulfillment/return/return.md, model/subjects/request/order/order.md, model/subjects/finance/payment/refund.md, model/subjects/resource/inventory-item/inventory-item.md]
industries: [e-commerce]
model: product-return.bpmn
tests: product-return.feature
---

# Product Return

## Purpose

A customer returns a product: faulty or wrong items are always taken back, a change of mind within 30 days; a label is sent, the parcel is expected within 21 days (or the return expires and the customer is told), inspected, restocked or written off, and the customer refunded.

## Business objects

What it acts on (the first, the one it is about):

- [Return](../../../model/subjects/fulfillment/return/return.md)
- [Order](../../../model/subjects/request/order/order.md)
- [Refund](../../../model/subjects/finance/payment/refund.md)
- [Inventory Item](../../../model/subjects/resource/inventory-item/inventory-item.md)

## Industry

[E Commerce](../../../industry-patterns/e-commerce.md)

## Performers

- System
- Warehouse

## Steps

In the model ([product-return.bpmn](product-return.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Can it come back? | `Eligible` |
| Explain the refusal | `Decline` |
| Send a return label | `Label` |
| Receive the parcel | `AwaitParcel` |
| Tell the customer the return expired | `TellExpired` |
| Inspect it | `Inspect` |
| Restock | `Restock` |
| Write it off | `WriteOff` |
| Refund the customer | `Refund` |

## Scenarios

[product-return.feature](product-return.feature):

- Changed mind in time: restocked and refunded
- Faulty after 90 days: still taken back, written off
- Changed mind too late: declined
- The parcel never comes: the return expires and the customer is told
