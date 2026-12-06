---
type: workflow
title: "Incident Investigation"
description: "An incident is investigated: interviews, evidence and the system logs, in any order the investigator chooses (an ad-hoc sub-process)."
tags: ["incident", "investigation", "root cause", "evidence", "interviews", "ad hoc"]
category: "Operations"
industries: [cross-industry]
model: incident-investigation.bpmn
tests: incident-investigation.feature
---

# Incident Investigation

## Purpose

An incident is investigated: interviews, evidence and the system logs, in any order the investigator chooses (an ad-hoc sub-process). It ends when all are done, or as soon as the cause is found, then the report is written.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Investigator

## Steps

In the model ([incident-investigation.bpmn](incident-investigation.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Investigate | `Investigate` |
| Interview the people involved | `Interview` |
| Collect the evidence | `Evidence` |
| Review the system logs | `Logs` |
| Write the report | `Report` |

## Scenarios

[incident-investigation.feature](incident-investigation.feature):

- All three steps, in the investigator's order
- The logs show the cause first: the rest is not needed
