---
type: workflow
title: "Dual Control Approval"
description: "A sensitive change (a supplier's bank details, a payment limit) is entered by one person and must be checked by a different one"
tags: ["four eyes", "maker checker", "segregation of duties", "bank details", "audit", "approval"]
category: "Administration"
objects: [model/subjects/case/decision/approval.md, model/subjects/information/consent/audit-event.md, model/subjects/party/customer-account/supplier-account.md]
industries: [cross-industry]
model: dual-control-approval.bpmn
tests: dual-control-approval.feature
---

# Dual Control Approval

## Purpose

A sensitive change (a supplier's bank details, a payment limit) is entered by one person and must be checked by a different one; the checker's name is compared with the maker's; the checker approves, returns it for correction, or rejects it; only then is it applied and logged.

## Business objects

What it acts on (the first, the one it is about):

- [Approval](../../../model/subjects/case/decision/approval.md)
- [Audit Event](../../../model/subjects/information/consent/audit-event.md)
- [Supplier Account](../../../model/subjects/party/customer-account/supplier-account.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Checker
- System
- Maker

## Steps

In the model ([dual-control-approval.bpmn](dual-control-approval.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Second person checks | `Check` |
| Same person? | `Same` |
| Maker corrects | `Correct` |
| Apply the change | `Apply` |
| Log who did what | `Log` |

## Scenarios

[dual-control-approval.feature](dual-control-approval.feature):

- The maker tries to check it; a colleague approves
- Returned, corrected, approved
- Rejected
