---
type: workflow
title: "Contractor Engagement"
description: "A contractor is engaged only once cleared: the process calls the reusable Background Check (a call activity), waits for its result, then Procurement signs the contract, or the manager is told."
tags: ["contractor", "engagement", "background check", "call activity", "procurement", "contract"]
category: "HR"
objects: [model/subjects/party/party/person.md, model/subjects/agreement/agreement/engagement.md, model/subjects/accounts/due-diligence-case/due-diligence-case.md]
industries: [cross-industry]
model: contractor-engagement.bpmn
tests: contractor-engagement.feature
---

# Contractor Engagement

## Purpose

A contractor is engaged only once cleared: the process calls the reusable Background Check (a call activity), waits for its result, then Procurement signs the contract, or the manager is told.

## Business objects

What it acts on (the first, the one it is about):

- [Person](../../../model/subjects/party/party/person.md)
- [Engagement](../../../model/subjects/agreement/agreement/engagement.md)
- [Due Diligence Case](../../../model/subjects/accounts/due-diligence-case/due-diligence-case.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Procurement

## Steps

In the model ([contractor-engagement.bpmn](contractor-engagement.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Background check | `Vet` |
| Sign the contract | `Sign` |
| Tell the manager | `Decline` |

## Scenarios

[contractor-engagement.feature](contractor-engagement.feature):

- Cleared by the called check: the contract signed
- Not cleared: the manager is told
