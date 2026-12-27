---
type: workflow
title: "Quality Inspection"
description: "A finished batch is inspected against its specification"
tags: ["quality control", "inspection", "rework", "scrap", "CAPA", "manufacturing"]
category: "Operations"
objects: [model/subjects/quality/quality-plan/inspection.md, model/subjects/quality/quality-plan/inspection-result.md, model/subjects/quality/quality-plan/nonconformance.md, model/subjects/quality/quality-plan/corrective-action.md, model/subjects/resource/inventory-item/material-lot.md]
industries: [manufacturing]
model: quality-inspection.bpmn
tests: quality-inspection.feature
audit-accepted: ["M5 Disposition: the batch comes back to the quality manager only when no decision was recorded; the quality manager decides each round and ends it by scrapping the batch or releasing it under a concession"]
---

# Quality Inspection

## Purpose

A finished batch is inspected against its specification; a pass is released; a minor defect can be reworked once and re-inspected; a major one, or a second failure, goes to the quality manager to scrap or release under a concession (with no decision recorded, nothing is released: the quality manager is asked again), and a scrap opens a corrective action.

## Business objects

What it acts on (the first, the one it is about):

- [Inspection](../../../model/subjects/quality/quality-plan/inspection.md)
- [Inspection Result](../../../model/subjects/quality/quality-plan/inspection-result.md)
- [Nonconformance](../../../model/subjects/quality/quality-plan/nonconformance.md)
- [Corrective Action](../../../model/subjects/quality/quality-plan/corrective-action.md)
- [Material Lot](../../../model/subjects/resource/inventory-item/material-lot.md)

## Industry

[Manufacturing](../../../industry-patterns/manufacturing.md)

## Performers

- Inspector
- System
- Production
- Quality Manager
- Quality Engineer

## Steps

In the model ([quality-inspection.bpmn](quality-inspection.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Inspect | `Inspect` |
| Count the inspections | `Count` |
| Rework | `Rework` |
| Quality manager decides | `Manager` |
| Scrap the batch | `Scrap` |
| Corrective action | `Capa` |
| Release the batch | `Release` |

## Scenarios

[quality-inspection.feature](quality-inspection.feature):

- Passes
- Minor, reworked, passes
- Minor twice: released under a concession
- Major: scrapped, a corrective action
- A major defect with no decision recorded is not released: the quality manager is asked again
