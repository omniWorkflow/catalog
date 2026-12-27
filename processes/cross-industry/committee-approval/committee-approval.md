---
type: workflow
title: "Committee Approval"
description: "A committee reviews a proposal and records approval or returns it for changes: the owner revises it and it goes back to the committee for review, or the owner withdraws it."
tags: ["committee approval", "governance", "review", "decision", "escalation"]
category: "Governance"
objects: [model/subjects/case/decision/approval.md, model/subjects/case/decision/decision.md, model/subjects/document/evidence/evidence.md]
objects-missing: ["proposal"]
industries: [cross-industry]
model: committee-approval.bpmn
tests: committee-approval.feature
audit-accepted: ["M5 Resubmit: a person decides each round: the committee member approves or asks for changes again, and the owner can withdraw the proposal instead of revising it"]
---

# Committee Approval

## Purpose

A committee reviews a proposal and records approval or returns it for changes: the owner revises it and it goes back to the committee for review, or the owner withdraws it.

## Business objects

What it acts on (the first, the one it is about):

- [Approval](../../../model/subjects/case/decision/approval.md)
- [Decision](../../../model/subjects/case/decision/decision.md)
- [Evidence](../../../model/subjects/document/evidence/evidence.md)

Not in the canonical model yet: proposal.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- CommitteeMember
- ProposalOwner

## Steps

In the model ([committee-approval.bpmn](committee-approval.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Route proposal to committee | `Route` |
| Review proposal | `Review` |
| Record committee approval | `Record` |
| Request proposal changes | `Changes` |

## Scenarios

[committee-approval.feature](committee-approval.feature):

- Committee approves
- Committee requests changes; the revised proposal is reviewed again and approved
- Committee requests changes and the owner withdraws the proposal
