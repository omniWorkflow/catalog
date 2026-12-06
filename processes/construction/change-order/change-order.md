---
type: workflow
title: "Change Order"
description: "A construction change order estimates impact, routes high-value changes for approval, and updates the project baseline when authorized."
tags: ["change order", "construction", "cost", "approval", "baseline", "scope"]
category: "Construction"
industries: [construction]
model: change-order.bpmn
tests: change-order.feature
---

# Change Order

## Purpose

A construction change order estimates impact, routes high-value changes for approval, and updates the project baseline when authorized.

## Industry

Construction: no industry pattern yet (`industry-patterns/construction.md`).

## Performers

- ProjectManager

## Steps

In the model ([change-order.bpmn](change-order.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Estimate change impact | `Estimate` |
| Approve change order | `Approve` |
| Authorize change order | `Authorize` |
| Update project baseline | `Update` |

## Scenarios

[change-order.feature](change-order.feature):

- High-value change approved
- High-value change rejected
- Low-value change
