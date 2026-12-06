# Online Checkout Payment

A web checkout authorises the card, reserves the stock, then captures the money; each later failure undoes what went before: no stock voids the authorisation, a failed capture releases the stock and voids it, and the customer is told why.

Area: Finance. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Authorise the card | Service `psp.authorise` |  |
| Card declined | On error |  |
| Ask for another card | Service `notify.cardDeclined` |  |
| Card declined | End |  |
| Reserve the stock | Service `inventory.reserveCart` |  |
| Out of stock | On error |  |
| Capture the money | Service `psp.capture` |  |
| Capture failed | On error |  |
| Release the stock | Service `inventory.release` |  |
| Void the authorisation | Service `psp.void` |  |
| Tell the customer | Service `notify.checkoutFailed` |  |
| Checkout undone | End |  |
| Confirm the order | Service `notify.orderConfirmed` |  |
| Paid | End |  |

## Rules


## Tests

4 scenarios (`Online Checkout Payment.feature`), every step and flow reached.
