---
type: workflow
title: "Change Request"
description: "A change to a live system is classed by risk: a standard change goes straight to the schedule, a normal one to the change board, an emergency one to the on-call manager"
tags: ["change management", "ITIL", "CAB", "deployment", "rollback", "IT operations"]
category: "IT"
objects: [model/subjects/request/order/change-request.md, model/subjects/information/system/system.md, model/subjects/case/decision/approval.md, model/subjects/work/work-effort/work-effort.md]
industries: [cross-industry]
model: change-request.bpmn
tests: change-request.feature
---

# Change Request

## Purpose

A change to a live system is classed by risk: a standard change goes straight to the schedule, a normal one to the change board, an emergency one to the on-call manager; it is deployed, verified and, when verification fails, rolled back.

## Business objects

What it acts on (the first, the one it is about):

- [Change Request](../../../model/subjects/request/order/change-request.md)
- [System](../../../model/subjects/information/system/system.md)
- [Approval](../../../model/subjects/case/decision/approval.md)
- [Work Effort](../../../model/subjects/work/work-effort/work-effort.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Change Board
- On Call Manager
- Engineer

## Steps

In the model ([change-request.bpmn](change-request.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Change board reviews | `Board` |
| On-call manager approves | `OnCall` |
| Book a window | `Schedule` |
| Deploy | `Deploy` |
| Run the checks | `Verify` |
| Roll back | `Rollback` |
| Close the change | `Close` |

## Scenarios

[change-request.feature](change-request.feature):

- A standard change, no board
- A normal change refused by the board
- An emergency change fails its checks and is rolled back
