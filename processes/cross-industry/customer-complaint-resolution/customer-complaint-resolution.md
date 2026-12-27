---
type: workflow
title: "Customer Complaint Resolution"
description: "A complaint is acknowledged at once, handled by an agent (a senior agent when serious), resolved with an apology or a goodwill credit (over 200 needs a supervisor), escalated to the complaints manager when the agent cannot settle it"
tags: ["complaints", "customer service", "escalation", "goodwill credit", "SLA", "resolution"]
category: "Customer service"
objects: [model/subjects/case/case/case.md, model/subjects/party/party/customer.md, model/subjects/finance/invoice/adjustment.md, model/subjects/document/evidence/communication.md]
industries: [cross-industry]
model: customer-complaint-resolution.bpmn
tests: customer-complaint-resolution.feature
audit-accepted: ["M5 Manager: the complaints manager decides each round, and ends the loop by settling with an apology or a credit the supervisor approves; a refused credit is meant to come back to the manager"]
---

# Customer Complaint Resolution

## Purpose

A complaint is acknowledged at once, handled by an agent (a senior agent when serious), resolved with an apology or a goodwill credit (over 200, or with no amount, needs a supervisor, whose refusal goes to the complaints manager), escalated to the complaints manager when the agent cannot settle it; the team lead hears of an ordinary complaint waiting two days.

## Business objects

What it acts on (the first, the one it is about):

- [Case](../../../model/subjects/case/case/case.md)
- [Customer](../../../model/subjects/party/party/customer.md)
- [Adjustment](../../../model/subjects/finance/invoice/adjustment.md)
- [Communication](../../../model/subjects/document/evidence/communication.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Agent
- Senior Agent
- Complaints Manager
- Supervisor

## Steps

In the model ([customer-complaint-resolution.bpmn](customer-complaint-resolution.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Acknowledge | `Acknowledge` |
| Handle the complaint | `Agent` |
| Tell the team lead | `TellLead` |
| Handle the serious complaint | `SeniorAgent` |
| Complaints manager decides | `Manager` |
| Approve the credit | `Supervisor` |
| Issue the credit | `IssueCredit` |
| Reply to the customer | `Respond` |

## Scenarios

[customer-complaint-resolution.feature](customer-complaint-resolution.feature):

- An apology settles it
- A small credit, issued directly; the lead hears of the wait
- Serious: escalated, a large credit refused, then an apology
- A large credit, approved
- A credit with no amount goes to the supervisor, who refuses it
