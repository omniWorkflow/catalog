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
audit-accepted: ["M5 Working: the requester decides each round, and the business wants the job open until the requester confirms the equipment works (each round is a new repair by the technician)"]
---

# Maintenance Request

## Purpose

A fault on equipment is reported and prioritised: a safety fault takes the machine out of service at once; a technician is assigned and diagnoses it, parts are ordered when needed and Stores confirms they are in, the technician repairs it until the requester confirms it works, and it is returned to service; a safety or urgent fault not diagnosed within four hours is escalated to the maintenance supervisor while the work carries on.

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
- Urgent and slow: the supervisor alerted, the work carries on
