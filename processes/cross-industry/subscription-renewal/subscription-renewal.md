---
type: workflow
title: "Subscription Renewal"
description: "Sixty days before a subscription renews, its health is scored from usage and support history"
tags: ["renewal", "subscriptions", "churn", "account management", "health score", "SaaS"]
category: "Sales"
objects: [model/subjects/agreement/agreement/subscription.md, model/subjects/measurement/usage-record/usage-record.md, model/subjects/finance/invoice/invoice.md]
industries: [cross-industry]
model: subscription-renewal.bpmn
tests: subscription-renewal.feature
audit-accepted: ["M8: the case is started sixty days before the renewal date by the subscription calendar that raises it (the start event Upcoming); the model itself waits on nothing"]
---

# Subscription Renewal

## Purpose

Sixty days before a subscription renews, its health is scored from usage and support history; a healthy one renews automatically with notice, an at-risk one goes to its account manager for a renewal call, which renews (maybe at a new price) or records the churn.

## Business objects

What it acts on (the first, the one it is about):

- [Subscription](../../../model/subjects/agreement/agreement/subscription.md)
- [Usage Record](../../../model/subjects/measurement/usage-record/usage-record.md)
- [Invoice](../../../model/subjects/finance/invoice/invoice.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Account Manager

## Steps

In the model ([subscription-renewal.bpmn](subscription-renewal.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Pull usage and tickets | `Usage` |
| Health score | `Health` |
| Send the renewal notice | `Notice` |
| Renewal call | `Call` |
| Renew | `Renew` |
| Record the churn | `Churn` |

## Scenarios

[subscription-renewal.feature](subscription-renewal.feature):

- Healthy: renews automatically
- At risk: renewed at a lower price
- At risk: churns
