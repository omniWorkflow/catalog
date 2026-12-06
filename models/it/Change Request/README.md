# Change Request

A change to a live system is classed by risk: a standard change goes straight to the schedule, a normal one to the change board, an emergency one to the on-call manager; it is deployed, verified and, when verification fails, rolled back.

Area: IT. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Change board reviews | Person (ChangeBoard) |  |
| On-call manager approves | Person (OnCallManager) |  |
| Change refused | End |  |
| Book a window | Service `itsm.bookWindow` |  |
| Deploy | Person (Engineer) |  |
| Run the checks | Service `monitoring.verify` |  |
| Roll back | Person (Engineer) |  |
| Rolled back | End |  |
| Close the change | Service `itsm.close` |  |
| Change done | End |  |

## Rules

- Kind → Schedule when `data.kind == 'standard'`
- Kind → OnCall when `data.kind == 'emergency'`
- Approved → Schedule when `data.decision == 'approve'`
- Healthy → Close when `data.healthy == true`
- Kind → Board otherwise
- Approved → Refused otherwise
- Healthy → Rollback otherwise

## Tests

3 scenarios (`Change Request.feature`), every step and flow reached.
