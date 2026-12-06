# Software Release

A release candidate is built, tested and security-scanned side by side; a failure goes back to the developers; it is released to staging, signed off by the product owner, rolled out to production in a canary first, and promoted or withdrawn on its error rate.

Area: IT. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Build | Service `ci.build` |  |
| Run the tests | Service `ci.test` |  |
| Security scan | Service `security.scan` |  |
| Quality gate | Rule |  |
| Fix and rebuild | Person (Developer) |  |
| Deploy to staging | Service `deploy.staging` |  |
| Product owner signs off | Person (ProductOwner) |  |
| Canary to 5% | Service `deploy.canary` |  |
| Roll out to all | Service `deploy.promote` |  |
| Released | End |  |
| Withdraw the canary | Service `deploy.withdraw` |  |
| Withdrawn | End |  |

## Rules

- Passed → Staging when `data.gatePassed == true`
- SignedOff → Canary when `data.decision == 'approve'`
- Stable → Promote when `data.errorRate < 1`
- Passed → Fix otherwise
- SignedOff → Fix otherwise
- Stable → Withdraw otherwise

## Tests

2 scenarios (`Software Release.feature`), every step and flow reached.
