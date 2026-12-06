---
type: workflow
title: "Contract Renewal"
description: "Ninety days before a contract ends its owner decides to renew, renegotiate or let it end"
tags: ["contract renewal", "procurement", "negotiation", "legal review", "suppliers", "notice"]
category: "Procurement"
objects: [model/subjects/agreement/agreement/agreement.md, model/subjects/agreement/agreement/agreement-term.md, model/subjects/party/customer-account/supplier-account.md]
industries: [cross-industry]
model: contract-renewal.bpmn
tests: contract-renewal.feature
---

# Contract Renewal

## Purpose

Ninety days before a contract ends its owner decides to renew, renegotiate or let it end; a renegotiation that cannot agree terms in time falls back to letting it end; renewals over 100,000 need legal review; the supplier is told the outcome.

## Business objects

What it acts on (the first, the one it is about):

- [Agreement](../../../model/subjects/agreement/agreement/agreement.md)
- [Agreement Term](../../../model/subjects/agreement/agreement/agreement-term.md)
- [Supplier Account](../../../model/subjects/party/customer-account/supplier-account.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Contract Owner
- Buyer
- Legal
- System

## Steps

In the model ([contract-renewal.bpmn](contract-renewal.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Owner decides | `Decide` |
| Negotiate new terms | `Negotiate` |
| Legal reviews | `Legal` |
| Extend the contract | `Extend` |
| Tell the supplier: renewed | `TellRenewed` |
| Give notice | `Notice` |

## Scenarios

[contract-renewal.feature](contract-renewal.feature):

- A small contract renewed as is
- Renegotiated; legal sends it back once; then cleared
- Negotiation fails
- Negotiation runs out of time
- Let it end
