---
type: workflow
title: "Board Voting"
description: "A board vote tallies quorum and the decision, recording an approved or rejected resolution or adjourning when quorum is not met."
tags: ["board voting", "governance", "quorum", "resolution", "approval"]
category: "Governance"
objects: [model/subjects/case/decision/decision.md, model/subjects/document/evidence/evidence.md]
objects-missing: ["resolution"]
industries: [cross-industry]
model: board-voting.bpmn
tests: board-voting.feature
audit-accepted: ["M7 Rejected: the board members cast the votes and the rejection is recorded in the board minutes they receive (RecordRejected), as an approval is"]
---

# Board Voting

## Purpose

A board vote tallies quorum and the decision, recording an approved or rejected resolution or adjourning when quorum is not met.

## Business objects

What it acts on (the first, the one it is about):

- [Decision](../../../model/subjects/case/decision/decision.md)
- [Evidence](../../../model/subjects/document/evidence/evidence.md)

Not in the canonical model yet: resolution.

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
