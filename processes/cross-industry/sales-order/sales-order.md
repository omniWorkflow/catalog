---
type: workflow
title: "Sales Order"
description: "An order is checked against the customer's credit (an order beyond the limit is held for credit control or prepayment), stock is reserved (a shortfall is backordered with the customer's consent), then invoiced and released to the warehouse; an order is released only once a prepayment asked for is paid, and a cancelled order has its stock reservation released and the customer told."
tags: ["sales order", "order to cash", "credit check", "backorder", "invoicing", "fulfilment"]
category: "Sales"
objects: [model/subjects/request/order/order.md, model/subjects/accounts/financial-agreement/limit.md, model/subjects/resource/inventory-item/inventory-item.md, model/subjects/finance/invoice/invoice.md]
industries: [cross-industry]
model: sales-order.bpmn
tests: sales-order.feature
---

# Sales Order

## Purpose

An order is checked against the customer's credit (an order beyond the limit is held for credit control or prepayment), stock is reserved (a shortfall is backordered with the customer's consent), then invoiced and released to the warehouse; an order is released only once a prepayment asked for is paid, and a cancelled order has its stock reservation released and the customer told.

## Business objects

What it acts on (the first, the one it is about):

- [Order](../../../model/subjects/request/order/order.md)
- [Limit](../../../model/subjects/accounts/financial-agreement/limit.md)
- [Inventory Item](../../../model/subjects/resource/inventory-item/inventory-item.md)
- [Invoice](../../../model/subjects/finance/invoice/invoice.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Credit Control
- Finance
- Customer

## Steps

In the model ([sales-order.bpmn](sales-order.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check credit | `Credit` |
| Credit control decides | `Control` |
| Wait for prepayment | `Prepay` |
| Reserve stock | `Reserve` |
| Customer agrees to a backorder | `Consent` |
| Cancel the stock reservation | `CancelReservation` |
| Tell the customer the order is cancelled | `TellCustomer` |
| Invoice | `Invoice` |
| Release to the warehouse | `Release` |

## Scenarios

[sales-order.feature](sales-order.feature):

- Within credit, in stock
- Over the limit, prepaid; short, backordered
- Over the limit, released by credit control; short, the customer cancels
- Prepayment never comes
- Credit control cancels
- Finance records the prepayment as not paid: the order is cancelled
