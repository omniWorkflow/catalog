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
audit-accepted: ["M5 Correct: the checker decides each round (approve, return or reject) and ends the loop by approving or rejecting; a check by the maker does not count and waits for someone else, as the four-eyes rule requires"]
---

# Dual Control Approval

## Purpose

A sensitive change (a supplier's bank details, a payment limit) is entered by one person and must be checked by a different one; the signed-in checker is compared with whoever signed in to enter or correct the change; the checker approves, returns it for correction, or rejects it, and a rejected change is reported to its maker; only an approved change is applied and logged.

## Business objects

What it acts on (the first, the one it is about):

- [Approval](../../../model/subjects/case/decision/approval.md)
- [Audit Event](../../../model/subjects/information/consent/audit-event.md)
- [Supplier Account](../../../model/subjects/party/customer-account/supplier-account.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Maker
- Checker
- System

## Steps

In the model ([dual-control-approval.bpmn](dual-control-approval.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Second person checks | `Check` |
| Same person? | `Same` |
| Maker corrects | `Correct` |
| Apply the change | `Apply` |
| Log who did what | `Log` |
| Tell the maker: rejected | `TellRejected` |

## Scenarios

[dual-control-approval.feature](dual-control-approval.feature):

- The maker tries to check it; a colleague approves
- The maker signs in to check and types a colleague's name: it does not count
- Returned, corrected, approved
- The checker corrects it themselves: someone else must check it
- Rejected: the maker is told
