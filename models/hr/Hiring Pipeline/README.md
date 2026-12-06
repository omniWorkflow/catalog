# Hiring Pipeline

Filling a vacancy: headcount is approved first, the role is advertised, candidates are screened (no one suitable: advertised again), the hiring manager interviews, an offer is made and lapses after a week without an answer, and the new hire is created.

Area: HR. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Approve the headcount | Person (Finance) |  |
| Vacancy cancelled | End |  |
| Advertise the role | Service `ats.publishVacancy` |  |
| Screen candidates | Person (Recruiter) |  |
| Interview | Person (HiringManager) |  |
| No hire | End |  |
| Send the offer | Service `ats.sendOffer` |  |
| Record the answer | Person (Recruiter) |  |
| A week, no answer | Timer |  |
| Create the employee | Service `hr.createEmployee` |  |
| Hired | End |  |

## Rules

- HasHeadcount → Advertise when `data.headcountApproved == true`
- Granted → Advertise when `data.headcountApproved == true`
- AnyShortlisted → Interview when `data.shortlisted > 0`
- Outcome → MakeOffer when `data.outcome == 'offer'`
- Accepted → CreateEmployee when `data.accepted == true`
- HasHeadcount → GetHeadcount otherwise
- Granted → Cancelled otherwise
- AnyShortlisted → Advertise otherwise
- Outcome → NoHire otherwise
- Accepted → Interview otherwise

## Tests

3 scenarios (`Hiring Pipeline.feature`), every step and flow reached.
