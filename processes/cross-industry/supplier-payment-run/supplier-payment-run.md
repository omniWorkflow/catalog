---
type: workflow
title: "Supplier Payment Run"
description: "A payment run, started for its run date, that pays approved supplier invoices: what is due is selected, the cash is checked, treasury releases the run, the bank file is sent, and a file the bank rejects is corrected and sent again, or the run is held when accounts payable cannot correct it."
tags: ["payment run", "suppliers", "bank file", "treasury", "accounts payable", "approval"]
category: "Finance"
objects: [model/subjects/finance/payment/payment.md, model/subjects/finance/invoice/invoice.md, model/subjects/finance/payment/payment-allocation.md]
objects-missing: ["payment run"]
industries: [cross-industry]
model: supplier-payment-run.bpmn
tests: supplier-payment-run.feature
audit-accepted: ["M5 FileFixed: accounts payable (FixFile) decides each round whether the rejected file is corrected; only a corrected file is sent again, and one it cannot correct holds the run (FileFixed)"]
---

# Supplier Payment Run

## Purpose

A payment run, started for its run date, that pays approved supplier invoices: what is due is selected, the cash is checked, treasury releases the run, the bank file is sent, and a file the bank rejects is corrected and sent again, or the run is held when accounts payable cannot correct it.

## Business objects

What it acts on (the first, the one it is about):

- [Payment](../../../model/subjects/finance/payment/payment.md)
- [Invoice](../../../model/subjects/finance/invoice/invoice.md)
- [Payment Allocation](../../../model/subjects/finance/payment/payment-allocation.md)

Not in the canonical model yet: payment run.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Treasury
- Accounts Payable

## Steps

In the model ([supplier-payment-run.bpmn](supplier-payment-run.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Select invoices due | `SelectDue` |
| Read the cash position | `CashPosition` |
| Is it covered? | `Cover` |
| Choose what to pay now | `Prioritise` |
| Release the run | `Release` |
| Send the bank file | `SendFile` |
| Correct the rejected payments | `FixFile` |
| Send remittance advice | `Remit` |

## Scenarios

[supplier-payment-run.feature](supplier-payment-run.feature):

- Covered, released, accepted: paid
- Nothing due
- Short of cash: treasury trims the run, then holds it
- The bank rejects the file; corrected, it is accepted
- The bank rejects the file and it cannot be corrected: held
