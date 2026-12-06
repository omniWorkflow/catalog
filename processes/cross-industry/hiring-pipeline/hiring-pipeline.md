---
type: workflow
title: "Hiring Pipeline"
description: "Filling a vacancy: headcount is approved first, the role is advertised, candidates are screened (no one suitable: advertised again), the hiring manager interviews, an offer is made and lapses after a week without an answer, and the new hire is created."
tags: ["recruitment", "hiring", "interviews", "job offer", "candidates", "HR"]
category: "HR"
industries: [cross-industry]
model: hiring-pipeline.bpmn
tests: hiring-pipeline.feature
---

# Hiring Pipeline

## Purpose

Filling a vacancy: headcount is approved first, the role is advertised, candidates are screened (no one suitable: advertised again), the hiring manager interviews, an offer is made and lapses after a week without an answer, and the new hire is created.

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
