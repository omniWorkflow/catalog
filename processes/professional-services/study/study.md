---
type: workflow
title: "Study"
description: "An engineering study validates its plan before execution, then evaluates findings"
tags: ["engineering study", "analysis", "plan", "findings", "investigation"]
category: "Engineering"
objects: [model/subjects/work/work-effort/work-effort.md, model/subjects/work/work-effort/outcome.md]
objects-missing: ["study"]
industries: [professional-services]
model: study.bpmn
tests: study.feature
---

# Study

## Purpose

An engineering study validates its plan before execution, then evaluates findings; an invalid plan is returned for revision.

## Business objects

What it acts on (the first, the one it is about):

- [Work Effort](../../../model/subjects/work/work-effort/work-effort.md)
- [Outcome](../../../model/subjects/work/work-effort/outcome.md)

Not in the canonical model yet: study.

## Industry

[Professional Services](../../../industry-patterns/professional-services.md)

## Performers

- Engineer
- EngineeringLead

## Steps

In the model ([study.bpmn](study.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Define study plan | `Plan` |
| Validate study plan | `Validate` |
| Execute study | `Execute` |
| Evaluate findings | `Evaluate` |
| Revise study plan | `Revise` |

## Scenarios

[study.feature](study.feature):

- Study plan valid
- Study plan needs revision
