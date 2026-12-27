---
type: workflow
title: "Insurance Claim"
description: "A claim is checked against the policy (cover and excess)"
tags: ["insurance", "claims", "adjuster", "fraud", "excess", "appeal"]
category: "Industry"
objects: [model/subjects/coverage/coverage/claim.md, model/subjects/coverage/loss-event/loss-event.md, model/subjects/coverage/policy/policy.md, model/subjects/coverage/coverage/claim-assessment.md, model/subjects/finance/payment/payment.md, model/subjects/document/evidence/evidence.md]
industries: [insurance]
model: insurance-claim.bpmn
tests: insurance-claim.feature
---

# Insurance Claim

## Purpose

A claim is checked against the policy (cover and excess); a small clean claim is paid at once; a larger one is assessed by an adjuster, a fraud flag goes to investigation first; the payment is the loss less the excess, and the customer may appeal a refusal once, within 30 days (with no appeal by then the claim is closed unpaid). An appeal the claims manager upholds overrules the refusal, a fraud finding included: the claim goes on to payment without being investigated again.

## Business objects

What it acts on (the first, the one it is about):

- [Claim](../../../model/subjects/coverage/coverage/claim.md)
- [Loss Event](../../../model/subjects/coverage/loss-event/loss-event.md)
- [Policy](../../../model/subjects/coverage/policy/policy.md)
- [Claim Assessment](../../../model/subjects/coverage/coverage/claim-assessment.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)
- [Evidence](../../../model/subjects/document/evidence/evidence.md)

## Industry

[Insurance](../../../industry-patterns/insurance.md)

## Performers

- System
- Customer
- Claims Manager
- Fraud Investigator
- Adjuster

## Steps

In the model ([insurance-claim.bpmn](insurance-claim.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check the policy | `Cover` |
| Refuse the claim | `Refuse` |
| Customer may appeal | `Appeal` |
| Count the appeal | `Count` |
| Claims manager reviews | `Review` |
| Clear an overturned fraud finding | `ClearFraud` |
| Investigate | `Investigate` |
| Adjuster assesses | `Adjust` |
| Less the excess | `Settle` |
| Pay the claim | `Pay` |

## Scenarios

[insurance-claim.feature](insurance-claim.feature):

- Small and clean: paid at once
- Large, flagged but genuine, adjusted down
- Not covered; the appeal succeeds
- Fraud found; appeal refused; a second appeal is not heard
- Refused as fraud; the appeal is upheld and the claim is paid without a second investigation
- No appeal within the appeal window: closed unpaid
