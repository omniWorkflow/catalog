---
type: workflow
title: "Warranty Claim"
description: "A customer reports a fault: in warranty it is diagnosed and repaired, replaced, or returned as no fault found"
tags: ["warranty", "repair", "replacement", "quote", "after-sales", "diagnosis"]
category: "Customer service"
objects: [model/subjects/agreement/agreement/warranty-or-service-entitlement.md, model/subjects/request/request/service-request.md, model/subjects/resource/equipment-model/equipment.md, model/subjects/work/work-effort/work-order.md]
industries: [manufacturing]
model: warranty-claim.bpmn
tests: warranty-claim.feature
---

# Warranty Claim

## Purpose

A customer reports a fault: in warranty it is diagnosed and repaired, replaced, or returned as no fault found; out of warranty the customer gets a repair quote to accept or decline, and is charged the accepted quote when the product is repaired or replaced (not when no fault is found). A repair that does not work ends in a replacement, never in the unit being returned as fixed.

## Business objects

What it acts on (the first, the one it is about):

- [Warranty or Service Entitlement](../../../model/subjects/agreement/agreement/warranty-or-service-entitlement.md)
- [Service Request](../../../model/subjects/request/request/service-request.md)
- [Equipment](../../../model/subjects/resource/equipment-model/equipment.md)
- [Work Order](../../../model/subjects/work/work-effort/work-order.md)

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
| Repaired? (a failed repair is replaced) | `RepairOk` |
| Charge the repair (out of warranty) | `ChargeRepair` |
| Send a replacement | `Replace` |
| Charge the replacement (out of warranty) | `ChargeReplacement` |
| Return the unit | `ReturnUnit` |

## Scenarios

[warranty-claim.feature](warranty-claim.feature):

- In warranty: repaired and returned
- In warranty: replaced
- Out of warranty: quote accepted, no fault found
- Out of warranty: quote declined
- In warranty: the repair fails, the product is replaced at no charge
- Out of warranty: quote accepted, repaired, charged the quote
- Out of warranty: quote accepted, replaced, charged the quote
