# Refund Request

A customer asks for money back: a risky request is reviewed for fraud, a large one needs a supervisor, and the refund goes back to the card or as store credit before the customer is told.

Area: Customer service. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Score the risk | Service `risk.scoreRefund` |  |
| Review for fraud | Person (FraudTeam) |  |
| Refund refused | End |  |
| Approve the refund | Person (Supervisor) |  |
| Refund the card | Service `payments.refundCard` |  |
| Issue store credit | Service `billing.storeCredit` |  |
| Tell the customer | Service `crm.notifyCustomer` |  |
| Refunded | End |  |

## Rules

- Risky → FraudReview when `data.riskScore > 70`
- Legit → Large when `data.legitimate == true`
- Large → Supervisor when `data.amount > 500`
- Approved → Method when `data.decision == 'approve'`
- Method → ToCard when `data.method == 'card'`
- Risky → Large otherwise
- Legit → Rejected otherwise
- Large → Method otherwise
- Approved → Rejected otherwise
- Method → ToCredit otherwise

## Tests

4 scenarios (`Refund Request.feature`), every step and flow reached.
