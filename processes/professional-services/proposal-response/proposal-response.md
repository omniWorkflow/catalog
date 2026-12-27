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

A request for proposal is assessed for go or no-go; on go, the solution, the pricing and the legal review are written in parallel and the bid manager assembles them. Nothing is submitted without executive sign-off: a rejected draft is reworked by the bid manager and goes back to the executive. The executive has 3 days in all from the first draft, reworks included, to sign it off, or the bid is lost as a missed deadline. The proposal goes to the buyer with the bid manager's estimated win chance recorded in the CRM for the forecast, and the outcome is recorded when the buyer decides.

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
| Start the sign-off clock | `StartClock` |
| Executive signs off | `SignOff` |
| Rework the proposal | `Rework` |
| Submit | `Submit` |
| Record the buyer's decision | `Outcome` |
| Start the contract | `Contract` |

## Scenarios

[proposal-response.feature](proposal-response.feature):

- Go; signed off on the second draft; won
- Go; submitted; lost
- No-go
- The deadline passes before sign-off
- The deadline passes while a rejected draft is reworked
