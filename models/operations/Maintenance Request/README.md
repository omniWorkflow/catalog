# Maintenance Request

A fault on equipment is reported and prioritised: a safety fault takes the machine out of service at once; a technician is assigned, orders parts when needed, repairs it, and the requester confirms; an urgent one not started in four hours is escalated.

Area: Operations. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Take out of service | Service `eam.lockout` |  |
| Assign a technician | Service `eam.assign` |  |
| Diagnose | Person (Technician) |  |
| Four hours | Timer |  |
| Escalate to the supervisor | Service `notify.maintenanceSupervisor` |  |
| Escalated | End |  |
| Routine, no escalation | End |  |
| Order parts | Service `erp.orderParts` |  |
| Parts arrive | Person (Stores) |  |
| Repair | Person (Technician) |  |
| Requester confirms | Person (Requester) |  |
| Return to service | Service `eam.release` |  |
| Fixed | End |  |

## Rules

- Safety → Lockout when `data.priority == 'safety'`
- Urgent → Escalate when `data.priority != 'routine'`
- Parts → OrderParts when `data.needsParts == true`
- Working → BackIn when `data.working == true`
- Safety → Merge otherwise
- Urgent → Routine otherwise
- Parts → Repair otherwise
- Working → Repair otherwise

## Tests

3 scenarios (`Maintenance Request.feature`), every step and flow reached.
