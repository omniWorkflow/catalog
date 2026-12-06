---
type: workflow
title: "Design"
description: "An engineering design is checked for complete requirements, developed and reviewed, then published"
tags: ["design", "requirements", "engineering", "drawings", "review", "release"]
category: "Engineering"
objects: [model/subjects/production/bill-of-material/product-specification.md, model/subjects/request/request/request.md, model/subjects/case/decision/approval.md]
objects-missing: ["design"]
industries: [professional-services]
model: design.bpmn
tests: design.feature
---

# Design

## Purpose

An engineering design is checked for complete requirements, developed and reviewed, then published; incomplete requests are returned for clarification.

## Business objects

What it acts on (the first, the one it is about):

- [Product Specification](../../../model/subjects/production/bill-of-material/product-specification.md)
- [Request](../../../model/subjects/request/request/request.md)
- [Approval](../../../model/subjects/case/decision/approval.md)

Not in the canonical model yet: design.

## Industry

[Professional Services](../../../industry-patterns/professional-services.md)

## Performers

- Designer
- EngineeringLead
- Requester

## Steps

In the model ([design.bpmn](design.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check requirements | `Requirements` |
| Develop design | `Develop` |
| Review design | `Review` |
| Publish design | `Publish` |
| Clarify requirements | `Clarify` |

## Scenarios

[design.feature](design.feature):

- Requirements complete
- Requirements incomplete
