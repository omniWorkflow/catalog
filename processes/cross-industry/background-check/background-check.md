---
type: workflow
title: "Background Check"
description: "A reusable check of a person's identity and references, called by other processes (a call activity): Security checks them, and the result goes back to the process that called it."
tags: ["background check", "screening", "identity", "references", "vetting", "reusable"]
category: "HR"
objects: [model/subjects/accounts/due-diligence-case/due-diligence-case.md, model/subjects/accounts/due-diligence-case/screening-result.md, model/subjects/party/party/person.md]
industries: [cross-industry]
model: background-check.bpmn
tests: background-check.feature
audit-accepted: ["M7 NotClear: a called process; the not-cleared result goes back to the calling process, which decides what follows and tells the person"]
---

# Background Check

## Purpose

A reusable check of a person's identity and references, called by other processes (a call activity): Security checks them, and the result goes back to the process that called it.

## Business objects

What it acts on (the first, the one it is about):

- [Due Diligence Case](../../../model/subjects/accounts/due-diligence-case/due-diligence-case.md)
- [Screening Result](../../../model/subjects/accounts/due-diligence-case/screening-result.md)
- [Person](../../../model/subjects/party/party/person.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Security

## Steps

In the model ([background-check.bpmn](background-check.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check identity and references | `Check` |

## Scenarios

[background-check.feature](background-check.feature):

- Cleared
- Not cleared
