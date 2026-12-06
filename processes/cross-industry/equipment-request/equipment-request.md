---
type: workflow
title: "Equipment Request"
description: "An employee asks for a laptop, monitor or phone: one in stock is issued from stock, otherwise bought (a manager approves anything over 1,500)"
tags: ["IT equipment", "laptop", "asset management", "procurement", "approval", "provisioning"]
category: "IT"
objects: [model/subjects/request/request/request.md, model/subjects/resource/equipment-model/equipment.md, model/subjects/resource/inventory-item/inventory-item.md, model/subjects/request/order/order.md]
industries: [cross-industry]
model: equipment-request.bpmn
tests: equipment-request.feature
---

# Equipment Request

## Purpose

An employee asks for a laptop, monitor or phone: one in stock is issued from stock, otherwise bought (a manager approves anything over 1,500); it is set up, delivered, and recorded against the employee.

## Business objects

What it acts on (the first, the one it is about):

- [Request](../../../model/subjects/request/request/request.md)
- [Equipment](../../../model/subjects/resource/equipment-model/equipment.md)
- [Inventory Item](../../../model/subjects/resource/inventory-item/inventory-item.md)
- [Order](../../../model/subjects/request/order/order.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Manager
- ITSupport

## Steps

In the model ([equipment-request.bpmn](equipment-request.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check stock | `Stock` |
| Manager approves the purchase | `Manager` |
| Order it | `Buy` |
| Receive it | `Arrive` |
| Set it up | `Setup` |
| Record the asset | `Record` |

## Scenarios

[equipment-request.feature](equipment-request.feature):

- From stock
- A cheap phone, bought without approval
- An expensive laptop, approved
- An expensive laptop, declined
