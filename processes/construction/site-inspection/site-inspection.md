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
---

# Site Inspection

## Purpose

A site inspection records findings and closes a compliant inspection or routes defects through corrective action and reinspection.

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
- Defects require corrective action
