---
type: workflow
title: "Warranty Claim"
description: "A customer reports a fault: in warranty it is diagnosed and repaired, replaced, or returned as no fault found"
tags: ["warranty", "repair", "replacement", "quote", "after-sales", "diagnosis"]
category: "Customer service"
industries: [manufacturing]
model: warranty-claim.bpmn
tests: warranty-claim.feature
---

# Warranty Claim

## Purpose

A customer reports a fault: in warranty it is diagnosed and repaired, replaced, or returned as no fault found; out of warranty the customer gets a repair quote to accept or decline.

## Industry

[Manufacturing](../../../industry-patterns/manufacturing.md)

## Performers

- System
- Customer
- Technician

## Steps

In the model ([warranty-claim.bpmn](warranty-claim.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Look up the warranty | `Lookup` |
| Quote the repair | `Quote` |
| Customer decides | `CustomerAccepts` |
| Diagnose | `Diagnose` |
| Repair it | `Repair` |
| Send a replacement | `Replace` |
| Return the unit | `ReturnUnit` |

## Scenarios

[warranty-claim.feature](warranty-claim.feature):

- In warranty: repaired and returned
- In warranty: replaced
- Out of warranty: quote accepted, no fault found
- Out of warranty: quote declined
