---
type: workflow
title: "Personal Loan Application"
description: "A loan application is credit-scored and its affordability worked out (repayments no more than 35% of income)"
tags: ["loan", "banking", "credit score", "affordability", "underwriting", "lending"]
category: "Industry"
industries: [financial-services]
model: personal-loan-application.bpmn
tests: personal-loan-application.feature
---

# Personal Loan Application

## Purpose

A loan application is credit-scored and its affordability worked out (repayments no more than 35% of income); a clear case is decided automatically, a borderline one by an underwriter who may ask for documents; an offer is signed within 14 days and the money paid out.

## Industry

[Financial Services](../../../industry-patterns/financial-services.md)

## Performers

- System
- Underwriter
- Applicant

## Steps

In the model ([personal-loan-application.bpmn](personal-loan-application.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Credit score | `Bureau` |
| Affordability | `Afford` |
| Underwriter decides | `Underwrite` |
| Applicant uploads payslips | `Documents` |
| Send the decline letter | `Decline` |
| Applicant signs the offer | `Offer` |
| Pay out | `Payout` |

## Scenarios

[personal-loan-application.feature](personal-loan-application.feature):

- Clear approval, signed, paid out
- Clear decline: unaffordable
- Borderline: documents asked, then approved; the offer lapses
- Borderline: the underwriter declines
- Approved, the applicant does not sign
