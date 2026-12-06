# Lead Qualification

A new lead is enriched with company data and scored on fit and interest; a hot lead goes to a sales rep to call within a day (else to the team lead), a warm one to nurturing emails, a cold one is archived; a rep who qualifies it opens an opportunity.

Area: Sales. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Enrich | Service `crm.enrichLead` |  |
| Score fit and interest | Rule |  |
| Call the lead | Person (SalesRep) |  |
| One day | Timer |  |
| Team lead calls | Person (SalesLead) |  |
| Open an opportunity | Service `crm.createOpportunity` |  |
| Opportunity opened | End |  |
| Add to nurturing | Service `marketing.nurture` |  |
| Nurturing | End |  |
| Return to nurturing | Service `marketing.nurture` |  |
| Back in nurturing | End |  |
| Archive | Service `crm.archiveLead` |  |
| Archived | End |  |

## Rules

- Temperature → Call when `data.score >= 60`
- Temperature → Nurture when `data.score >= 30`
- Qualified → Opportunity when `data.qualified == true`
- Temperature → Archive otherwise
- Qualified → Recycle otherwise

## Tests

4 scenarios (`Lead Qualification.feature`), every step and flow reached.
