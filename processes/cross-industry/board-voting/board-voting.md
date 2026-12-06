---
type: workflow
title: "Board Voting"
description: "A board vote tallies quorum and the decision, recording an approved or rejected resolution or adjourning when quorum is not met."
tags: ["board voting", "governance", "quorum", "resolution", "approval"]
category: "Governance"
industries: [cross-industry]
model: board-voting.bpmn
tests: board-voting.feature
---

# Board Voting

## Purpose

A board vote tallies quorum and the decision, recording an approved or rejected resolution or adjourning when quorum is not met.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Steps

In the model ([board-voting.bpmn](board-voting.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Distribute board materials | `Distribute` |
| Tally board votes | `Tally` |
| Record approved resolution | `RecordApproved` |
| Record rejected resolution | `RecordRejected` |

## Scenarios

[board-voting.feature](board-voting.feature):

- Board approves resolution
- Board rejects resolution
- Quorum not met
