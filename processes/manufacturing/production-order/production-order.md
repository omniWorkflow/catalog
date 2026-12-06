---
type: workflow
title: "Production Order"
description: "A production order is released when its materials are available (else the planner reschedules it), run through setup and production, its output counted against the plan (a yield under 95% is investigated), and closed into finished stock."
tags: ["manufacturing", "production", "materials", "yield", "shop floor", "MRP"]
category: "Operations"
industries: [manufacturing]
model: production-order.bpmn
tests: production-order.feature
---

# Production Order

## Purpose

A production order is released when its materials are available (else the planner reschedules it), run through setup and production, its output counted against the plan (a yield under 95% is investigated), and closed into finished stock.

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
