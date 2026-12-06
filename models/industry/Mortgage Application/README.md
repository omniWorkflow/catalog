# Mortgage Application

A mortgage is agreed in principle from income and credit, the property is valued while the applicant's documents are checked, the loan-to-value sets the rate tier (over 95% is refused), a solicitor completes, and the funds are released on completion day.

Area: Industry. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Agreement in principle | Rule |  |
| Refused | End |  |
| Value the property | Service `valuation.order` |  |
| Check the documents | Person (CaseOfficer) |  |
| Loan to value, rate tier | Rule |  |
| Issue the offer | Service `mortgage.offer` |  |
| Solicitor completes the conveyancing | Person (Solicitor) |  |
| Release the funds | Service `core.releaseFunds` |  |
| Completed | End |  |

## Rules

- Aip → Split when `data.inPrinciple == true`
- Lend → Offer when `data.docsOk == true && data.tier != 'none'`
- Aip → Refused otherwise
- Lend → Refused otherwise

## Tests

3 scenarios (`Mortgage Application.feature`), every step and flow reached.
