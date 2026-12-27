---
type: workflow
title: "Dispatch"
description: "A field service request is matched to a technician, confirmed, and sent to the customer, or queued when no technician is available."
tags: ["technician dispatch", "field service", "assignment", "scheduling", "customer"]
category: "Field Services"
objects: [model/subjects/work/work-effort/work-order.md, model/subjects/work/work-effort/assignment.md, model/subjects/request/request/service-request.md, model/subjects/workforce/worker/worker.md]
industries: [equipment-service]
model: dispatch.bpmn
tests: dispatch.feature
---

# Dispatch

## Purpose

A field service request is matched to a technician, confirmed, and sent to the customer, or queued when no technician is available.

## Business objects

What it acts on (the first, the one it is about):

- [Work Order](../../../model/subjects/work/work-effort/work-order.md)
- [Assignment](../../../model/subjects/work/work-effort/assignment.md)
- [Service Request](../../../model/subjects/request/request/service-request.md)
- [Worker](../../../model/subjects/workforce/worker/worker.md)

## Industry

[Equipment Service](../../../industry-patterns/equipment-service.md)

## Performers

- System
- Dispatcher

## Steps

In the model ([dispatch.bpmn](dispatch.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Find technician | `Find` |
| Confirm assignment | `Confirm` |
| Notify customer | `Notify` |
| Queue service request | `Queue` |

## Scenarios

[dispatch.feature](dispatch.feature):

- Technician assigned
- No technician available
