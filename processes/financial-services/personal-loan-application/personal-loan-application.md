---
type: workflow
title: "Personal Loan Application"
description: "A loan application is credit-scored and its affordability worked out (repayments no more than 35% of income)"
tags: ["loan", "banking", "credit score", "affordability", "underwriting", "lending"]
category: "Industry"
objects: [model/subjects/request/request/application.md, model/subjects/accounts/credit-facility/loan.md, model/subjects/accounts/credit-facility/repayment-schedule.md, model/subjects/document/evidence/evidence.md]
objects-missing: ["credit score"]
industries: [financial-services]
model: personal-loan-application.bpmn
tests: personal-loan-application.feature
audit-accepted: ["M5 Documents: the underwriter decides each round whether to ask for payslips again, approve or decline; asking again is their call"]
---

# Personal Loan Application

## Purpose

A loan application is credit-scored and its affordability worked out (the repayment at the standard 9% rate as a share of income); a score under 500 or repayments over 50% of income are declined, a score of 700 or more with repayments of at most 35% approved; a clear case is decided automatically, a borderline one by an underwriter who may ask for documents; a declined applicant gets a decline letter; an offer is signed within 14 days and the money paid out.

## Business objects

What it acts on (the first, the one it is about):

- [Application](../../../model/subjects/request/request/application.md)
- [Loan](../../../model/subjects/accounts/credit-facility/loan.md)
- [Repayment Schedule](../../../model/subjects/accounts/credit-facility/repayment-schedule.md)
- [Evidence](../../../model/subjects/document/evidence/evidence.md)

Not in the canonical model yet: credit score.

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
