---
type: workflow
title: "Customer Identity Verification"
description: "A new bank customer's identity document is verified while they are screened against sanctions and politically exposed persons"
tags: ["KYC", "banking", "identity verification", "sanctions", "PEP", "due diligence"]
category: "Industry"
industries: [financial-services]
model: customer-identity-verification.bpmn
tests: customer-identity-verification.feature
---

# Customer Identity Verification

## Purpose

A new bank customer's identity document is verified while they are screened against sanctions and politically exposed persons; a business customer also declares its owners; a risk rating decides: low opens the account, medium needs a second document, high goes to enhanced due diligence by compliance.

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
| Record the extra checks | `Record` |
| Open the account | `Open` |

## Scenarios

[customer-identity-verification.feature](customer-identity-verification.feature):

- A person, low risk
- A business with many owners: a second document
- A politically exposed person: compliance declines
- A sanctions hit
