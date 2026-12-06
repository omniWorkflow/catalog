# Security Alert Handling

A security alert is enriched with the asset's importance and threat intelligence and given a severity; low alerts are closed automatically, high ones isolate the machine at once; an analyst decides whether it is real; a real one goes to incident response.

Area: IT. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Enrich the alert | Service `soc.enrich` |  |
| Severity | Rule |  |
| Close as noise | Service `soc.close` |  |
| Closed automatically | End |  |
| Isolate the machine | Service `edr.isolate` |  |
| Analyst triages | Person (SocAnalyst) |  |
| Incident response | Person (IncidentResponse) |  |
| Incident handled | End |  |
| Release the machine | Service `edr.release` |  |
| False positive | End |  |

## Rules

- Level → AutoClose when `data.severity < 10`
- Level → Isolate when `data.severity >= 50`
- Real → Respond when `data.real == true`
- Level → Merge otherwise
- Real → Unisolate otherwise

## Tests

3 scenarios (`Security Alert Handling.feature`), every step and flow reached.
