# Subscription Renewal

Sixty days before a subscription renews, its health is scored from usage and support history; a healthy one renews automatically with notice, an at-risk one goes to its account manager for a renewal call, which renews (maybe at a new price) or records the churn.

Area: Sales. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Pull usage and tickets | Service `saas.health` |  |
| Health score | Rule |  |
| Send the renewal notice | Service `notify.renewalNotice` |  |
| Renewal call | Person (AccountManager) |  |
| Renew | Service `billing.renew` |  |
| Renewed | End |  |
| Record the churn | Service `crm.recordChurn` |  |
| Churned | End |  |

## Rules

- AtRisk → Notice when `data.health >= 50`
- Outcome → Renew when `data.outcome == 'renew'`
- AtRisk → Call otherwise
- Outcome → Churn otherwise

## Tests

3 scenarios (`Subscription Renewal.feature`), every step and flow reached.
