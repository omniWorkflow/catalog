---
type: workflow
title: "Production Order"
description: "A production order is released when its materials are available (else the planner reschedules it), run through setup and production, its output counted against the plan (a yield under 95%, or none recorded, is investigated), and closed into finished stock."
tags: ["manufacturing", "production", "materials", "yield", "shop floor", "MRP"]
category: "Operations"
objects: [model/subjects/production/manufacturing-order/manufacturing-order.md, model/subjects/production/production-run/production-run.md, model/subjects/production/production-run/production-output.md, model/subjects/production/manufacturing-order/material-requirement.md, model/subjects/resource/inventory-item/inventory-item.md]
industries: [manufacturing]
model: production-order.bpmn
tests: production-order.feature
audit-accepted: ["M5 Cancel: the planner decides each round (Reschedule), rescheduling the order for another materials check or cancelling it, which ends the case"]
---

# Production Order

## Purpose

A production order is released when its materials are available (else the planner reschedules it), run through setup and production, its output counted against the plan (a yield under 95%, or none recorded, is investigated), and closed into finished stock.

## Business objects

What it acts on (the first, the one it is about):

- [Manufacturing Order](../../../model/subjects/production/manufacturing-order/manufacturing-order.md)
- [Production Run](../../../model/subjects/production/production-run/production-run.md)
- [Production Output](../../../model/subjects/production/production-run/production-output.md)
- [Material Requirement](../../../model/subjects/production/manufacturing-order/material-requirement.md)
- [Inventory Item](../../../model/subjects/resource/inventory-item/inventory-item.md)

## Industry

[Manufacturing](../../../industry-patterns/manufacturing.md)

## Performers

- System
- Planner
- Operator
- Process Engineer

## Steps

In the model ([production-order.bpmn](production-order.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check materials | `Materials` |
| Reschedule | `Reschedule` |
| Set up the line | `Setup` |
| Run production | `Run` |
| Yield | `Yield` |
| Investigate the yield | `Investigate` |
| Close into stock | `Close` |

## Scenarios

[production-order.feature](production-order.feature):

- Materials ready, a good run
- Short of materials, rescheduled; a poor yield investigated
- Short, cancelled
- No good output recorded: the run is investigated, not closed as a good yield
