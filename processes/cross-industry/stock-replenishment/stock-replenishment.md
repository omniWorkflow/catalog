---
type: workflow
title: "Stock Replenishment"
description: "A product below its reorder point is reordered: the quantity tops it up to the maximum, rounded to the supplier's pack size"
tags: ["inventory", "replenishment", "reorder point", "purchasing", "supply chain", "stock"]
category: "Operations"
objects: [model/subjects/resource/inventory-item/inventory-item.md, model/subjects/request/order/order.md, model/subjects/party/customer-account/supplier-account.md]
industries: [cross-industry]
model: stock-replenishment.bpmn
tests: stock-replenishment.feature
---

# Stock Replenishment

## Purpose

A product whose stock is below its reorder point is reordered (one case per product, started by the stock check): the quantity tops it up to the maximum, rounded to the supplier's pack size; an order worth over 10,000 is checked by the planner, whose quantity is rounded to whole packs and valued again; a supplier who does not confirm in two days is chased.

## Business objects

What it acts on (the first, the one it is about):

- [Inventory Item](../../../model/subjects/resource/inventory-item/inventory-item.md)
- [Order](../../../model/subjects/request/order/order.md)
- [Supplier Account](../../../model/subjects/party/customer-account/supplier-account.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Planner
- Supplier

## Steps

In the model ([stock-replenishment.bpmn](stock-replenishment.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Read the levels | `Levels` |
| How many | `Quantity` |
| Planner checks | `Planner` |
| Whole packs, valued again | `Revalue` |
| Order from the supplier | `Order` |
| Supplier confirms | `Confirm` |
| Chase the supplier | `SendChase` |

## Scenarios

[stock-replenishment.feature](stock-replenishment.feature):

- Enough
- Low: topped up in whole packs
- Costly: the planner trims it; the supplier is chased
- The planner's quantity is ordered in whole packs and valued again
