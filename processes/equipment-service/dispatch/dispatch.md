---
type: workflow
title: "Dispatch"
description: "A field service request is matched to a technician, confirmed, and sent to the customer, or queued when no technician is available."
tags: ["technician dispatch", "field service", "assignment", "scheduling", "customer"]
category: "Field Services"
industries: [equipment-service]
model: dispatch.bpmn
tests: dispatch.feature
---

# Dispatch

## Purpose

A field service request is matched to a technician, confirmed, and sent to the customer, or queued when no technician is available.

## Industry

[Equipment Service](../../../industry-patterns/equipment-service.md)

## Performers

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
