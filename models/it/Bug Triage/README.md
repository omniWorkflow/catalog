# Bug Triage

A reported bug is checked for duplicates, reproduced, given a severity (a critical one pages the on-call engineer at once), fixed, and verified by the reporter before it is closed; one that cannot be reproduced goes back to the reporter for detail.

Area: IT. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Look for duplicates | Service `tracker.findDuplicate` |  |
| Link to the original | Service `tracker.link` |  |
| Closed as duplicate | End |  |
| Reproduce and rate it | Person (QA) |  |
| Add detail | Person (Reporter) |  |
| 14 days | Timer |  |
| Closed, no reply | End |  |
| Page on-call | Service `pager.page` |  |
| Fix it | Person (Developer) |  |
| Reporter verifies | Person (Reporter) |  |
| Closed, fixed | End |  |

## Rules

- IsDupe → Link when `data.duplicateOf != ''`
- Repro → Critical when `data.reproduced == true`
- Critical → Page when `data.severity == 'critical'`
- Fixed → Closed when `data.fixed == true`
- IsDupe → Reproduce otherwise
- Repro → MoreInfo otherwise
- Critical → Fix otherwise
- Fixed → Fix otherwise

## Tests

4 scenarios (`Bug Triage.feature`), every step and flow reached.
