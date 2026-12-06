---
type: workflow
title: "Online Checkout Payment"
description: "A web checkout authorises the card, reserves the stock, then captures the money"
tags: ["payments", "checkout", "saga", "compensation", "card authorisation", "e-commerce"]
category: "Finance"
objects: [model/subjects/request/order/order.md, model/subjects/finance/payment/payment-authorization.md, model/subjects/finance/payment/payment.md, model/subjects/resource/inventory-item/inventory-item.md]
industries: [e-commerce]
model: online-checkout-payment.bpmn
tests: online-checkout-payment.feature
---

# Online Checkout Payment

## Purpose

A web checkout authorises the card, reserves the stock, then captures the money; each later failure undoes what went before: no stock voids the authorisation, a failed capture releases the stock and voids it, and the customer is told why.

## Business objects

What it acts on (the first, the one it is about):

- [Order](../../../model/subjects/request/order/order.md)
- [Payment Authorization](../../../model/subjects/finance/payment/payment-authorization.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)
- [Inventory Item](../../../model/subjects/resource/inventory-item/inventory-item.md)

## Industry

[E Commerce](../../../industry-patterns/e-commerce.md)

## Steps

In the model ([online-checkout-payment.bpmn](online-checkout-payment.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Authorise the card | `Authorise` |
| Ask for another card | `TellDeclined` |
| Reserve the stock | `Reserve` |
| Capture the money | `Capture` |
| Release the stock | `Release` |
| Void the authorisation | `Void` |
| Tell the customer | `TellFailed` |
| Confirm the order | `Confirm` |

## Scenarios

[online-checkout-payment.feature](online-checkout-payment.feature):

- Paid
- Card declined: nothing to undo
- Out of stock: the authorisation is voided
- Capture fails: stock released, authorisation voided
