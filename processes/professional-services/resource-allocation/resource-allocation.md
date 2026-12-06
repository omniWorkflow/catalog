---
type: workflow
title: "Resource Allocation"
description: "Project resource allocation checks capacity, confirms available assignments, or escalates a shortage for resolution."
tags: ["resource allocation", "project management", "staffing", "capacity", "assignment"]
category: "Project Management"
objects: [model/subjects/resource/resource/resource.md, model/subjects/resource/resource/availability.md, model/subjects/scheduling/demand/demand.md, model/subjects/scheduling/demand/requirement.md, model/subjects/scheduling/reservation/reservation.md, model/subjects/work/work-effort/assignment.md]
industries: [professional-services]
model: resource-allocation.bpmn
tests: resource-allocation.feature
---

# Resource Allocation

## Purpose

Project resource allocation checks capacity, confirms available assignments, or escalates a shortage for resolution.

## Business objects

What it acts on (the first, the one it is about):

- [Resource](../../../model/subjects/resource/resource/resource.md)
- [Availability](../../../model/subjects/resource/resource/availability.md)
- [Demand](../../../model/subjects/scheduling/demand/demand.md)
- [Requirement](../../../model/subjects/scheduling/demand/requirement.md)
- [Reservation](../../../model/subjects/scheduling/reservation/reservation.md)
- [Assignment](../../../model/subjects/work/work-effort/assignment.md)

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
