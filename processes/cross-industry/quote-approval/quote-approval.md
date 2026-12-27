---
type: workflow
title: "Quote Approval"
description: "A quote is priced from the price list"
tags: ["quotes", "pricing", "discount approval", "sales", "CPQ", "deal desk"]
category: "Sales"
objects: [model/subjects/request/quote/quote.md, model/subjects/request/quote/quote-line.md, model/subjects/product/offering/price.md, model/subjects/case/decision/approval.md]
industries: [cross-industry]
model: quote-approval.bpmn
tests: quote-approval.feature
audit-accepted: ["M7 Lapsed: the quote lapses because the customer did not answer it within its 30-day validity (quote-approval.txt); the customer, who was sent the quote (Send), is the one who let it lapse and is waiting on nothing from the process"]
---

# Quote Approval

## Purpose

A quote is priced from the price list; a discount up to 10% is the rep's own, up to 25% needs the sales manager, more needs finance as well; a quote is valid for 30 days and the customer accepts, asks for a revision, or lets it lapse.

## Business objects

What it acts on (the first, the one it is about):

- [Quote](../../../model/subjects/request/quote/quote.md)
- [Quote Line](../../../model/subjects/request/quote/quote-line.md)
- [Price](../../../model/subjects/product/offering/price.md)
- [Approval](../../../model/subjects/case/decision/approval.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Sales Manager
- Finance
- Sales Rep
- Customer

## Steps

In the model ([quote-approval.bpmn](quote-approval.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Price it | `Price` |
| Work out the total | `Total` |
| Sales manager approves | `Manager` |
| Finance approves | `Finance` |
| Rework the discount | `Rework` |
| Send the quote | `Send` |
| Customer responds | `Customer` |

## Scenarios

[quote-approval.feature](quote-approval.feature):

- A rep's own discount, accepted
- 20%: the manager approves; the customer asks for more, finance refuses 30%, 25% is accepted
- 40%: manager refuses, 28% approved by both, then it lapses
