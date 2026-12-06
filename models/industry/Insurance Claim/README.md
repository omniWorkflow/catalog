# Insurance Claim

A claim is checked against the policy (cover and excess); a small clean claim is paid at once; a larger one is assessed by an adjuster, a fraud flag goes to investigation first; the payment is the loss less the excess, and the customer may appeal a refusal once.

Area: Industry. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Check the policy | Service `policy.cover` |  |
| Refuse the claim | Service `notify.claimRefused` |  |
| Customer may appeal | Person (Customer) |  |
| Count the appeal | Rule |  |
| Claims manager reviews | Person (ClaimsManager) |  |
| Closed, not paid | End |  |
| Investigate | Person (FraudInvestigator) |  |
| Adjuster assesses | Person (Adjuster) |  |
| Less the excess | Rule |  |
| Pay the claim | Service `payments.payClaim` |  |
| Paid | End |  |

## Rules

- Covered → Fraud when `data.covered == true`
- Appeals → Count when `data.appeal == true && !data.appeals`
- Fraud → Investigate when `data.fraudFlag == true`
- Genuine → Size when `data.genuine == true`
- Size → Adjust when `data.loss > 2000`
- Covered → Refuse otherwise
- Appeals → Closed otherwise
- Fraud → Size otherwise
- Genuine → Refuse otherwise
- Size → Settle otherwise

## Tests

4 scenarios (`Insurance Claim.feature`), every step and flow reached.
