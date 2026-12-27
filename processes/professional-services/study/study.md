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
audit-accepted: ["M5 Resubmit: the engineer decides each round, resubmitting the revised plan for validation or withdrawing it, which ends the case"]
---

# Study

## Purpose

An engineering study validates its plan before execution, then evaluates findings. No study is carried out on a plan that has not passed validation: an invalid plan goes back to the engineer, who revises it and resubmits it, and it is validated again, or withdraws it, and the study does not go ahead.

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
| Resubmit? | `Resubmit` |

## Scenarios

[study.feature](study.feature):

- Study plan valid
- Study plan revised, validated again and carried out
- Study plan needs revision and is withdrawn
