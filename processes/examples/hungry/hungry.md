---
type: workflow
title: "hungry"
description: "Hunger is noticed: a recipe is chosen, a salad prepared, then the pasta or the steak cooked, as the recipe says (an exclusive gateway and its merge), and the meal eaten."
tags: ["tutorial", "decision", "gateway", "cooking", "BPMN basics"]
category: "Examples"
objects: [model/subjects/request/order/order.md]
industries: [examples]
model: hungry.bpmn
tests: hungry.feature
---

# hungry

## Purpose

Hunger is noticed: a recipe is chosen, a salad prepared, then the pasta or the steak cooked, as the recipe says (an exclusive gateway and its merge), and the meal eaten. A recipe that is neither pasta nor steak is not on the menu: nothing is cooked (the gateway's default way).

## Business objects

What it acts on (the first, the one it is about):

- [Order](../../../model/subjects/request/order/order.md)

## Industry

An OWF teaching example: no industry.

## Steps

In the model ([hungry.bpmn](hungry.bpmn)), each with its description there:

| Step | Element |
|---|---|
| choose recipe | `UserTask_1a8i191` |
| prepare salad | `UserTask_1llznb6` |
| cook steak | `UserTask_1i66bqg` |
| cook pasta | `UserTask_07iqy0c` |
| eat meal | `UserTask_0imlyu7` |

## Scenarios

[hungry.feature](hungry.feature):

- Pasta
- Steak
- A dish not on the menu: nothing is cooked
