---
type: workflow
title: "Account Unlock"
description: "Someone locked out of their account proves who they are with a one-time code"
tags: ["password reset", "account unlock", "identity verification", "one-time code", "service desk", "security"]
category: "IT"
industries: [cross-industry]
model: account-unlock.bpmn
tests: account-unlock.feature
---

# Account Unlock

## Purpose

Someone locked out of their account proves who they are with a one-time code; three failed codes send them to the service desk to verify by a call; the password is reset and they must change it at the next sign-in.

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
