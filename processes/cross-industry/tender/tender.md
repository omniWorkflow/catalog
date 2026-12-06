---
type: workflow
title: "Tender"
description: "A tender is published, bids are taken until the closing date, then opened together"
tags: ["tender", "RFP", "bids", "evaluation", "public procurement", "award"]
category: "Procurement"
objects: [model/subjects/request/quote/quote.md, model/subjects/agreement/agreement/agreement.md, model/subjects/case/decision/decision.md]
objects-missing: ["tender"]
industries: [cross-industry]
model: tender.bpmn
tests: tender.feature
---

# Tender

## Purpose

A tender is published, bids are taken until the closing date, then opened together; with no bids it is re-published once; a panel scores technical and price separately, the best combined score wins after a ten-day standstill in which losers may challenge.

## Business objects

What it acts on (the first, the one it is about):

- [Quote](../../../model/subjects/request/quote/quote.md)
- [Agreement](../../../model/subjects/agreement/agreement/agreement.md)
- [Decision](../../../model/subjects/case/decision/decision.md)

Not in the canonical model yet: tender.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Procurement
- Panel
- Legal

## Steps

In the model ([tender.bpmn](tender.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Publish the tender | `Publish` |
| Bids come in | `Collect` |
| Open the bids | `Open` |
| Count the publications | `Retry` |
| Score the technical bids | `Technical` |
| Score the prices | `Price` |
| Combine 60/40 | `Combine` |
| Standstill: challenges? | `Standstill` |
| Legal reviews the challenge | `Legal` |
| Award the contract | `Award` |

## Scenarios

[tender.feature](tender.feature):

- Bids at the closing date; awarded unchallenged
- A challenge upheld: re-scored
- No bids twice: failed
