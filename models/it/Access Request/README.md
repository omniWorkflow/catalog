# Access Request

Someone asks for access to an application: their manager approves, the application owner approves privileged access, it is granted by the identity system (by hand when that fails), and it lapses after 90 days unless renewed.

Area: IT. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Manager approves | Person (Manager) |  |
| Access denied | End |  |
| Application owner approves | Person (AppOwner) |  |
| Grant the access | Service `iam.grant` |  |
| Grant failed | On error |  |
| Grant it by hand | Person (ServiceDesk) |  |
| Renew before it lapses | Person (Manager) |  |
| 90 days | Timer |  |
| Revoke the access | Service `iam.revoke` |  |
| Access ended | End |  |

## Rules

- ManagerOk → Privileged when `data.decision == 'approve'`
- Privileged → Owner when `data.level == 'admin'`
- OwnerOk → Grant when `data.decision == 'approve'`
- Renew → Use when `data.renew == true`
- ManagerOk → Denied otherwise
- Privileged → Grant otherwise
- OwnerOk → Denied otherwise
- Renew → Revoke otherwise

## Tests

4 scenarios (`Access Request.feature`), every step and flow reached.
