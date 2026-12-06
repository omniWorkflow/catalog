# Service Outage

An outage is logged with a priority; a P1 pages the on-call engineer and opens a status page at once; first-line support has 30 minutes before it moves to second line; second line taking over two hours alerts the service manager; once restored the users confirm, and every P1 gets a post-incident review.

Area: IT. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Page on-call, open the status page | Service `pager.majorIncident` |  |
| First line restores | Person (ServiceDesk) |  |
| 30 minutes | Timer |  |
| Second line restores | Person (Engineering) |  |
| Two hours | Timer |  |
| Alert the service manager | Service `notify.serviceManager` |  |
| Manager alerted | End |  |
| Users confirm | Person (ServiceDesk) |  |
| Post-incident review | Person (Engineering) |  |
| Closed | End |  |

## Rules

- Major → Page when `data.priority == 'P1'`
- FirstOk → Confirm when `data.restored == true`
- Confirmed → NeedsReview when `data.confirmed == true`
- NeedsReview → Review when `data.priority == 'P1'`
- Major → Merge otherwise
- FirstOk → SecondLine otherwise
- Confirmed → SecondLine otherwise
- NeedsReview → Closed otherwise

## Tests

3 scenarios (`Service Outage.feature`), every step and flow reached.
