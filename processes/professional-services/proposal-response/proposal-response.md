---
type: workflow
title: "Proposal Response"
description: "A request for proposal is assessed for go or no-go"
tags: ["RFP", "proposal", "bid", "sales", "go no-go", "sign-off"]
category: "Sales"
objects: [model/subjects/request/quote/quote.md, model/subjects/request/request/request.md, model/subjects/agreement/agreement/agreement.md]
objects-missing: ["bid"]
industries: [professional-services]
model: proposal-response.bpmn
tests: proposal-response.feature
---

# Proposal Response

## Purpose

A request for proposal is assessed for go or no-go; on go, the solution, the pricing and the legal review are written in parallel, the bid manager assembles them, an executive signs off before the deadline, and the outcome is recorded when the buyer decides.

## Business objects

What it acts on (the first, the one it is about):

- [Quote](../../../model/subjects/request/quote/quote.md)
- [Request](../../../model/subjects/request/request/request.md)
- [Agreement](../../../model/subjects/agreement/agreement/agreement.md)

Not in the canonical model yet: bid.

## Industry

[Professional Services](../../../industry-patterns/professional-services.md)

## Performers

- Bid Manager
- System
- Solutions Engineer
- Finance
- Legal
- Executive

## Steps

In the model ([proposal-response.bpmn](proposal-response.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Go or no-go | `GoNoGo` |
| Decline politely | `Decline` |
| Write the solution | `Solution` |
| Price it | `Pricing` |
| Review the terms | `Terms` |
| Assemble the proposal | `Assemble` |
| Executive signs off | `SignOff` |
| Submit | `Submit` |
| Record the buyer's decision | `Outcome` |
| Start the contract | `Contract` |

## Scenarios

[proposal-response.feature](proposal-response.feature):

- Go; signed off on the second draft; won
- Go; submitted; lost
- No-go
- The deadline passes before sign-off
