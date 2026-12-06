# Quality Inspection

A finished batch is inspected against its specification; a pass is released; a minor defect can be reworked once and re-inspected; a major one, or a second failure, goes to the quality manager to scrap or release under a concession, and a scrap opens a corrective action.

Area: Operations. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Inspect | Person (Inspector) |  |
| Count the inspections | Rule |  |
| Rework | Person (Production) |  |
| Quality manager decides | Person (QualityManager) |  |
| Scrap the batch | Service `mes.scrap` |  |
| Corrective action | Person (QualityEngineer) |  |
| Scrapped | End |  |
| Release the batch | Service `mes.release` |  |
| Released | End |  |

## Rules

- Result → Release when `data.result == 'pass'`
- Result → Again when `data.result == 'minor'`
- Again → Rework when `data.inspections == 1`
- Disposition → Scrap when `data.disposition == 'scrap'`
- Result → Manager otherwise
- Again → Manager otherwise
- Disposition → Release otherwise

## Tests

4 scenarios (`Quality Inspection.feature`), every step and flow reached.
