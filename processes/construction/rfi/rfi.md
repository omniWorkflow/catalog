---
type: workflow
title: "RFI"
description: "A construction request for information is checked for completeness, drafted and approved when complete, or returned to the requester for clarification."
tags: ["RFI", "request for information", "construction", "response", "clarification"]
category: "Construction"
objects: [model/subjects/request/request/request.md, model/subjects/work/project/project.md, model/subjects/document/evidence/communication.md]
industries: [construction]
model: rfi.bpmn
tests: rfi.feature
audit-accepted: ["M6 Clarify: the business asks the requester to clarify and ends the case; a clarified request is submitted again as a new RFI and goes through the completeness check from the start (rfi.txt)"]
---

# RFI

## Purpose

A construction request for information is checked for completeness, drafted and approved when complete, or returned to the requester for clarification; a clarified request is submitted again as a new RFI.

## Business objects

What it acts on (the first, the one it is about):

- [Request](../../../model/subjects/request/request/request.md)
- [Project](../../../model/subjects/work/project/project.md)
- [Communication](../../../model/subjects/document/evidence/communication.md)

## Industry

Construction: no industry pattern yet (`industry-patterns/construction.md`).

## Performers

- ProjectEngineer
- ProjectManager

## Steps

In the model ([rfi.bpmn](rfi.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check RFI completeness | `Check` |
| Draft RFI response | `Draft` |
| Approve RFI response | `Approve` |
| Publish RFI response | `Publish` |
| Request clarification | `Clarify` |

## Scenarios

[rfi.feature](rfi.feature):

- Complete RFI answered
- Incomplete RFI
