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
audit-accepted: ["M5 Resubmit: the project team decides each round (Resubmit, ReworkResubmit) to resubmit the corrected or reworked deliverable for validation and client review, or to withdraw it, which ends the case; the client decides each review"]
---

# Deliverable Acceptance

## Purpose

A project deliverable is validated, reviewed by the client, and closed when accepted. A deliverable that fails validation is corrected, and one the client rejects is reworked; the project team then resubmits it, and it is validated and reviewed by the client again, or withdraws it, which ends the case as needing correction or rework.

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
| Resubmitted? (after correction) | `Resubmit` |
| Rework deliverable | `Rework` |
| Resubmitted? (after rework) | `ReworkResubmit` |

## Scenarios

[deliverable-acceptance.feature](deliverable-acceptance.feature):

- Validated and accepted
- Validation failed; corrected, validated again and accepted
- Validation failed; the project team withdraws the deliverable
- Client requests rework; reworked, validated and reviewed again
- Client requests rework; the project team withdraws the deliverable
