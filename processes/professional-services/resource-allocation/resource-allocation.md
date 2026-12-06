---
type: workflow
title: "Resource Allocation"
description: "Project resource allocation checks capacity, confirms available assignments, or escalates a shortage for resolution."
tags: ["resource allocation", "project management", "staffing", "capacity", "assignment"]
category: "Project Management"
industries: [professional-services]
model: resource-allocation.bpmn
tests: resource-allocation.feature
---

# Resource Allocation

## Purpose

Project resource allocation checks capacity, confirms available assignments, or escalates a shortage for resolution.

## Industry

[Professional Services](../../../industry-patterns/professional-services.md)

## Performers

- ProjectManager
- PortfolioManager

## Steps

In the model ([resource-allocation.bpmn](resource-allocation.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Find available resources | `Find` |
| Confirm allocation | `Confirm` |
| Reserve resources | `Reserve` |
| Escalate resource shortage | `Escalate` |

## Scenarios

[resource-allocation.feature](resource-allocation.feature):

- Capacity available
- Capacity unavailable
