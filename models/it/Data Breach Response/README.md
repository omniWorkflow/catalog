# Data Breach Response

A suspected breach is contained at once while it is assessed; one involving personal data must be reported to the regulator within 72 hours (the data protection officer is warned at 48), and the people affected are told when the risk to them is high; a review follows every confirmed breach.

Area: IT. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Contain it | Person (SecurityTeam) |  |
| Assess it | Person (SecurityTeam) |  |
| False alarm | End |  |
| Report to the regulator | Person (DPO) |  |
| 48 hours | Timer |  |
| Warn the DPO | Service `notify.dpo` |  |
| DPO warned | End |  |
| Tell those affected | Service `notify.affected` |  |
| Review what happened | Person (SecurityTeam) |  |
| Breach closed | End |  |

## Rules

- Confirmed → Personal when `data.confirmed == true`
- Personal → Notify when `data.personalData == true`
- HighRisk → TellPeople when `data.highRisk == true`
- Confirmed → FalseAlarm otherwise
- Personal → Review otherwise
- HighRisk → Review otherwise

## Tests

4 scenarios (`Data Breach Response.feature`), every step and flow reached.
