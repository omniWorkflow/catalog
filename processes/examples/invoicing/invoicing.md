---
type: workflow
title: "invoicing"
description: "On the first of the month the billable hours are found"
tags: ["invoicing", "billable hours", "accounting", "payment", "monthly", "collaboration"]
category: "Examples"
objects: [model/subjects/finance/invoice/invoice.md, model/subjects/workforce/time-entry/time-entry.md, model/subjects/finance/payment/payment.md]
industries: [examples]
model: invoicing.bpmn
tests: invoicing.feature
---

# invoicing

## Purpose

On the first of the month the billable hours are found; with none, no invoice. Otherwise the invoice is created and sent, then whichever comes first (an event-based gateway): the payment, which settles it, or 14 days, which sends a reminder and waits again; 14 days after the third reminder, still unpaid, Accounting refers the invoice to collections. The process starts itself at midnight on the first of each month (a timer cycle). The customer, in their own pool, approves and pays the invoice.

## Business objects

What it acts on (the first, the one it is about):

- [Invoice](../../../model/subjects/finance/invoice/invoice.md)
- [Time Entry](../../../model/subjects/workforce/time-entry/time-entry.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

## Industry

An OWF teaching example: no industry.

## Steps

In the model ([invoicing.bpmn](invoicing.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Send Reminder | `ServiceTask_01jk7ub` |
| Determine Billable Hours | `ServiceTask_1bzs8gr` |
| Create and Send Invoice | `ServiceTask_0hxiufq` |
| Payment Received | `ReceiveTask_16xzizy` |
| Pay Invoice | `UserTask_18i4l0w` |
| Approve Invoice | `UserTask_0wx3tbo` |
| Count the reminder | `CountReminder` |
| Refer to Collections | `ReferToCollections` |

## Scenarios

[invoicing.feature](invoicing.feature):

- Paid before a reminder
- 14 days without payment: reminded, then paid
- Nothing billable: no invoice
- Still unpaid after three reminders: referred to collections
