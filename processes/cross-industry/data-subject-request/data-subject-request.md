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
---

# Data Subject Request

## Purpose

A person asks to see, correct or erase their personal data; their identity is verified first; the request is answered within 30 days (the privacy team is warned at 25); an erasure is refused where the law requires the data to be kept.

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
| Warn the privacy team | `SendWarn` |

## Scenarios

[data-subject-request.feature](data-subject-request.feature):

- Access: exported
- Correction, late: the team is warned
- Erasure done
- Erasure refused: kept by law
- Identity not verified
