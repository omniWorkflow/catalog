---
type: workflow
title: "Mortgage Application"
description: "A mortgage is agreed in principle from income and credit, the property is valued while the applicant's documents are checked, the loan-to-value sets the rate tier (over 95% is refused), a solicitor completes, and the funds are released on completion day."
tags: ["mortgage", "banking", "lending", "valuation", "loan to value", "underwriting"]
category: "Industry"
industries: [financial-services]
model: mortgage-application.bpmn
tests: mortgage-application.feature
---

# Mortgage Application

## Purpose

A mortgage is agreed in principle from income and credit, the property is valued while the applicant's documents are checked, the loan-to-value sets the rate tier (over 95% is refused), a solicitor completes, and the funds are released on completion day.

## Industry

[Financial Services](../../../industry-patterns/financial-services.md)

## Performers

- System
- Case Officer
- Solicitor

## Steps

In the model ([mortgage-application.bpmn](mortgage-application.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Agreement in principle | `Principle` |
| Value the property | `Valuation` |
| Check the documents | `Docs` |
| Loan to value, rate tier | `Ltv` |
| Issue the offer | `Offer` |
| Solicitor completes the conveyancing | `Solicitor` |
| Release the funds | `Release` |

## Scenarios

[mortgage-application.feature](mortgage-application.feature):

- Tier A, completed
- Too much for the income
- Valued too low: 97% LTV refused
