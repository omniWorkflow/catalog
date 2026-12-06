# Patient Admission

A patient referred for admission is triaged; an emergency is admitted straight to a bed, others are booked when one is free (a 48-hour wait is escalated to the bed manager); on arrival identity and consent are taken, a nurse assesses, and the care plan starts.

Area: Industry. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Triage | Person (TriageNurse) |  |
| Find a bed | Service `pas.findBed` |  |
| Book when a bed is free | Person (BedManager) |  |
| 48 hours | Timer |  |
| Escalate the wait | Service `notify.bedEscalation` |  |
| Wait escalated | End |  |
| Check identity and consent | Person (WardClerk) |  |
| Not admitted (no consent) | End |  |
| Nursing assessment | Person (Nurse) |  |
| Start the care plan | Service `ehr.carePlan` |  |
| Admitted | End |  |

## Rules

- Emergency → Bed when `data.acuity == 'emergency'`
- Consent → Assess when `data.consent == true`
- Emergency → Wait otherwise
- Consent → NoConsent otherwise

## Tests

3 scenarios (`Patient Admission.feature`), every step and flow reached.
