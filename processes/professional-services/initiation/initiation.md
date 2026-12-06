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
---

# Initiation

## Purpose

Project initiation validates a proposed charter before kickoff; incomplete charters are returned for revision.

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

## Scenarios

[initiation.feature](initiation.feature):

- Charter accepted
- Charter needs revision
