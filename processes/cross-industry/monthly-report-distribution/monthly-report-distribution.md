---
type: workflow
title: "Monthly Report Distribution"
description: "At month end the figures are collected from each source"
tags: ["reporting", "month end", "scheduled report", "data collection", "distribution", "BI"]
category: "Administration"
objects: [model/subjects/measurement/measure/analytic-fact.md, model/subjects/document/evidence/communication.md]
objects-missing: ["report"]
industries: [cross-industry]
model: monthly-report-distribution.bpmn
tests: monthly-report-distribution.feature
audit-accepted: ["M8: the case is started at each month end by the reporting calendar that raises it (the start event MonthEnd, with the month as its input); the model's own clock is the one-day wait for missing sources (OneDay)"]
---

# Monthly Report Distribution

## Purpose

At month end the figures are collected from each source; sources still missing are waited for one day, then the report is built marked partial; a partial report needs the controller's approval before it is sent to the distribution list.

## Business objects

What it acts on (the first, the one it is about):

- [Analytic Fact](../../../model/subjects/measurement/measure/analytic-fact.md)
- [Communication](../../../model/subjects/document/evidence/communication.md)

Not in the canonical model yet: report.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Reporting Analyst
- Controller

## Steps

In the model ([monthly-report-distribution.bpmn](monthly-report-distribution.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Collect the figures | `Collect` |
| Chase the missing sources | `Chase` |
| Mark it partial | `Partial` |
| Build the report | `Build` |
| Controller approves sending it partial | `Controller` |
| Send to the list | `Distribute` |

## Scenarios

[monthly-report-distribution.feature](monthly-report-distribution.feature):

- Everything in: sent
- Chased successfully
- Still missing after a day: sent partial with approval
- Partial and held back
