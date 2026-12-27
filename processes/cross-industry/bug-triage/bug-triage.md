---
type: workflow
title: "Bug Triage"
description: "A reported bug is checked for duplicates, reproduced, given a severity (a critical one pages the on-call engineer at once), fixed, and verified by the reporter before it is closed"
tags: ["bugs", "defects", "triage", "QA", "software", "issue tracking"]
category: "IT"
objects: [model/subjects/case/case/incident.md, model/subjects/work/work-effort/work-effort.md, model/subjects/case/case/exception.md]
industries: [cross-industry]
model: bug-triage.bpmn
tests: bug-triage.feature
---

# Bug Triage

## Purpose

A reported bug is checked for duplicates, reproduced, given a severity (a critical one pages the on-call engineer at once), fixed, and verified by the reporter before it is closed as fixed (a fix the reporter does not confirm within 14 days is closed unconfirmed); one that cannot be reproduced goes back to the reporter for detail.

## Business objects

What it acts on (the first, the one it is about):

- [Incident](../../../model/subjects/case/case/incident.md)
- [Work Effort](../../../model/subjects/work/work-effort/work-effort.md)
- [Exception](../../../model/subjects/case/case/exception.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- QA
- Reporter
- Developer

## Steps

In the model ([bug-triage.bpmn](bug-triage.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Look for duplicates | `Dupes` |
| Link to the original | `Link` |
| Reproduce and rate it | `Reproduce` |
| Add detail | `MoreInfo` |
| Page on-call | `Page` |
| Fix it | `Fix` |
| Reporter verifies | `Verify` |
| 14 days (fix not confirmed) | `VerifyLapsed` |

## Scenarios

[bug-triage.feature](bug-triage.feature):

- A duplicate
- Critical: paged, fixed on the second try
- Cannot reproduce; the detail helps; a minor fix
- The reporter never replies
- The duplicate search returns nothing, so the bug is triaged, not closed as a duplicate
- The reporter never confirms the fix
