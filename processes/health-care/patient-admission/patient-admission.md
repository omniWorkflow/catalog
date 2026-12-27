---
type: workflow
title: "Patient Admission"
description: "A patient referred for admission is triaged"
tags: ["healthcare", "hospital", "admission", "triage", "bed management", "consent"]
category: "Industry"
objects: [model/subjects/care/encounter/encounter.md, model/subjects/care/patient/patient.md, model/subjects/location/facility/space.md, model/subjects/care/care-plan/care-plan.md, model/subjects/information/consent/consent.md]
industries: [health-care]
model: patient-admission.bpmn
tests: patient-admission.feature
---

# Patient Admission

## Purpose

A patient referred for admission is triaged; an emergency is admitted straight to a free bed, others (and an emergency when no bed is free) are booked by the bed manager when one is free (after 48 hours waiting an escalation notice is sent and the booking goes on); no one is admitted without a bed; on arrival identity and consent are taken, a nurse assesses, and the care plan starts.

## Business objects

What it acts on (the first, the one it is about):

- [Encounter](../../../model/subjects/care/encounter/encounter.md)
- [Patient](../../../model/subjects/care/patient/patient.md)
- [Space](../../../model/subjects/location/facility/space.md)
- [Care Plan](../../../model/subjects/care/care-plan/care-plan.md)
- [Consent](../../../model/subjects/information/consent/consent.md)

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
- Emergency, but no bed free: the bed manager books one
