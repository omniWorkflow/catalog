---
type: workflow
title: "Product Return"
description: "A customer returns a product: faulty or wrong items are always taken back, a change of mind within 30 days"
tags: ["returns", "RMA", "refund", "warehouse", "inspection", "e-commerce"]
category: "Customer service"
industries: [e-commerce]
model: product-return.bpmn
tests: product-return.feature
---

# Product Return

## Purpose

A customer returns a product: faulty or wrong items are always taken back, a change of mind within 30 days; a label is sent, the parcel is expected within 21 days, inspected, restocked or written off, and the customer refunded.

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
| Inspect it | `Inspect` |
| Restock | `Restock` |
| Write it off | `WriteOff` |
| Refund the customer | `Refund` |

## Scenarios

[product-return.feature](product-return.feature):

- Changed mind in time: restocked and refunded
- Faulty after 90 days: still taken back, written off
- Changed mind too late: declined
- The parcel never comes
