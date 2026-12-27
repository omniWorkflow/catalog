---
type: workflow
title: "Data Breach Response"
description: "A suspected breach is contained first, then assessed"
tags: ["data breach", "incident response", "GDPR", "72 hours", "security", "regulator"]
category: "IT"
objects: [model/subjects/case/case/incident.md, model/subjects/information/consent/audit-event.md, model/subjects/party/party/person.md, model/subjects/document/evidence/communication.md]
industries: [cross-industry]
model: data-breach-response.bpmn
tests: data-breach-response.feature
---

# Data Breach Response

## Purpose

A suspected breach is contained first, then assessed; one involving personal data must be reported to the regulator within 72 hours of its confirmation (the data protection officer is warned at 48; at 72 the late report is escalated to senior management, and the report still made with the reasons for the delay), and the people affected are told when the risk to them is high; a review follows every confirmed breach.

## Business objects

What it acts on (the first, the one it is about):

- [Incident](../../../model/subjects/case/case/incident.md)
- [Audit Event](../../../model/subjects/information/consent/audit-event.md)
- [Person](../../../model/subjects/party/party/person.md)
- [Communication](../../../model/subjects/document/evidence/communication.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Security Team
- DPO
- System

## Steps

In the model ([data-breach-response.bpmn](data-breach-response.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Contain it | `Contain` |
| Assess it | `Assess` |
| Report to the regulator | `Notify` |
| Warn the DPO | `WarnDpo` |
| Escalate the late report | `EscalateLate` |
| Tell those affected | `TellPeople` |
| Review what happened | `Review` |

## Scenarios

[data-breach-response.feature](data-breach-response.feature):

- A false alarm
- Personal data, high risk: reported late in the window, people told
- Personal data, low risk: reported, nobody told
- No personal data: straight to review
- Not reported within 72 hours: escalated, then reported late
