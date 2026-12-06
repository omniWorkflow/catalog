---
type: workflow
title: "Order Fulfilment"
description: "A paid order is allocated to the nearest warehouse with stock (split across two when none has it all), picked, packed and handed to the carrier"
tags: ["fulfilment", "picking", "packing", "shipping", "warehouse", "e-commerce"]
category: "Operations"
industries: [e-commerce]
model: order-fulfilment.bpmn
tests: order-fulfilment.feature
---

# Order Fulfilment

## Purpose

A paid order is allocated to the nearest warehouse with stock (split across two when none has it all), picked, packed and handed to the carrier; a pick that finds an item missing or damaged goes back to allocation.

## Industry

[E Commerce](../../../industry-patterns/e-commerce.md)

## Performers

- System
- Picker
- Packer

## Steps

In the model ([order-fulfilment.bpmn](order-fulfilment.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Allocate to a warehouse | `Allocate` |
| Split the shipment | `SplitShip` |
| Pick | `Pick` |
| Release the allocation | `Release` |
| Pack | `Pack` |
| Book the carrier | `Carrier` |
| Send tracking | `Tell` |

## Scenarios

[order-fulfilment.feature](order-fulfilment.feature):

- One warehouse, picked first time
- Split across two; a damaged item sends it back to allocation
