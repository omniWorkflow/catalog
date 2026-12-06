# Employee Exit

Someone leaves: their equipment comes back (or its value is deducted), their access is revoked and their work handed over in parallel, the final pay is settled, an exit interview is held when they want one, and the record is archived.

Area: HR. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Collect the equipment | Person (IT) |  |
| Deduct what is missing | Rule | A fixed charge for unreturned equipment. |
| Revoke access | Service `it.revokeAccess` |  |
| Hand over the work | Person (Manager) |  |
| Settle the final pay | Service `payroll.finalSettlement` |  |
| Hold the exit interview | Person (HR) |  |
| Archive the record | Service `hr.archiveEmployee` |  |
| Left | End |  |

## Rules

- Returned → EquipmentDone when `data.returned == true`
- Interview → ExitInterview when `data.wantsInterview == true`
- Returned → Deduct otherwise
- Interview → Archive otherwise

## Tests

2 scenarios (`Employee Exit.feature`), every step and flow reached.
