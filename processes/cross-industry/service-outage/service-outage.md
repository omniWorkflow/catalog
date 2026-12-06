---
type: workflow
title: "Service Outage"
description: "An outage is logged with a priority"
tags: ["incident management", "outage", "escalation", "on-call", "ITIL", "post-incident review"]
category: "IT"
objects: [model/subjects/network/outage/outage.md, model/subjects/network/outage/service-impact.md, model/subjects/case/case/incident.md]
industries: [cross-industry]
model: service-outage.bpmn
tests: service-outage.feature
---

# Service Outage

## Purpose

An outage is logged with a priority; a P1 pages the on-call engineer and opens a status page at once; first-line support has 30 minutes before it moves to second line; second line taking over two hours alerts the service manager; once restored the users confirm, and every P1 gets a post-incident review.

## Business objects

What it acts on (the first, the one it is about):

- [Outage](../../../model/subjects/network/outage/outage.md)
- [Service Impact](../../../model/subjects/network/outage/service-impact.md)
- [Incident](../../../model/subjects/case/case/incident.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Service Desk
- Engineering

## Steps

In the model ([service-outage.bpmn](service-outage.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Page on-call, open the status page | `Page` |
| First line restores | `FirstLine` |
| Second line restores | `SecondLine` |
| Alert the service manager | `AlertManager` |
| Users confirm | `Confirm` |
| Post-incident review | `Review` |

## Scenarios

[service-outage.feature](service-outage.feature):

- P3 fixed by first line
- P1: paged, first line runs out of time, second line slow, reviewed
- P2: first line cannot fix it; the users say it is still broken once
