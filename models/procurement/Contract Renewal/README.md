# Contract Renewal

Ninety days before a contract ends its owner decides to renew, renegotiate or let it end; a renegotiation that cannot agree terms in time falls back to letting it end; renewals over 100,000 need legal review; the supplier is told the outcome.

Area: Procurement. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Owner decides | Person (ContractOwner) |  |
| Negotiate new terms | Person (Buyer) |  |
| 60 days | Timer |  |
| Legal reviews | Person (Legal) |  |
| Extend the contract | Service `contracts.extend` |  |
| Tell the supplier: renewed | Service `notify.supplier` |  |
| Renewed | End |  |
| Give notice | Service `notify.supplier` |  |
| Ended | End |  |

## Rules

- Choice → Big when `data.decision == 'renew'`
- Choice → Negotiate when `data.decision == 'renegotiate'`
- Agreed → Big when `data.agreed == true`
- Big → Legal when `data.value > 100000`
- Cleared → Extend when `data.legalOk == true`
- Choice → Notice otherwise
- Agreed → Notice otherwise
- Big → Extend otherwise
- Cleared → Negotiate otherwise

## Tests

5 scenarios (`Contract Renewal.feature`), every step and flow reached.
