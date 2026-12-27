---
type: workflow
title: "Emergency Response"
description: "An emergency is classified, critical incidents (and any the classification cannot decide) page the on-call team and coordinate recovery, while noncritical incidents follow standard support routing."
tags: ["emergency response", "incident", "field service", "critical", "recovery"]
category: "Field Services"
objects: [model/subjects/case/case/incident.md, model/subjects/work/work-effort/work-order.md, model/subjects/work/work-effort/assignment.md, model/subjects/location/site/site.md]
industries: [equipment-service]
model: emergency-response.bpmn
tests: emergency-response.feature
---

# Emergency Response

## Purpose

An emergency is classified, critical incidents (and any the classification cannot decide) page the on-call team and coordinate recovery, while noncritical incidents follow standard support routing.

## Business objects

What it acts on (the first, the one it is about):

- [Incident](../../../model/subjects/case/case/incident.md)
- [Work Order](../../../model/subjects/work/work-effort/work-order.md)
- [Assignment](../../../model/subjects/work/work-effort/assignment.md)
- [Site](../../../model/subjects/location/site/site.md)

## Industry

[Equipment Service](../../../industry-patterns/equipment-service.md)

## Performers

- System
- Incident Commander
- Service Desk

## Steps

In the model ([emergency-response.bpmn](emergency-response.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Classify incident | `Classify` |
| Page on-call team | `Page` |
| Coordinate emergency response | `Coordinate` |
| Confirm recovery | `Recover` |
| Close emergency incident | `Close` |
| Route to standard support | `Standard` |

## Scenarios

[emergency-response.feature](emergency-response.feature):

- Critical incident resolved
- Noncritical incident routed
- The classification gives no answer: handled as critical
