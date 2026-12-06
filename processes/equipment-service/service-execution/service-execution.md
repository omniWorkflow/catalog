---
type: workflow
title: "Service Execution"
description: "A technician checks in, authorization is verified, the service is performed and captured, and the work order is closed"
tags: ["service execution", "field service", "work order", "technician", "completion"]
category: "Field Services"
industries: [equipment-service]
model: service-execution.bpmn
tests: service-execution.feature
---

# Service Execution

## Purpose

A technician checks in, authorization is verified, the service is performed and captured, and the work order is closed; unauthorized work is stopped.

## Industry

[Equipment Service](../../../industry-patterns/equipment-service.md)

## Performers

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

## Scenarios

[service-execution.feature](service-execution.feature):

- Authorized work completed
- Unauthorized work stopped
