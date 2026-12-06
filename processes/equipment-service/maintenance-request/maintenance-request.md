---
type: workflow
title: "Maintenance Request"
description: "A fault on equipment is reported and prioritised: a safety fault takes the machine out of service at once"
tags: ["maintenance", "repair", "equipment", "work order", "safety", "facilities"]
category: "Operations"
objects: [model/subjects/request/request/service-request.md, model/subjects/resource/equipment-model/equipment.md, model/subjects/work/work-effort/work-order.md, model/subjects/resource/inventory-item/inventory-item.md]
industries: [equipment-service]
model: maintenance-request.bpmn
tests: maintenance-request.feature
---

# Maintenance Request

## Purpose

A fault on equipment is reported and prioritised: a safety fault takes the machine out of service at once; a technician is assigned, orders parts when needed, repairs it, and the requester confirms; an urgent one not started in four hours is escalated.

## Business objects

What it acts on (the first, the one it is about):

- [Service Request](../../../model/subjects/request/request/service-request.md)
- [Equipment](../../../model/subjects/resource/equipment-model/equipment.md)
- [Work Order](../../../model/subjects/work/work-effort/work-order.md)
- [Inventory Item](../../../model/subjects/resource/inventory-item/inventory-item.md)

## Industry

[Equipment Service](../../../industry-patterns/equipment-service.md)

## Performers

- System
- Technician
- Stores
- Requester

## Steps

In the model ([maintenance-request.bpmn](maintenance-request.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Take out of service | `Lockout` |
| Assign a technician | `Assign` |
| Diagnose | `Diagnose` |
| Escalate to the supervisor | `Escalate` |
| Order parts | `OrderParts` |
| Parts arrive | `PartsIn` |
| Repair | `Repair` |
| Requester confirms | `Confirm` |
| Return to service | `BackIn` |

## Scenarios

[maintenance-request.feature](maintenance-request.feature):

- Routine, no parts, fixed
- Safety: locked out, escalated while waiting, parts ordered, fixed on the second go
- Routine and slow: not escalated
