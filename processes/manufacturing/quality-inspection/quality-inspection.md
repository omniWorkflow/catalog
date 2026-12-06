---
type: workflow
title: "Quality Inspection"
description: "A finished batch is inspected against its specification"
tags: ["quality control", "inspection", "rework", "scrap", "CAPA", "manufacturing"]
category: "Operations"
industries: [manufacturing]
model: quality-inspection.bpmn
tests: quality-inspection.feature
---

# Quality Inspection

## Purpose

A finished batch is inspected against its specification; a pass is released; a minor defect can be reworked once and re-inspected; a major one, or a second failure, goes to the quality manager to scrap or release under a concession, and a scrap opens a corrective action.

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
