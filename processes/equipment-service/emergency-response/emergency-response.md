---
type: workflow
title: "Emergency Response"
description: "An emergency is classified, critical incidents page the on-call team and coordinate recovery, while noncritical incidents follow standard support routing."
tags: ["emergency response", "incident", "field service", "critical", "recovery"]
category: "Field Services"
industries: [equipment-service]
model: emergency-response.bpmn
tests: emergency-response.feature
---

# Emergency Response

## Purpose

An emergency is classified, critical incidents page the on-call team and coordinate recovery, while noncritical incidents follow standard support routing.

## Industry

[Equipment Service](../../../industry-patterns/equipment-service.md)

## Performers

- IncidentCommander
- ServiceDesk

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
