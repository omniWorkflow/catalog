---
type: workflow
title: "Citizen Complaint"
description: "A citizen complaint is classified as urgent or routine, investigated or routed accordingly, resolved, and closed with a response."
tags: ["citizen complaint", "government", "service request", "investigation", "response"]
category: "Government"
objects: [model/subjects/case/case/case.md, model/subjects/party/party/person.md, model/subjects/document/evidence/communication.md]
industries: [government]
model: citizen-complaint.bpmn
tests: citizen-complaint.feature
---

# Citizen Complaint

## Purpose

A citizen complaint is classified as urgent or routine, investigated or routed accordingly, resolved, and closed with a response.

## Business objects

What it acts on (the first, the one it is about):

- [Case](../../../model/subjects/case/case/case.md)
- [Person](../../../model/subjects/party/party/person.md)
- [Communication](../../../model/subjects/document/evidence/communication.md)

## Industry

Government: no industry pattern yet (`industry-patterns/government.md`).

## Performers

- CaseOfficer
- ServiceCoordinator
- DepartmentOwner

## Steps

In the model ([citizen-complaint.bpmn](citizen-complaint.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Classify complaint | `Classify` |
| Investigate complaint | `Investigate` |
| Respond to citizen | `Respond` |
| Close complaint | `Close` |
| Route to department | `Route` |
| Resolve complaint | `Resolve` |
| Close routine complaint | `RoutineClose` |

## Scenarios

[citizen-complaint.feature](citizen-complaint.feature):

- Urgent complaint investigated
- Routine complaint routed
