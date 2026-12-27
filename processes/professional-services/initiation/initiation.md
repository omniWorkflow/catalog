---
type: workflow
title: "Initiation"
description: "Project initiation validates a proposed charter before kickoff"
tags: ["project initiation", "charter", "kickoff", "governance", "scope"]
category: "Project Management"
objects: [model/subjects/work/project/project.md, model/subjects/agreement/agreement/agreement.md, model/subjects/case/decision/approval.md]
industries: [professional-services]
model: initiation.bpmn
tests: initiation.feature
audit-accepted: ["M5 Resubmit: the project manager decides each round, resubmitting the revised charter for validation or withdrawing it, which ends the case"]
---

# Initiation

## Purpose

Project initiation validates a proposed charter before kickoff. No project kicks off without a valid charter: an incomplete charter goes back to the project manager, who revises it and resubmits it, and it is validated again, or withdraws it, and the project does not start.

## Business objects

What it acts on (the first, the one it is about):

- [Project](../../../model/subjects/work/project/project.md)
- [Agreement](../../../model/subjects/agreement/agreement/agreement.md)
- [Approval](../../../model/subjects/case/decision/approval.md)

## Industry

[Professional Services](../../../industry-patterns/professional-services.md)

## Performers

- ProjectManager

## Steps

In the model ([initiation.bpmn](initiation.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Prepare project charter | `Charter` |
| Validate project charter | `Validate` |
| Run project kickoff | `Kickoff` |
| Revise project charter | `Revise` |
| Resubmit? | `Resubmit` |

## Scenarios

[initiation.feature](initiation.feature):

- Charter accepted
- Charter revised, validated again and kicked off
- Charter needs revision and is withdrawn
