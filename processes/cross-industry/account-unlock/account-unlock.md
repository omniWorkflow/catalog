---
type: workflow
title: "Account Unlock"
description: "Someone locked out of their account proves who they are with a one-time code"
tags: ["password reset", "account unlock", "identity verification", "one-time code", "service desk", "security"]
category: "IT"
objects: [model/subjects/request/request/service-request.md, model/subjects/party/party/person.md, model/subjects/information/consent/audit-event.md]
objects-missing: ["user account"]
industries: [cross-industry]
model: account-unlock.bpmn
tests: account-unlock.feature
audit-accepted: ["M7 CodeExpired: the person is on the unlock screen when the code expires and sees it there; they start again for a new code"]
---

# Account Unlock

## Purpose

Someone locked out of their account proves who they are with a one-time code; three failed codes send them to the service desk to verify by a call, and a code not entered within 15 minutes expires and ends the attempt; the password is reset and they must change it at the next sign-in.

## Business objects

What it acts on (the first, the one it is about):

- [Service Request](../../../model/subjects/request/request/service-request.md)
- [Person](../../../model/subjects/party/party/person.md)
- [Audit Event](../../../model/subjects/information/consent/audit-event.md)

Not in the canonical model yet: user account.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Requester
- Service Desk

## Steps

In the model ([account-unlock.bpmn](account-unlock.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Send a one-time code | `SendCode` |
| Enter the code | `EnterCode` |
| Check the code | `Check` |
| Count the attempts | `Count` |
| Verify by a call | `Desk` |
| Report to security | `Report` |
| Reset, change at next sign-in | `Reset` |

## Scenarios

[account-unlock.feature](account-unlock.feature):

- The second code is right
- Three wrong codes, verified by the desk
- Not who they say they are
- The code is never entered and expires
