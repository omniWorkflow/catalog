---
type: workflow
title: "Customer Identity Verification"
description: "A new bank customer's identity document is verified while they are screened against sanctions and politically exposed persons"
tags: ["KYC", "banking", "identity verification", "sanctions", "PEP", "due diligence"]
category: "Industry"
objects: [model/subjects/accounts/due-diligence-case/due-diligence-case.md, model/subjects/accounts/due-diligence-case/screening-result.md, model/subjects/accounts/due-diligence-case/beneficial-ownership.md, model/subjects/party/party/customer.md, model/subjects/accounts/financial-agreement/account.md]
industries: [financial-services]
model: customer-identity-verification.bpmn
tests: customer-identity-verification.feature
---

# Customer Identity Verification

## Purpose

A new bank customer's identity document is verified while they are screened against sanctions and politically exposed persons; a business customer also declares its owners; a risk rating decides: low opens the account, medium needs a second document, high goes to enhanced due diligence by compliance. A check that returns no result counts against the customer (no screening result or document score: high; a business with no owner count: medium). A failed extra check declines the application, and the applicant is told.

## Business objects

What it acts on (the first, the one it is about):

- [Due Diligence Case](../../../model/subjects/accounts/due-diligence-case/due-diligence-case.md)
- [Screening Result](../../../model/subjects/accounts/due-diligence-case/screening-result.md)
- [Beneficial Ownership](../../../model/subjects/accounts/due-diligence-case/beneficial-ownership.md)
- [Customer](../../../model/subjects/party/party/customer.md)
- [Account](../../../model/subjects/accounts/financial-agreement/account.md)

## Industry

[Financial Services](../../../industry-patterns/financial-services.md)

## Performers

- System
- Applicant
- Onboarding
- Compliance

## Steps

In the model ([customer-identity-verification.bpmn](customer-identity-verification.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Verify the identity document | `IdCheck` |
| Sanctions and PEP screening | `Screen` |
| Declare the owners | `Owners` |
| Risk rating | `Rate` |
| Second document | `SecondDoc` |
| Enhanced due diligence | `Edd` |
| Tell the applicant it is declined | `TellDeclined` |
| Record the extra checks | `Record` |
| Open the account | `Open` |

## Scenarios

[customer-identity-verification.feature](customer-identity-verification.feature):

- A person, low risk
- A business with many owners: a second document
- A politically exposed person: compliance declines
- A sanctions hit
- The document check returns no score: enhanced due diligence, not opened at once
- The screening returns nothing: enhanced due diligence, not opened at once
- A business that declares no owner count: a second document
