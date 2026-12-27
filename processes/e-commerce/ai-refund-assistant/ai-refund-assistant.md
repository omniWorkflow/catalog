---
type: workflow
title: "AI Refund Assistant"
description: "An AI reads a refund request and proposes what to do and how much"
tags: ["AI", "agent", "human in the loop", "refunds", "approval gate", "customer service"]
category: "AI"
objects: [model/subjects/finance/payment/refund.md, model/subjects/request/order/order.md, model/subjects/case/decision/decision.md]
industries: [e-commerce]
model: ai-refund-assistant.bpmn
tests: ai-refund-assistant.feature
---

# AI Refund Assistant

## Purpose

An AI reads a refund request and proposes what to do and how much; it acts on its own only for small refunds it is sure of; a proposed refusal, anything over 100 or under 90% confidence waits for a supervisor, who approves, changes the amount, or refuses.

## Business objects

What it acts on (the first, the one it is about):

- [Refund](../../../model/subjects/finance/payment/refund.md)
- [Order](../../../model/subjects/request/order/order.md)
- [Decision](../../../model/subjects/case/decision/decision.md)

## Industry

[E Commerce](../../../industry-patterns/e-commerce.md)

## Performers

- System
- Supervisor

## Steps

In the model ([ai-refund-assistant.bpmn](ai-refund-assistant.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Propose an action | `Propose` |
| Supervisor decides | `Supervisor` |
| Refund | `Refund` |
| Tell the customer | `TellRefund` |
| Explain the refusal | `TellNo` |

## Scenarios

[ai-refund-assistant.feature](ai-refund-assistant.feature):

- Small and sure: refunded by the AI
- Large: the supervisor lowers it
- Unsure: the supervisor refuses
- The AI proposes a refusal: the supervisor decides, not the AI
