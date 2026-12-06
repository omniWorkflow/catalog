---
type: workflow
title: "Customer Onboarding"
description: "A signed customer gets an account, a welcome, and a kickoff call"
tags: ["customer onboarding", "SaaS", "kickoff", "training", "enterprise", "customer success"]
category: "Sales"
objects: [model/subjects/party/customer-account/customer-account.md, model/subjects/party/party/customer.md, model/subjects/agreement/agreement/subscription.md]
industries: [cross-industry]
model: customer-onboarding.bpmn
tests: customer-onboarding.feature
---

# Customer Onboarding

## Purpose

A signed customer gets an account, a welcome, and a kickoff call; an enterprise customer also gets single sign-on set up and a success manager, side by side, before training; onboarding closes when the customer confirms they are live, with a nudge after 14 days.

## Business objects

What it acts on (the first, the one it is about):

- [Customer Account](../../../model/subjects/party/customer-account/customer-account.md)
- [Customer](../../../model/subjects/party/party/customer.md)
- [Subscription](../../../model/subjects/agreement/agreement/subscription.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Onboarding
- Solutions Engineer
- Customer

## Steps

In the model ([customer-onboarding.bpmn](customer-onboarding.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Create the account | `Account` |
| Send the welcome | `Welcome` |
| Kickoff call | `Kickoff` |
| Set up single sign-on | `Sso` |
| Assign a success manager | `Csm` |
| Train the users | `Training` |
| Customer confirms they are live | `Live` |
| Nudge | `SendNudge` |

## Scenarios

[customer-onboarding.feature](customer-onboarding.feature):

- Enterprise: SSO, a success manager and training, nudged once
- Team plan: straight to training
