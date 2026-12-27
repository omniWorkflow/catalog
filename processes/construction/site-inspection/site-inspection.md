---
type: workflow
title: "Site Inspection"
description: "A site inspection records findings and closes a compliant inspection or routes defects through corrective action and reinspection."
tags: ["site inspection", "construction", "defects", "safety", "corrective action"]
category: "Construction"
objects: [model/subjects/quality/quality-plan/inspection.md, model/subjects/quality/quality-plan/nonconformance.md, model/subjects/quality/quality-plan/corrective-action.md, model/subjects/location/site/site.md]
industries: [construction]
model: site-inspection.bpmn
tests: site-inspection.feature
audit-accepted: ["M5 Reinspect: the inspector decides each round; the inspection stays open until a reinspection finds no defects, which is the control the business wants"]
---

# Site Inspection

## Purpose

A site inspection records findings and closes a compliant inspection or routes defects through corrective action and reinspection: the inspector inspects again after each correction, and the inspection closes only when an inspection finds no defects (an inspection that does not say is treated as finding defects).

## Business objects

What it acts on (the first, the one it is about):

- [Inspection](../../../model/subjects/quality/quality-plan/inspection.md)
- [Nonconformance](../../../model/subjects/quality/quality-plan/nonconformance.md)
- [Corrective Action](../../../model/subjects/quality/quality-plan/corrective-action.md)
- [Site](../../../model/subjects/location/site/site.md)

## Industry

Construction: no industry pattern yet (`industry-patterns/construction.md`).

## Performers

- Inspector
- SiteManager

## Steps

In the model ([site-inspection.bpmn](site-inspection.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Prepare inspection checklist | `Checklist` |
| Perform site inspection | `Inspect` |
| Record corrective action | `Corrective` |
| Schedule reinspection | `Reinspect` |
| Close inspection | `Close` |

## Scenarios

[site-inspection.feature](site-inspection.feature):

- Compliant site
- Defects are corrected and the reinspection finds the site compliant
- A reinspection that still finds defects sends them back for correction again
- An inspection that does not say whether defects were found is not closed
