---
type: workflow
title: "Design Change"
description: "An engineering design change is assessed for impact"
tags: ["design change", "impact", "engineering", "approval", "revision", "baseline"]
category: "Engineering"
objects: [model/subjects/production/bill-of-material/engineering-change.md, model/subjects/production/bill-of-material/product-specification.md, model/subjects/case/decision/approval.md]
industries: [professional-services]
model: design-change.bpmn
tests: design-change.feature
---

# Design Change

## Purpose

An engineering design change is assessed for impact; high-impact changes require approval while low-impact changes are applied directly, and rejected changes are recorded.

## Business objects

What it acts on (the first, the one it is about):

- [Engineering Change](../../../model/subjects/production/bill-of-material/engineering-change.md)
- [Product Specification](../../../model/subjects/production/bill-of-material/product-specification.md)
- [Approval](../../../model/subjects/case/decision/approval.md)

## Industry

[Professional Services](../../../industry-patterns/professional-services.md)

## Performers

- EngineeringLead

## Steps

In the model ([design-change.bpmn](design-change.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Assess change impact | `Impact` |
| Approve design change | `Approve` |
| Update design baseline | `Update` |

## Scenarios

[design-change.feature](design-change.feature):

- High-impact change approved
- High-impact change rejected
- Low-impact change
