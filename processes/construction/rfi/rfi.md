---
type: workflow
title: "RFI"
description: "A construction request for information is checked for completeness, drafted and approved when complete, or returned to the requester for clarification."
tags: ["RFI", "request for information", "construction", "response", "clarification"]
category: "Construction"
industries: [construction]
model: rfi.bpmn
tests: rfi.feature
---

# RFI

## Purpose

A construction request for information is checked for completeness, drafted and approved when complete, or returned to the requester for clarification.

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
