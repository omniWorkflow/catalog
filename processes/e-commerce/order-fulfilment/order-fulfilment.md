---
type: workflow
title: "Order Fulfilment"
description: "A paid order is allocated to the nearest warehouse with stock (split into one shipment per warehouse when none has it all), picked, packed and handed to the carrier"
tags: ["fulfilment", "picking", "packing", "shipping", "warehouse", "e-commerce"]
category: "Operations"
objects: [model/subjects/fulfillment/fulfillment/fulfillment-order.md, model/subjects/fulfillment/fulfillment/shipment.md, model/subjects/fulfillment/fulfillment/package.md, model/subjects/request/order/order.md, model/subjects/resource/inventory-item/inventory-item.md]
industries: [e-commerce]
model: order-fulfilment.bpmn
tests: order-fulfilment.feature
---

# Order Fulfilment

## Purpose

A paid order is allocated to the nearest warehouse with stock (split into one shipment per warehouse when none has it all), picked, packed and handed to the carrier; a pick that finds an item missing or damaged goes back to allocation, and after the third failed pick the order is referred to customer service.

## Business objects

What it acts on (the first, the one it is about):

- [Fulfillment Order](../../../model/subjects/fulfillment/fulfillment/fulfillment-order.md)
- [Shipment](../../../model/subjects/fulfillment/fulfillment/shipment.md)
- [Package](../../../model/subjects/fulfillment/fulfillment/package.md)
- [Order](../../../model/subjects/request/order/order.md)
- [Inventory Item](../../../model/subjects/resource/inventory-item/inventory-item.md)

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
| Count the failed pick | `CountFailed` |
| Release the allocation | `Release` |
| Refer to customer service | `Refer` |
| Pack | `Pack` |
| Book the carrier | `Carrier` |
| Send tracking | `Tell` |

## Scenarios

[order-fulfilment.feature](order-fulfilment.feature):

- One warehouse, picked first time
- Split across two; a damaged item sends it back to allocation
- Three failed picks: referred to customer service
