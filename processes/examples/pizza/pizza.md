---
type: workflow
title: "pizza"
description: "Pizza is ordered, then whichever comes first (an event-based gateway): the pizza, which is eaten, or 60 minutes."
tags: ["pizza", "ordering", "event-based gateway", "timer", "messages", "BPMN basics"]
category: "Examples"
objects: [model/subjects/request/order/order.md, model/subjects/fulfillment/fulfillment/delivery.md]
industries: [examples]
model: pizza.bpmn
tests: pizza.feature
---

# pizza

## Purpose

Pizza is ordered, then whichever comes first (an event-based gateway): the pizza, which is eaten, or 60 minutes. Late, the customer complains and waits again; late a second time (the process notes the complaint itself), the order is cancelled.

## Business objects

What it acts on (the first, the one it is about):

- [Order](../../../model/subjects/request/order/order.md)
- [Delivery](../../../model/subjects/fulfillment/fulfillment/delivery.md)

## Industry

An OWF teaching example: no industry.

## Steps

In the model ([pizza.bpmn](pizza.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Eat Pizza | `UserTask_1vpwzij` |
| Cancel Order | `UserTask_0tbkcy7` |
| Complain | `UserTask_0cjk8va` |
| Order Pizza | `UserTask_1mku3j2` |
| Note the complaint | `NoteComplaint` |

## Scenarios

[pizza.feature](pizza.feature):

- The pizza comes in time and is eaten
- Late: a complaint, then the pizza
- Late twice: the order is cancelled
- Late twice, the complaint made with no answer recorded: still cancelled
