---
type: workflow
title: "Product Recall"
description: "A defect is reported in a batch."
tags: ["product recall", "quality", "defect", "warehouse", "shipping hold", "signal"]
category: "Operations"
objects: [model/subjects/quality/quality-plan/nonconformance.md, model/subjects/resource/inventory-item/material-lot.md, model/subjects/fulfillment/fulfillment/shipment.md, model/subjects/product/product/product.md]
objects-missing: ["recall"]
industries: [manufacturing]
model: product-recall.bpmn
tests: product-recall.feature
---

# Product Recall

## Purpose

A defect is reported in a batch. Quality investigates while the warehouse goes on shipping; when Quality decides on a recall it throws the signal "Product recall" for that product and batch only, so the shipping of that batch stops (the shipping of other batches goes on), and every unshipped order of the batch is held, also when the shipping had already finished.

## Business objects

What it acts on (the first, the one it is about):

- [Nonconformance](../../../model/subjects/quality/quality-plan/nonconformance.md)
- [Material Lot](../../../model/subjects/resource/inventory-item/material-lot.md)
- [Shipment](../../../model/subjects/fulfillment/fulfillment/shipment.md)
- [Product](../../../model/subjects/product/product/product.md)

Not in the canonical model yet: recall.

## Industry

[Manufacturing](../../../industry-patterns/manufacturing.md)

## Performers

- Quality
- Warehouse

## Steps

In the model ([product-recall.bpmn](product-recall.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Quality investigates | `Investigate` |
| Ship the pending orders | `Ship` |
| Hold the shipments | `Hold` |

## Scenarios

[product-recall.feature](product-recall.feature):

- No recall: the orders are shipped
- A recall: the signal stops the shipping and the batch is held
- Shipping finished before the recall: the batch is still held
- A recall stops the shipping of its own batch only
