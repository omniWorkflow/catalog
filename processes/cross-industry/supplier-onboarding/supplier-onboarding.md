---
type: workflow
title: "Supplier Onboarding"
description: "A new supplier is screened against sanctions lists, sends its tax and bank details, which finance verifies by calling back"
tags: ["vendor onboarding", "suppliers", "sanctions", "bank verification", "security questionnaire", "procurement"]
category: "Procurement"
objects: [model/subjects/party/customer-account/supplier-account.md, model/subjects/party/party/organization.md, model/subjects/accounts/due-diligence-case/screening-result.md, model/subjects/party/contact-mechanism/contact-mechanism.md]
industries: [cross-industry]
model: supplier-onboarding.bpmn
tests: supplier-onboarding.feature
---

# Supplier Onboarding

## Purpose

A new supplier is screened against sanctions lists, sends its tax and bank details, which finance verifies by calling back; a supplier for a critical category also has its security questionnaire reviewed; a supplier that fails either check has one chance (30 days) to correct, and the corrected details go through the same checks again; only a supplier that passes them is set up in the ERP.

## Business objects

What it acts on (the first, the one it is about):

- [Supplier Account](../../../model/subjects/party/customer-account/supplier-account.md)
- [Organization](../../../model/subjects/party/party/organization.md)
- [Screening Result](../../../model/subjects/accounts/due-diligence-case/screening-result.md)
- [Contact Mechanism](../../../model/subjects/party/contact-mechanism/contact-mechanism.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Supplier
- Finance
- Info Sec

## Steps

In the model ([supplier-onboarding.bpmn](supplier-onboarding.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Sanctions screening | `Screen` |
| Supplier sends its details | `Details` |
| Verify the bank by a call | `Callback` |
| Review the security questionnaire | `Security` |
| No review needed | `NoReview` |
| Supplier corrects | `Fix` |
| Count the correction | `CountCorrection` |
| Set up in the ERP | `Create` |

## Scenarios

[supplier-onboarding.feature](supplier-onboarding.feature):

- A goods supplier, verified
- IT-critical: the bank call fails, corrected
- IT-critical: the security answers will not do, and the corrected ones are reviewed again
- IT-critical: the security answers will not do; corrected, they pass the review
- The bank call fails again after the correction: not onboarded
- Never sends its correction: not onboarded
- Sanctioned
- Never sends its details
