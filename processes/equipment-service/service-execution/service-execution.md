---
type: workflow
title: "Service Execution"
description: "A technician checks in, authorization is verified, the service is performed and captured, and the work order is closed"
tags: ["service execution", "field service", "work order", "technician", "completion"]
category: "Field Services"
objects: [model/subjects/work/work-effort/work-order.md, model/subjects/work/service-event/service-event.md, model/subjects/resource/equipment-model/equipment.md, model/subjects/finance/invoice/charge.md]
industries: [equipment-service]
model: service-execution.bpmn
tests: service-execution.feature
---

# Service Execution

## Purpose

A technician checks in, authorization is verified, the service is performed and captured, and the work order is closed; unauthorized work is stopped and the technician told.

## Business objects

What it acts on (the first, the one it is about):

- [Work Order](../../../model/subjects/work/work-effort/work-order.md)
- [Service Event](../../../model/subjects/work/service-event/service-event.md)
- [Equipment](../../../model/subjects/resource/equipment-model/equipment.md)
- [Charge](../../../model/subjects/finance/invoice/charge.md)

## Industry

[Equipment Service](../../../industry-patterns/equipment-service.md)

## Performers

- System
- Technician

## Steps

In the model ([service-execution.bpmn](service-execution.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check in at site | `CheckIn` |
| Authorize work | `Authorize` |
| Perform service | `Perform` |
| Capture completion | `Capture` |
| Close work order | `Close` |
| Tell the technician to stop | `TellStopped` |

## Scenarios

[service-execution.feature](service-execution.feature):

- Authorized work completed
- Unauthorized work stopped, and the technician told
