---
type: workflow
title: "Supplier Payment Run"
description: "The weekly run that pays approved supplier invoices: what is due is selected, the cash is checked, treasury releases the run, the bank file is sent, and a file the bank rejects is corrected and sent again."
tags: ["payment run", "suppliers", "bank file", "treasury", "accounts payable", "approval"]
category: "Finance"
industries: [cross-industry]
model: supplier-payment-run.bpmn
tests: supplier-payment-run.feature
---

# Supplier Payment Run

## Purpose

The weekly run that pays approved supplier invoices: what is due is selected, the cash is checked, treasury releases the run, the bank file is sent, and a file the bank rejects is corrected and sent again.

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
