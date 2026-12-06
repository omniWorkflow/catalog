---
type: workflow
title: "Goods Receipt"
description: "A delivery is matched to its purchase order"
tags: ["goods receipt", "warehouse", "inspection", "purchase order", "inventory", "receiving"]
category: "Operations"
objects: [model/subjects/fulfillment/fulfillment/delivery.md, model/subjects/request/order/order-line.md, model/subjects/resource/inventory-item/inventory-transaction.md, model/subjects/quality/quality-plan/inspection.md]
industries: [cross-industry]
model: goods-receipt.bpmn
tests: goods-receipt.feature
---

# Goods Receipt

## Purpose

A delivery is matched to its purchase order; quantities within 2% are accepted, larger differences go to the buyer; items needing inspection are sampled by quality before they are put away; a rejected lot is returned to the supplier.

## Business objects

What it acts on (the first, the one it is about):

- [Delivery](../../../model/subjects/fulfillment/fulfillment/delivery.md)
- [Order Line](../../../model/subjects/request/order/order-line.md)
- [Inventory Transaction](../../../model/subjects/resource/inventory-item/inventory-transaction.md)
- [Inspection](../../../model/subjects/quality/quality-plan/inspection.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Buyer
- Quality

## Steps

In the model ([goods-receipt.bpmn](goods-receipt.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Match to the order | `Match` |
| Difference | `Diff` |
| Buyer accepts the difference | `Buyer` |
| Sample the lot | `Sample` |
| Return to the supplier | `ReturnLot` |
| Post the receipt and put away | `PutAway` |

## Scenarios

[goods-receipt.feature](goods-receipt.feature):

- Exact, no inspection
- 1% short, inspected and fine
- 10% over, the buyer accepts; the lot fails
- Half short: the buyer refuses
