---
type: workflow
title: "Supplier Performance Review"
description: "Each quarter a supplier is scored from its delivery, quality and invoice records and the buyer's rating"
tags: ["supplier evaluation", "vendor scorecard", "KPIs", "improvement plan", "procurement", "quality"]
category: "Procurement"
objects: [model/subjects/party/customer-account/supplier-account.md, model/subjects/measurement/measure/measurement.md, model/subjects/case/decision/decision.md]
industries: [cross-industry]
model: supplier-performance-review.bpmn
tests: supplier-performance-review.feature
---

# Supplier Performance Review

## Purpose

Each quarter a supplier is scored from its delivery, quality and invoice records and the buyer's rating; a good score keeps it preferred, a middling one gets an improvement plan checked after 90 days, a poor one goes to the category manager to keep or exit.

## Business objects

What it acts on (the first, the one it is about):

- [Supplier Account](../../../model/subjects/party/customer-account/supplier-account.md)
- [Measurement](../../../model/subjects/measurement/measure/measurement.md)
- [Decision](../../../model/subjects/case/decision/decision.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Buyer
- Category Manager

## Steps

In the model ([supplier-performance-review.bpmn](supplier-performance-review.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Pull the metrics | `Metrics` |
| Buyer rates the relationship | `Rate` |
| Score it | `Score` |
| Keep preferred | `Preferred` |
| Agree an improvement plan | `Plan` |
| 90 days | `PlanRuns` |
| Check the plan | `Wait` |
| Category manager decides | `Category` |
| Start the exit | `Exit` |

## Scenarios

[supplier-performance-review.feature](supplier-performance-review.feature):

- A strong supplier stays preferred
- Middling, improves under a plan
- Middling, no better: kept under watch
- Poor: exited
