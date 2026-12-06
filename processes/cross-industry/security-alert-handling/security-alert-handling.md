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
---

# Security Alert Handling

## Purpose

A security alert is enriched with the asset's importance and threat intelligence and given a severity; low alerts are closed automatically, high ones isolate the machine at once; an analyst decides whether it is real; a real one goes to incident response.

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
