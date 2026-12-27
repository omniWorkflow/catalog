---
type: workflow
title: "Tender"
description: "A tender is published, bids are taken until the closing date, then opened together, scored, and awarded after a ten-day standstill"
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

A tender is published, bids are taken until the closing date (30 days), then opened together; with no bids it is re-published once, and a second failure is reported to those who approved the need. A panel scores each bid's technical merit and a service each bid's price; the bid with the best combined score (60% technical, 40% price) wins. The bidders are told the result, and the contract is awarded only when the ten-day standstill that follows ends; a challenge in it is reviewed by Legal, and one upheld has the bids scored again, with a new result and a new standstill.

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
| Report the failed tender | `ReportFailed` |
| Score the technical bids | `Technical` |
| Score the prices | `Price` |
| Combine 60/40 | `Combine` |
| Tell the bidders the result | `NotifyBidders` |
| Standstill: challenges? | `Standstill` |
| Standstill ends | `StandstillEnds` |
| Legal reviews the challenge | `Legal` |
| Award the contract | `Award` |

## Scenarios

[tender.feature](tender.feature):

- Bids at the closing date; awarded unchallenged when the standstill ends
- A challenge upheld: re-scored
- No bids twice: failed and reported
- No challenge recorded: nothing is awarded before the standstill ends
- A challenge rejected: the award still waits for the standstill to end
- The best combined score wins, not the best technical score
