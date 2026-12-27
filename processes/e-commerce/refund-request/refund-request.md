---
type: workflow
title: "Refund Request"
description: "A customer asks for money back: a risky request (or one the risk check could not score) is reviewed for fraud, a large one needs a supervisor, and the refund goes back to the card or as store credit before the customer is told; a refused request is explained to the customer."
tags: ["refunds", "fraud check", "approval", "store credit", "payments", "customer service"]
category: "Customer service"
objects: [model/subjects/finance/payment/refund.md, model/subjects/request/order/order.md, model/subjects/finance/payment/payment.md]
industries: [e-commerce]
model: refund-request.bpmn
tests: refund-request.feature
---

# Refund Request

## Purpose

A customer asks for money back: a risky request (or one the risk check could not score) is reviewed for fraud, a large one needs a supervisor, and the refund goes back to the card or as store credit before the customer is told; a refused request is explained to the customer.

## Business objects

What it acts on (the first, the one it is about):

- [Refund](../../../model/subjects/finance/payment/refund.md)
- [Order](../../../model/subjects/request/order/order.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

## Industry

[E Commerce](../../../industry-patterns/e-commerce.md)

## Performers

- System
- Fraud Team
- Supervisor

## Steps

In the model ([refund-request.bpmn](refund-request.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Score the risk | `Score` |
| Review for fraud | `FraudReview` |
| Approve the refund | `Supervisor` |
| Refund the card | `ToCard` |
| Issue store credit | `ToCredit` |
| Tell the customer | `Tell` |
| Tell the customer it is refused | `TellRefused` |

## Scenarios

[refund-request.feature](refund-request.feature):

- Low risk, small: back to the card
- Risky but legitimate, large and approved: store credit
- Fraudulent: refused, and the customer told
- Large, the supervisor refuses, and the customer told
- No risk score: the fraud team reviews it
