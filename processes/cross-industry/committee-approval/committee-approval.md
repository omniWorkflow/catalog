---
type: workflow
title: "Committee Approval"
description: "A committee reviews a proposal and records approval or returns it for changes."
tags: ["committee approval", "governance", "review", "decision", "escalation"]
category: "Governance"
industries: [cross-industry]
model: committee-approval.bpmn
tests: committee-approval.feature
---

# Committee Approval

## Purpose

A committee reviews a proposal and records approval or returns it for changes.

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
- Committee requests changes
