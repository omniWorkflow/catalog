# New Starter Onboarding

When an offer is accepted the starter's accounts, equipment and payroll record are set up side by side (an office starter also gets a desk and a pass, a remote one has the laptop posted); on day one the manager runs the induction and names a buddy; a check-in at 30 days closes it.

Area: HR. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Create the accounts | Service `iam.createUser` |  |
| Add to payroll | Service `payroll.addEmployee` |  |
| Post the laptop | Person (ITSupport) |  |
| Desk, pass and laptop | Person (Facilities) |  |
| Day-one induction | Person (Manager) |  |
| 30-day check-in | Person (Manager) |  |
| HR follows up | Person (HR) |  |
| Onboarded | End |  |

## Rules

- Where → Post when `data.remote == true`
- Settled → Onboarded when `data.settledIn == true`
- Where → Desk otherwise
- Settled → HrFollowUp otherwise

## Tests

2 scenarios (`New Starter Onboarding.feature`), every step and flow reached.
