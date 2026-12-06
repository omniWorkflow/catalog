---
type: workflow
title: "Subscription Cancellation"
description: "A subscriber cancels: one leaving over price after a year or more is offered a discount first"
tags: ["cancellation", "churn", "retention offer", "subscriptions", "prorated refund", "SaaS"]
category: "Customer service"
industries: [cross-industry]
model: subscription-cancellation.bpmn
tests: subscription-cancellation.feature
---

# Subscription Cancellation

## Purpose

A subscriber cancels: one leaving over price after a year or more is offered a discount first; otherwise the subscription ends, the unused days are refunded, and the cancellation is confirmed.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Retention Agent

## Steps

In the model ([subscription-cancellation.bpmn](subscription-cancellation.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Offer a discount? | `OfferRule` |
| Make the retention offer | `Retention` |
| Apply the discount | `Discount` |
| Work out the refund | `Prorate` |
| End the subscription | `Cancel` |
| Refund the unused days | `Refund` |
| Confirm the cancellation | `Confirm` |

## Scenarios

[subscription-cancellation.feature](subscription-cancellation.feature):

- A long-standing customer over price takes the offer
- Not using it: cancelled with a refund
- Offer refused, at the end of the period: nothing to refund
