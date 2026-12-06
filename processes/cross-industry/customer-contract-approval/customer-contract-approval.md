---
type: workflow
title: "Customer Contract Approval"
description: "A customer contract on standard terms under 250,000 is approved by the deal desk alone"
tags: ["contract", "deal desk", "legal review", "approval", "sales", "e-signature"]
category: "Administration"
objects: [model/subjects/agreement/agreement/agreement.md, model/subjects/agreement/agreement/agreement-term.md, model/subjects/party/party/customer.md, model/subjects/case/decision/approval.md]
industries: [cross-industry]
model: customer-contract-approval.bpmn
tests: customer-contract-approval.feature
---

# Customer Contract Approval

## Purpose

A customer contract on standard terms under 250,000 is approved by the deal desk alone; non-standard terms go to legal and a large value to the sales director as well; the approved contract is sent for signature.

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
