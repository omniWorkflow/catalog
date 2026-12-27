---
type: workflow
title: "Customer Message Routing"
description: "An AI reads an incoming message and names its topic with a confidence"
tags: ["AI", "classification", "routing", "triage", "customer service", "email"]
category: "AI"
objects: [model/subjects/document/evidence/communication.md, model/subjects/case/case/case.md, model/subjects/party/party/customer.md]
industries: [cross-industry]
model: customer-message-routing.bpmn
tests: customer-message-routing.feature
---

# Customer Message Routing

## Purpose

An AI reads an incoming message and names its topic with a confidence; a confident billing, technical or sales message goes straight to that team's queue, and any other topic to sales; an unsure one is routed by a person first; one the AI finds urgent is also flagged to the duty manager.

## Business objects

What it acts on (the first, the one it is about):

- [Communication](../../../model/subjects/document/evidence/communication.md)
- [Case](../../../model/subjects/case/case/case.md)
- [Customer](../../../model/subjects/party/party/customer.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Dispatcher
- Billing
- Tech Support
- Sales

## Steps

In the model ([customer-message-routing.bpmn](customer-message-routing.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Name the topic | `Classify` |
| Route it by hand | `Triage` |
| Flag to the duty manager | `Flag` |
| Billing team answers | `Billing` |
| Technical team answers | `Technical` |
| Sales team answers | `Sales` |

## Scenarios

[customer-message-routing.feature](customer-message-routing.feature):

- Confident: billing
- Confident, urgent: technical, flagged
- Unsure: a person routes it to sales
- Confident, another topic: sales
