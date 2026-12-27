---
type: workflow
title: "help-desk"
description: "A customer reports a problem"
tags: ["helpdesk", "support", "escalation", "advanced support", "case resolution", "customer service"]
category: "Examples"
objects: [model/subjects/case/case/case.md, model/subjects/document/evidence/communication.md]
industries: [examples]
model: help-desk.bpmn
tests: help-desk.feature
audit-accepted: ["M5 UserTask_1hdv3ao: the customer decides each round whether the problem is resolved, and the case is only closed when they agree it is (as many rounds as it takes, the business rule)"]
---

# help-desk

## Purpose

A customer reports a problem; it is analysed and resolved by general support, or escalated to advanced support to analyse and resolve. The customer is told of the resolution and verifies it: confirmed resolved, the case is closed; otherwise it is analysed again.

## Business objects

What it acts on (the first, the one it is about):

- [Case](../../../model/subjects/case/case/case.md)
- [Communication](../../../model/subjects/document/evidence/communication.md)

## Industry

An OWF teaching example: no industry.

## Steps

In the model ([help-desk.bpmn](help-desk.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Close Case | `UserTask_1mqe5zj` |
| Verify the Case | `UserTask_1b732dx` |
| Resolution by General Support | `UserTask_1z04rjf` |
| Analyse by Advanced Support | `UserTask_1onatrv` |
| Analyse Case | `UserTask_0h2n8wu` |
| Notify Customer of Resolution | `ServiceTask_19xgcrf` |
| Report Problem | `UserTask_0uueqcd` |
| Resolution by Advanced Support | `UserTask_1hdv3ao` |

## Scenarios

[help-desk.feature](help-desk.feature):

- Resolved by general support, verified, closed
- Escalated, not resolved the first time, then resolved
- The customer does not confirm the resolution: the case is not closed
