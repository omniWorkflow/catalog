# Student Enrolment

An applicant's grades are checked against the course entry requirement; a near miss goes to the admissions tutor; an offer is accepted within 21 days, the fee is paid or a scholarship applied, and the student is enrolled and given an ID.

Area: Industry. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Course requirement | Service `sis.requirement` |  |
| Admissions tutor decides | Person (AdmissionsTutor) |  |
| Send the rejection | Service `notify.rejection` |  |
| Rejected | End |  |
| Applicant accepts the offer | Person (Applicant) |  |
| 21 days | Timer |  |
| Offer withdrawn | End |  |
| Pay the fee | Person (Applicant) |  |
| Apply the scholarship | Service `finance.applyScholarship` |  |
| Enrol and issue an ID | Service `sis.enrol` |  |
| Enrolled | End |  |

## Rules

- Meets → Accept when `data.points >= data.required`
- Meets → Tutor when `data.points >= data.required - 8`
- TutorSays → Accept when `data.decision == 'offer'`
- Funded → Scholar when `data.scholarship == true`
- Meets → Reject otherwise
- TutorSays → Reject otherwise
- Funded → Fee otherwise

## Tests

5 scenarios (`Student Enrolment.feature`), every step and flow reached.
