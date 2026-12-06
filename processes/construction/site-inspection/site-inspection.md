---
type: workflow
title: "Site Inspection"
description: "A site inspection records findings and closes a compliant inspection or routes defects through corrective action and reinspection."
tags: ["site inspection", "construction", "defects", "safety", "corrective action"]
category: "Construction"
industries: [construction]
model: site-inspection.bpmn
tests: site-inspection.feature
---

# Site Inspection

## Purpose

A site inspection records findings and closes a compliant inspection or routes defects through corrective action and reinspection.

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
