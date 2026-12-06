---
type: workflow
title: "buy-used-car"
description: "A used car is bought"
tags: ["inspection", "repair", "decision", "tutorial", "cars"]
category: "Examples"
objects: [model/subjects/product/product/product.md, model/subjects/request/order/order.md]
industries: [examples]
model: buy-used-car.bpmn
tests: buy-used-car.feature
---

# buy-used-car

## Purpose

A used car is bought; then it is repaired, cleaned, both at once, or neither, as it needs (an inclusive gateway: every branch whose condition holds), and when that is done it is driven.

## Business objects

What it acts on (the first, the one it is about):

- [Product](../../../model/subjects/product/product/product.md)
- [Order](../../../model/subjects/request/order/order.md)

## Industry

An OWF teaching example: no industry.

## Steps

In the model ([buy-used-car.bpmn](buy-used-car.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Buy Car | `UserTask_1o1bvub` |
| Drive Car | `UserTask_1e3pqng` |
| Clean Car | `UserTask_1t1hj1l` |
| Repair Car | `UserTask_1pik6jk` |

## Scenarios

[buy-used-car.feature](buy-used-car.feature):

- Needs both: repaired and cleaned, then driven
- Needs cleaning only
- Nothing needed: driven at once
