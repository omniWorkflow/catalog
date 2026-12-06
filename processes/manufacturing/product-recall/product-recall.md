---
type: workflow
title: "Product Recall"
description: "A defect is reported in a batch."
tags: ["product recall", "quality", "defect", "warehouse", "shipping hold", "signal"]
category: "Operations"
industries: [manufacturing]
model: product-recall.bpmn
tests: product-recall.feature
---

# Product Recall

## Purpose

A defect is reported in a batch. Quality investigates while the warehouse goes on shipping; when Quality decides on a recall it broadcasts the signal "Product recall", and the shipping waiting for it stops and the shipments are held.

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
