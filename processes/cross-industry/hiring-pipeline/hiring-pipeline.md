---
type: workflow
title: "Hiring Pipeline"
description: "Filling a vacancy: headcount is approved first, the role is advertised, candidates are screened (no one suitable: advertised again, until the recruiter closes the vacancy), the hiring manager interviews, an offer is made and lapses after a week without an answer (declined or lapsed: the hiring manager chooses again or stops), and the new hire is created."
tags: ["recruitment", "hiring", "interviews", "job offer", "candidates", "HR"]
category: "HR"
objects: [model/subjects/workforce/position/position.md, model/subjects/workforce/position/job.md, model/subjects/party/party/person.md, model/subjects/workforce/worker/employment.md]
objects-missing: ["job requisition", "offer"]
industries: [cross-industry]
model: hiring-pipeline.bpmn
tests: hiring-pipeline.feature
audit-accepted: ["M5 Lapsed: after a declined or lapsed offer the hiring manager decides each round, offering to another candidate or stopping with no hire", "M5 AnyShortlisted: the recruiter decides each round to advertise again or to close the vacancy"]
---

# Hiring Pipeline

## Purpose

Filling a vacancy: headcount is approved first, the role is advertised, candidates are screened (no one suitable: advertised again, until the recruiter closes the vacancy), the hiring manager interviews, an offer is made and lapses after a week without an answer (declined or lapsed: the hiring manager chooses again or stops), and the new hire is created.

## Business objects

What it acts on (the first, the one it is about):

- [Position](../../../model/subjects/workforce/position/position.md)
- [Job](../../../model/subjects/workforce/position/job.md)
- [Person](../../../model/subjects/party/party/person.md)
- [Employment](../../../model/subjects/workforce/worker/employment.md)

Not in the canonical model yet: job requisition, offer.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Finance
- Recruiter
- Hiring Manager

## Steps

In the model ([hiring-pipeline.bpmn](hiring-pipeline.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Approve the headcount | `GetHeadcount` |
| Tell the hiring manager | `TellCancelled` |
| Advertise the role | `Advertise` |
| Screen candidates | `Screen` |
| Interview | `Interview` |
| Send the offer | `MakeOffer` |
| Record the answer | `AwaitAnswer` |
| Create the employee | `CreateEmployee` |

## Scenarios

[hiring-pipeline.feature](hiring-pipeline.feature):

- Approved, shortlisted, offered, accepted
- Headcount refused
- Granted, advertised twice; the offer lapses, the next is declined, then no hire
- Nobody suitable after advertising again: the recruiter closes the vacancy
