# AI Refund Assistant

An AI reads a refund request and proposes what to do and how much; it acts on its own only for small refunds it is sure of; anything over 100 or under 90% confidence waits for a supervisor, who approves, changes the amount, or refuses.

Area: AI. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Propose an action | Service `ai.proposeRefund` |  |
| Supervisor decides | Person (Supervisor) |  |
| Refund | Service `payments.refund` |  |
| Tell the customer | Service `notify.customer` |  |
| Refunded | End |  |
| Explain the refusal | Service `notify.refusal` |  |
| Refused | End |  |

## Rules

- Gate → Refund when `data.amount <= 100 && data.confidence >= 0.9`
- Says → Refund when `data.decision == 'approve'`
- Gate → Supervisor otherwise
- Says → TellNo otherwise

## Tests

3 scenarios (`AI Refund Assistant.feature`), every step and flow reached.
