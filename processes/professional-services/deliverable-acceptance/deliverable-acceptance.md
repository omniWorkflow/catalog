---
type: workflow
title: "Deliverable Acceptance"
description: "A project deliverable is validated, reviewed by the client, and closed when accepted"
tags: ["deliverable acceptance", "project management", "quality", "client review", "sign-off"]
category: "Project Management"
objects: [model/subjects/work/project/deliverable.md, model/subjects/case/decision/approval.md, model/subjects/work/project/project.md]
industries: [professional-services]
model: deliverable-acceptance.bpmn
tests: deliverable-acceptance.feature
---

# Deliverable Acceptance

## Purpose

A project deliverable is validated, reviewed by the client, and closed when accepted; failed validation or client rejection routes it for correction.

## Business objects

What it acts on (the first, the one it is about):

- [Deliverable](../../../model/subjects/work/project/deliverable.md)
- [Approval](../../../model/subjects/case/decision/approval.md)
- [Project](../../../model/subjects/work/project/project.md)

## Industry

[Professional Services](../../../industry-patterns/professional-services.md)

## Performers

- Client
- ProjectTeam

## Steps

In the model ([deliverable-acceptance.bpmn](deliverable-acceptance.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Validate deliverable | `Validate` |
| Review deliverable | `Review` |
| Close deliverable | `Close` |
| Correct deliverable | `Correct` |
| Rework deliverable | `Rework` |

## Scenarios

[deliverable-acceptance.feature](deliverable-acceptance.feature):

- Validated and accepted
- Validation failed
- Client requests rework
