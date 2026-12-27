---
type: workflow
title: "process-invoices"
description: "On the first of the month an invoice is started and the month's timesheets are received, one after another, until the last is in (a loop through a receive task)."
tags: ["invoicing", "timesheets", "monthly", "scheduled", "billing"]
category: "Examples"
objects: [model/subjects/finance/invoice/invoice.md, model/subjects/workforce/time-entry/time-entry.md]
industries: [examples]
model: process-invoices.bpmn
tests: process-invoices.feature
audit-accepted: ["M5 ExclusiveGateway_0647ykk: each round waits for the next timesheet to arrive from outside, and whoever sends it says whether more are expected; the process does not repeat anything on its own"]
---

# process-invoices

## Purpose

On the first of each month (a timer cycle) an invoice is started and the month's timesheets are received, one after another, until the last is in (a loop through a receive task). Each one is sent on to the timesheets team (a message flow), which, in its own pool, processes it.

## Business objects

What it acts on (the first, the one it is about):

- [Invoice](../../../model/subjects/finance/invoice/invoice.md)
- [Time Entry](../../../model/subjects/workforce/time-entry/time-entry.md)

## Industry

An OWF teaching example: no industry.

## Steps

In the model ([process-invoices.bpmn](process-invoices.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Create Invoice | `ScriptTask_01yhe42` |
| Timesheet | `ReceiveTask_0ulkg7f` |
| Timesheet sent to the team | `SendTimesheet` |
| Process Timesheets | `ServiceTask_0z24tjo` |

## Scenarios

[process-invoices.feature](process-invoices.feature):

- Three timesheets, then all in
