---
type: workflow
title: "Invoice Intake"
description: "A supplier invoice arrives by email"
tags: ["accounts payable", "invoice capture", "OCR", "PO matching", "three-way match", "coding"]
category: "Finance"
objects: [model/subjects/finance/invoice/invoice.md, model/subjects/request/order/order.md, model/subjects/accounting/ledger-account/payable.md]
industries: [cross-industry]
model: invoice-intake.bpmn
tests: invoice-intake.feature
---

# Invoice Intake

## Purpose

A supplier invoice arrives by email; its fields are read automatically, and a clerk confirms them when the reading is unsure; an invoice quoting a purchase order is matched to it (a mismatch goes to the buyer), one without is coded by the budget holder; then it is posted for payment.

## Business objects

What it acts on (the first, the one it is about):

- [Invoice](../../../model/subjects/finance/invoice/invoice.md)
- [Order](../../../model/subjects/request/order/order.md)
- [Payable](../../../model/subjects/accounting/ledger-account/payable.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Payables Clerk
- Buyer
- Budget Holder

## Steps

In the model ([invoice-intake.bpmn](invoice-intake.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Read the fields | `Read` |
| Clerk confirms the fields | `Confirm` |
| Match to the PO | `Match` |
| Buyer resolves the mismatch | `Buyer` |
| Dispute with the supplier | `Dispute` |
| Budget holder codes it | `Code` |
| Post for payment | `Post` |

## Scenarios

[invoice-intake.feature](invoice-intake.feature):

- Read cleanly and matched
- Unsure reading confirmed; no PO, coded
- Mismatch accepted by the buyer
- Mismatch disputed
- The reading returns no PO at all: the budget holder codes it
