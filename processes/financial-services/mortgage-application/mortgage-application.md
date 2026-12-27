---
type: workflow
title: "Mortgage Application"
description: "A mortgage is agreed in principle when the loan is at most 4.5 times the income, the property is valued while the applicant's documents are checked, the loan-to-value sets the rate tier (over 95%, or documents not in order, is refused, and the applicant is told), a solicitor completes and sets the completion date, and the funds are released for that date."
tags: ["mortgage", "banking", "lending", "valuation", "loan to value", "underwriting"]
category: "Industry"
objects: [model/subjects/request/request/application.md, model/subjects/accounts/credit-facility/loan.md, model/subjects/accounts/credit-facility/collateral.md, model/subjects/document/evidence/evidence.md, model/subjects/finance/payment/payment.md]
objects-missing: ["property valuation"]
industries: [financial-services]
model: mortgage-application.bpmn
tests: mortgage-application.feature
---

# Mortgage Application

## Purpose

A mortgage is agreed in principle when the loan is at most 4.5 times the income, the property is valued while the applicant's documents are checked, the loan-to-value sets the rate tier (over 95%, or documents not in order, is refused, and the applicant is told), a solicitor completes and sets the completion date, and the funds are released for that date.

## Business objects

What it acts on (the first, the one it is about):

- [Application](../../../model/subjects/request/request/application.md)
- [Loan](../../../model/subjects/accounts/credit-facility/loan.md)
- [Collateral](../../../model/subjects/accounts/credit-facility/collateral.md)
- [Evidence](../../../model/subjects/document/evidence/evidence.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

Not in the canonical model yet: property valuation.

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
| Tell the applicant it is refused | `TellRefused` |

## Scenarios

[mortgage-application.feature](mortgage-application.feature):

- Tier A, completed
- Too much for the income
- Valued too low: 97% LTV refused
- Documents not in order: refused
