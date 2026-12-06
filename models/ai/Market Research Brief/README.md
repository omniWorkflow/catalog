# Market Research Brief

An AI plans a research brief and three AI researchers work side by side on competitors, pricing and regulation; a fourth pass writes the brief from their notes; an analyst approves it or sends it back with comments for another pass.

Area: AI. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Plan the research | Service `ai.planResearch` |  |
| Research competitors | Service `ai.researchCompetitors` |  |
| Research pricing | Service `ai.researchPricing` |  |
| Research regulation | Service `ai.researchRegulation` |  |
| Write the brief | Service `ai.writeBrief` |  |
| Analyst reviews | Person (Analyst) |  |
| Publish to the library | Service `docs.publish` |  |
| Brief published | End |  |

## Rules

- Approved → Publish when `data.decision == 'approve'`
- Approved → Plan otherwise

## Tests

1 scenarios (`Market Research Brief.feature`), every step and flow reached.
