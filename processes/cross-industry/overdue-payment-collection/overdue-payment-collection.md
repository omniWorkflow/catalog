---
type: workflow
title: "Overdue Payment Collection"
description: "An unpaid invoice past its due date gets a friendly reminder, then after ten days a firmer one with a late fee, then a call from a collector"
tags: ["collections", "dunning", "accounts receivable", "reminders", "late fee", "credit control"]
category: "Finance"
objects: [model/subjects/finance/invoice/invoice.md, model/subjects/accounting/ledger-account/receivable.md, model/subjects/finance/payment/payment.md, model/subjects/case/case/dispute.md]
industries: [cross-industry]
model: overdue-payment-collection.bpmn
tests: overdue-payment-collection.feature
---

# Overdue Payment Collection

## Purpose

An unpaid invoice past its due date gets a friendly reminder, then after ten days a firmer one with a late fee, then a call from a collector; a promise to pay is given 14 days; a dispute is passed to the account manager, who settles it with a credit note or, when it is not upheld, has the customer reminded again and the collection goes on; a customer who cannot be reached or breaks the promise goes to the collection agency.

## Business objects

What it acts on (the first, the one it is about):

- [Invoice](../../../model/subjects/finance/invoice/invoice.md)
- [Receivable](../../../model/subjects/accounting/ledger-account/receivable.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)
- [Dispute](../../../model/subjects/case/case/dispute.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Credit Control
- Collector
- Account Manager

## Steps

In the model ([overdue-payment-collection.bpmn](overdue-payment-collection.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Send a reminder | `Remind` |
| Next stage | `Stage` |
| Payment received? | `Wait` |
| Collector calls | `Call` |
| Promised payment arrives | `Promise` |
| Account manager settles the dispute | `Dispute` |
| Pass to the agency | `Agency` |

## Scenarios

[overdue-payment-collection.feature](overdue-payment-collection.feature):

- Paid after the first reminder
- Two reminders, a promise kept
- A promise broken: to the agency
- Disputed and credited
- Cannot be reached
- Dispute not upheld: the customer is reminded again and the collection goes on
