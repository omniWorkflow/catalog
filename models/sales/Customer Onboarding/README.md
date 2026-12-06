# Customer Onboarding

A signed customer gets an account, a welcome, and a kickoff call; an enterprise customer also gets single sign-on set up and a success manager, side by side, before training; onboarding closes when the customer confirms they are live, with a nudge after 14 days.

Area: Sales. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Create the account | Service `saas.createAccount` |  |
| Send the welcome | Service `notify.welcome` |  |
| Kickoff call | Person (Onboarding) |  |
| Set up single sign-on | Person (SolutionsEngineer) |  |
| Assign a success manager | Service `crm.assignCsm` |  |
| Train the users | Person (Onboarding) |  |
| Customer confirms they are live | Person (Customer) |  |
| 14 days | Timer |  |
| Nudge | Service `notify.nudge` |  |
| Nudged | End |  |
| Customer live | End |  |

## Rules

- Enterprise → Split when `data.plan == 'enterprise'`
- Enterprise → Training otherwise

## Tests

2 scenarios (`Customer Onboarding.feature`), every step and flow reached.
