---
type: workflow
title: "New Starter Onboarding"
description: "When an offer is accepted the starter's accounts, equipment and payroll record are set up side by side (an office starter also gets a desk and a pass, a remote one has the laptop posted)"
tags: ["onboarding", "new hire", "equipment", "accounts", "payroll", "induction"]
category: "HR"
objects: [model/subjects/workforce/worker/employment.md, model/subjects/party/party/person.md, model/subjects/resource/equipment-model/equipment.md, model/subjects/information/consent/access-restriction.md]
industries: [cross-industry]
model: new-starter-onboarding.bpmn
tests: new-starter-onboarding.feature
---

# New Starter Onboarding

## Purpose

When an offer is accepted the starter's accounts, equipment and payroll record are set up side by side (an office starter also gets a desk and a pass, a remote one has the laptop posted); on day one the manager runs the induction and names a buddy; 30 days after the induction a check-in closes it.

## Business objects

What it acts on (the first, the one it is about):

- [Employment](../../../model/subjects/workforce/worker/employment.md)
- [Person](../../../model/subjects/party/party/person.md)
- [Equipment](../../../model/subjects/resource/equipment-model/equipment.md)
- [Access Restriction](../../../model/subjects/information/consent/access-restriction.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- ITSupport
- Facilities
- Manager
- HR

## Steps

In the model ([new-starter-onboarding.bpmn](new-starter-onboarding.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Create the accounts | `Accounts` |
| Add to payroll | `Payroll` |
| Post the laptop | `Post` |
| Desk, pass and laptop | `Desk` |
| Day-one induction | `Induction` |
| 30 days (wait after the induction) | `ThirtyDays` |
| 30-day check-in | `CheckIn` |
| HR follows up | `HrFollowUp` |

## Scenarios

[new-starter-onboarding.feature](new-starter-onboarding.feature):

- Office starter, settles in
- Remote starter, HR follows up
