---
type: workflow
title: "Patient Admission"
description: "A patient referred for admission is triaged"
tags: ["healthcare", "hospital", "admission", "triage", "bed management", "consent"]
category: "Industry"
industries: [health-care]
model: patient-admission.bpmn
tests: patient-admission.feature
---

# Patient Admission

## Purpose

A patient referred for admission is triaged; an emergency is admitted straight to a bed, others are booked when one is free (a 48-hour wait is escalated to the bed manager); on arrival identity and consent are taken, a nurse assesses, and the care plan starts.

## Industry

[Health Care](../../../industry-patterns/health-care.md)

## Performers

- Triage Nurse
- System
- Bed Manager
- Ward Clerk
- Nurse

## Steps

In the model ([patient-admission.bpmn](patient-admission.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Triage | `Triage` |
| Find a bed | `Bed` |
| Book when a bed is free | `Wait` |
| Escalate the wait | `Escalate` |
| Check identity and consent | `Arrive` |
| Nursing assessment | `Assess` |
| Start the care plan | `Plan` |

## Scenarios

[patient-admission.feature](patient-admission.feature):

- Emergency: straight to a bed
- Planned: a long wait, escalated, then admitted
- No consent
