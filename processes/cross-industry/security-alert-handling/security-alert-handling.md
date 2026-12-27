---
type: workflow
title: "Security Alert Handling"
description: "A security alert is enriched with the asset's importance and threat intelligence and given a severity"
tags: ["security", "SOC", "alert triage", "SIEM", "incident response", "isolation"]
category: "IT"
objects: [model/subjects/case/case/incident.md, model/subjects/network/outage/alarm.md, model/subjects/resource/equipment-model/equipment.md]
industries: [cross-industry]
model: security-alert-handling.bpmn
tests: security-alert-handling.feature
audit-accepted: ["M5 Contained: incident response decides each round; a real incident is not closed as handled until they record it contained, which is the control the business wants"]
---

# Security Alert Handling

## Purpose

A security alert is enriched with the asset's importance and threat intelligence and given a severity; low alerts are closed automatically, high ones isolate the machine at once; an analyst decides whether it is real; a real one goes to incident response until it is contained; a false positive is closed, and a machine that was isolated is released.

## Business objects

What it acts on (the first, the one it is about):

- [Incident](../../../model/subjects/case/case/incident.md)
- [Alarm](../../../model/subjects/network/outage/alarm.md)
- [Equipment](../../../model/subjects/resource/equipment-model/equipment.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Soc Analyst
- Incident Response

## Steps

In the model ([security-alert-handling.bpmn](security-alert-handling.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Enrich the alert | `Enrich` |
| Severity | `Severity` |
| Close as noise | `AutoClose` |
| Isolate the machine | `Isolate` |
| Analyst triages | `Analyst` |
| Incident response | `Respond` |
| Release the machine | `Unisolate` |

## Scenarios

[security-alert-handling.feature](security-alert-handling.feature):

- Low: closed automatically
- High: isolated, real, handled
- Medium: a false positive
- High, but a false positive: the isolated machine is released
- Real, not contained at first: incident response carries on until it is
