---
type: workflow
title: "Customer Contract Approval"
description: "A customer contract on standard terms worth up to 250,000 is approved by the deal desk alone"
tags: ["contract", "deal desk", "legal review", "approval", "sales", "e-signature"]
category: "Administration"
objects: [model/subjects/agreement/agreement/agreement.md, model/subjects/agreement/agreement/agreement-term.md, model/subjects/party/party/customer.md, model/subjects/case/decision/approval.md]
industries: [cross-industry]
model: customer-contract-approval.bpmn
tests: customer-contract-approval.feature
audit-accepted: ["M5 LegalOk: the deal desk, Legal and the sales director each decide every round whether the reworked contract is acceptable, and the case waits on the account executive between rounds; a rejected contract is meant to be reworked and approved again as often as it takes"]
---

# Customer Contract Approval

## Purpose

A customer contract on standard terms worth up to 250,000 is approved by the deal desk alone; non-standard terms go to legal, and a value over 250,000 (or none given) to the sales director as well; a rejected contract is reworked by the account executive and approved again from the deal desk; the approved contract is sent for signature.

## Business objects

What it acts on (the first, the one it is about):

- [Agreement](../../../model/subjects/agreement/agreement/agreement.md)
- [Agreement Term](../../../model/subjects/agreement/agreement/agreement-term.md)
- [Customer](../../../model/subjects/party/party/customer.md)
- [Approval](../../../model/subjects/case/decision/approval.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Deal Desk
- Legal
- Sales Director
- Account Executive
- System

## Steps

In the model ([customer-contract-approval.bpmn](customer-contract-approval.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Deal desk checks | `Desk` |
| Legal approves the terms | `Legal` |
| Sales director approves | `Director` |
| Account executive reworks it | `Rework` |
| Send for signature | `Sign` |

## Scenarios

[customer-contract-approval.feature](customer-contract-approval.feature):

- Standard and small: the desk alone
- Non-standard and large: legal and the director
- Legal refuses the terms; reworked onto standard terms
- The desk and the director each send it back
- No value given: the director approves as well
- Exactly 250,000 on standard terms: the desk alone
