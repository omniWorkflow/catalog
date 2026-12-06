---
type: workflow
title: "Customer Message Routing"
description: "An AI reads an incoming message and names its topic with a confidence"
tags: ["AI", "classification", "routing", "triage", "customer service", "email"]
category: "AI"
industries: [cross-industry]
model: customer-message-routing.bpmn
tests: customer-message-routing.feature
---

# Customer Message Routing

## Purpose

An AI reads an incoming message and names its topic with a confidence; a confident billing, technical or sales message goes straight to that team's queue; an unsure one is routed by a person first; an urgent one is also flagged to the duty manager.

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
