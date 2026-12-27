---
type: workflow
title: "Support Ticket"
description: "A ticket must get a first response within four hours (the support lead is told when it does not)"
tags: ["helpdesk", "tickets", "SLA", "escalation", "tier 2", "customer satisfaction"]
category: "Customer service"
objects: [model/subjects/case/case/case.md, model/subjects/party/party/customer.md, model/subjects/document/evidence/communication.md]
industries: [cross-industry]
model: support-ticket.bpmn
tests: support-ticket.feature
---

# Support Ticket

## Purpose

A ticket must get a first response within four hours (the support lead is told when it does not); the agent solves it, waits on the customer (closed after seven days without a reply), or passes it to second-tier support; the customer confirms (a ticket they say is not solved goes back to the agent; one they do not answer for seven days is closed), and is sent a short survey.

## Business objects

What it acts on (the first, the one it is about):

- [Case](../../../model/subjects/case/case/case.md)
- [Customer](../../../model/subjects/party/party/customer.md)
- [Communication](../../../model/subjects/document/evidence/communication.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Agent
- System
- Customer
- Tier2

## Steps

In the model ([support-ticket.bpmn](support-ticket.bpmn)), each with its description there:

| Step | Element |
|---|---|
| First response | `Respond` |
| Tell the support lead | `TellLead` |
| Customer replies | `Customer` |
| Agent works it | `Work` |
| Second tier solves it | `Tier2` |
| Customer confirms | `Solved` |
| Send the survey | `Survey` |

## Policies

- [Ticket oversight](../../../policies/Ticket%20oversight.rules)
- [Support desk](../../../policies/Support%20desk.rules)

## Scenarios

[support-ticket.feature](support-ticket.feature):

- Solved at once
- Late first response; waits on the customer; second tier
- Not solved for the customer; then the customer goes quiet
- Solved, and the customer never confirms: closed after seven days
