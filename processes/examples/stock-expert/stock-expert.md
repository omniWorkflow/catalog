---
type: workflow
title: "stock-expert"
description: "An analyst makes a recommendation"
tags: ["investing", "recommendation", "clients", "multi-instance", "advice"]
category: "Examples"
objects: [model/subjects/document/evidence/communication.md, model/subjects/party/party/customer.md]
objects-missing: ["recommendation"]
industries: [examples]
model: stock-expert.bpmn
tests: stock-expert.feature
---

# stock-expert

## Purpose

An analyst makes a recommendation; the clients it concerns are found, and it is sent to each of them (a multi-instance send task: one send per client).

## Business objects

What it acts on (the first, the one it is about):

- [Communication](../../../model/subjects/document/evidence/communication.md)
- [Customer](../../../model/subjects/party/party/customer.md)

Not in the canonical model yet: recommendation.

## Industry

An OWF teaching example: no industry.

## Steps

In the model ([stock-expert.bpmn](stock-expert.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Make Recommendation | `UserTask_0939hwm` |
| Get Clients | `Task_1r34cck` |
| Send  Recommendation | `Task_15yv3hk` |

## Scenarios

[stock-expert.feature](stock-expert.feature):

- Sent to each client
