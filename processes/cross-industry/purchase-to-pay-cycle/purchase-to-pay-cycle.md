---
type: workflow
title: "Purchase-to-Pay Cycle"
description: "From a request to buy, through budget, ordering and receipt, to paying the supplier: spend within budget goes straight to an order, the rest needs its budget owner"
tags: ["procure to pay", "purchasing", "goods receipt", "invoice", "payment", "accounts payable"]
category: "Finance"
objects: [model/subjects/request/request/request.md, model/subjects/request/order/order.md, model/subjects/fulfillment/fulfillment/delivery.md, model/subjects/finance/invoice/invoice.md, model/subjects/finance/payment/payment.md]
industries: [cross-industry]
model: purchase-to-pay-cycle.bpmn
tests: purchase-to-pay-cycle.feature
---

# Purchase-to-Pay Cycle

## Purpose

From a request to buy, through budget, ordering and receipt, to paying the supplier: spend within budget goes straight to an order, the rest needs its budget owner; goods received are matched to what was ordered before anyone is paid, and never for more than was ordered; a declined requester is told, and a cancelled order is cancelled with the supplier.

## Business objects

What it acts on (the first, the one it is about):

- [Request](../../../model/subjects/request/request/request.md)
- [Order](../../../model/subjects/request/order/order.md)
- [Delivery](../../../model/subjects/fulfillment/fulfillment/delivery.md)
- [Invoice](../../../model/subjects/finance/invoice/invoice.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Budget Owner
- Warehouse
- Accounts Payable

## Steps

In the model ([purchase-to-pay-cycle.bpmn](purchase-to-pay-cycle.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Work out the total | `Total` |
| Check the budget | `CheckBudget` |
| Approve the spend | `ApproveSpend` |
| Tell the requester | `TellRequester` |
| Raise the purchase order | `RaiseOrder` |
| Record what arrived | `ReceiveGoods` |
| Chase the supplier | `ChaseSupplier` |
| Match receipt to order | `Match` |
| Resolve the difference | `Resolve` |
| Cancel the order | `CancelOrder` |
| Pay for what arrived | `Reprice` |
| Pay the supplier | `PaySupplier` |

## Scenarios

[purchase-to-pay-cycle.feature](purchase-to-pay-cycle.feature):

- Within budget, all of it arrives: paid
- Over budget, approved; part arrives and is paid for
- Over budget, the owner declines
- Late delivery is chased; a short delivery cancels the order
- More arrives than was ordered: only what was ordered is paid for
