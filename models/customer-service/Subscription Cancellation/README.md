# Subscription Cancellation

A subscriber cancels: one leaving over price after a year or more is offered a discount first; otherwise the subscription ends, the unused days are refunded, and the cancellation is confirmed.

Area: Customer service. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Offer a discount? | Rule |  |
| Make the retention offer | Person (RetentionAgent) |  |
| Apply the discount | Service `billing.applyDiscount` |  |
| Customer kept | End |  |
| Work out the refund | Rule |  |
| End the subscription | Service `billing.cancelSubscription` |  |
| Refund the unused days | Service `payments.refund` |  |
| Confirm the cancellation | Service `crm.confirmCancellation` |  |
| Cancelled | End |  |

## Rules

- Offer → Retention when `data.offer == true`
- Kept → Discount when `data.accepted == true`
- AnyRefund → Refund when `data.refund > 0`
- Offer → Prorate otherwise
- Kept → Prorate otherwise
- AnyRefund → Confirm otherwise

## Tests

3 scenarios (`Subscription Cancellation.feature`), every step and flow reached.
