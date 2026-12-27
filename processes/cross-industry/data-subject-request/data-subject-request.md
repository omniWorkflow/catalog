---
type: workflow
title: "Data Subject Request"
description: "A person asks to see, correct or erase their personal data"
tags: ["GDPR", "privacy", "data subject access request", "erasure", "compliance", "deadline"]
category: "Industry"
objects: [model/subjects/request/request/request.md, model/subjects/information/consent/consent.md, model/subjects/information/system/system-of-record-assignment.md, model/subjects/party/party/person.md]
industries: [cross-industry]
model: data-subject-request.bpmn
tests: data-subject-request.feature
audit-accepted: ["M6 Correct: correcting the records is the request itself being carried out (the person asked for the correction), not work sent back after a rejection; the privacy team sees the result when it replies to the person"]
---

# Data Subject Request

## Purpose

A person asks to see, correct or erase their personal data; their identity is verified first, and a person who cannot be verified is told the request is closed; the request is answered within 30 days of its arrival (the privacy team is warned at 25, and at 30 an unanswered request is escalated to the data protection officer); an erasure is refused where the law requires the data to be kept.

## Business objects

What it acts on (the first, the one it is about):

- [Request](../../../model/subjects/request/request/request.md)
- [Consent](../../../model/subjects/information/consent/consent.md)
- [System of Record Assignment](../../../model/subjects/information/system/system-of-record-assignment.md)
- [Person](../../../model/subjects/party/party/person.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Privacy Team
- System
- Data Owner

## Steps

In the model ([data-subject-request.bpmn](data-subject-request.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Verify identity | `Verify` |
| Export their data | `Export` |
| Correct the records | `Correct` |
| Check legal holds | `Holds` |
| Erase | `Erase` |
| Refusal reason | `Refuse` |
| Reply to the person | `Reply` |
| Tell the person: not verified | `TellUnverified` |
| Warn the privacy team | `SendWarn` |
| Escalate the overdue request | `EscalateOverdue` |

## Scenarios

[data-subject-request.feature](data-subject-request.feature):

- Access: exported
- Correction, late: the team is warned
- Erasure done
- Erasure refused: kept by law
- Identity not verified: the person is told
- Still verifying at 25 days, unanswered at 30: warned, then escalated
