---
type: workflow
title: "License Renewal"
description: "A license renewal checks eligibility, routes eligible renewals for review, and issues an approved renewal"
tags: ["license renewal", "government", "eligibility", "compliance", "issuance"]
category: "Government"
objects: [model/subjects/request/request/application.md, model/subjects/agreement/agreement/entitlement.md, model/subjects/case/decision/decision.md]
objects-missing: ["licence"]
industries: [government]
model: license-renewal.bpmn
tests: license-renewal.feature
---

# License Renewal

## Purpose

A license renewal checks eligibility, routes eligible renewals for review, and issues an approved renewal; ineligible or rejected renewals are closed.

## Business objects

What it acts on (the first, the one it is about):

- [Application](../../../model/subjects/request/request/application.md)
- [Entitlement](../../../model/subjects/agreement/agreement/entitlement.md)
- [Decision](../../../model/subjects/case/decision/decision.md)

Not in the canonical model yet: licence.

## Industry

Government: no industry pattern yet (`industry-patterns/government.md`).

## Performers

- LicensingOfficer

## Steps

In the model ([license-renewal.bpmn](license-renewal.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Validate renewal eligibility | `Eligibility` |
| Review license renewal | `Review` |
| Issue renewed license | `Issue` |

## Scenarios

[license-renewal.feature](license-renewal.feature):

- Eligible renewal approved
- Eligible renewal rejected
- Holder ineligible
