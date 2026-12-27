---
type: workflow
title: "Lead Qualification"
description: "A new lead is enriched with company data and scored on fit and interest"
tags: ["leads", "lead scoring", "sales", "CRM", "nurturing", "qualification"]
category: "Sales"
objects: [model/subjects/party/party/party-role.md, model/subjects/request/request/request.md]
objects-missing: ["lead", "opportunity"]
industries: [cross-industry]
model: lead-qualification.bpmn
tests: lead-qualification.feature
---

# Lead Qualification

## Purpose

A new lead is enriched with company data and scored on fit and interest; a hot lead goes to a sales rep to call within a day (else to the team lead), a warm one to nurturing emails, a cold one is archived; a lead qualified on the call becomes a sales opportunity, one that is not goes back to nurturing.

## Business objects

What it acts on (the first, the one it is about):

- [Party Role](../../../model/subjects/party/party/party-role.md)
- [Request](../../../model/subjects/request/request/request.md)

Not in the canonical model yet: lead, opportunity.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Sales Rep
- Sales Lead

## Steps

In the model ([lead-qualification.bpmn](lead-qualification.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Enrich | `Enrich` |
| Score fit and interest | `Score` |
| Call the lead | `Call` |
| Team lead calls | `Lead` |
| Open an opportunity | `Opportunity` |
| Add to nurturing | `Nurture` |
| Return to nurturing | `Recycle` |
| Archive | `Archive` |

## Scenarios

[lead-qualification.feature](lead-qualification.feature):

- A large referral, called and qualified
- Hot, the rep is slow, the lead finds it is not a fit
- Warm: nurtured
- Cold: archived
- A large referral whose page views are not known is still scored and called
