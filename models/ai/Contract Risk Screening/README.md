# Contract Risk Screening

An incoming contract is read by three AI checks side by side (liability, termination, data protection), each giving a risk from 0 to 10; the highest decides: low is cleared automatically, medium goes to a contract manager, high to legal counsel.

Area: AI. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Liability check | Service `ai.riskLiability` |  |
| Termination check | Service `ai.riskTermination` |  |
| Data protection check | Service `ai.riskPrivacy` |  |
| Highest risk | Rule |  |
| Clear it | Service `contracts.markCleared` |  |
| Cleared | End |  |
| Contract manager reviews | Person (ContractManager) |  |
| Legal counsel reviews | Person (Legal) |  |
| Returned to the counterparty | End |  |

## Rules

- Level → Clear when `data.risk <= 3`
- Level → Manager when `data.risk <= 6`
- Verdict → Clear when `data.decision == 'approve'`
- Level → Counsel otherwise
- Verdict → Returned otherwise

## Tests

3 scenarios (`Contract Risk Screening.feature`), every step and flow reached.
