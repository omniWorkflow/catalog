# Supplier Onboarding

A new supplier is screened against sanctions lists, sends its tax and bank details, which finance verifies by calling back; a supplier for a critical category also has its security questionnaire reviewed; then it is set up in the ERP.

Area: Procurement. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Sanctions screening | Service `compliance.screen` |  |
| Blocked | End |  |
| Supplier sends its details | Person (Supplier) |  |
| 30 days | Timer |  |
| Abandoned | End |  |
| Verify the bank by a call | Person (Finance) |  |
| Review the security questionnaire | Person (InfoSec) |  |
| No review needed | Rule |  |
| Supplier corrects | Person (Supplier) |  |
| Finance rechecks the correction | Person (Finance) |  |
| Not onboarded | End |  |
| Set up in the ERP | Service `erp.createSupplier` |  |
| Supplier active | End |  |

## Rules

- Clear → Blocked when `data.sanctioned == true`
- Critical → Security when `data.category == 'it-critical'`
- AllOk → Create when `data.bankOk == true && data.securityOk == true`
- Corrected → Create when `data.corrected == true`
- Clear → Details otherwise
- Critical → NoReview otherwise
- AllOk → Fix otherwise
- Corrected → NotOnboarded otherwise

## Tests

5 scenarios (`Supplier Onboarding.feature`), every step and flow reached.
