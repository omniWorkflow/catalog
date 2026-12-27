---
type: workflow
title: "IT Helpdesk Agent"
description: "An AI agent works a helpdesk chat step by step: each turn it chooses to search the knowledge base, reset a password, answer, or hand over"
tags: ["AI", "agent", "tools", "helpdesk", "chat", "knowledge base", "handover"]
category: "AI"
objects: [model/subjects/request/request/service-request.md, model/subjects/case/case/case.md, model/subjects/document/evidence/communication.md]
industries: [cross-industry]
model: it-helpdesk-agent.bpmn
tests: it-helpdesk-agent.feature
---

# IT Helpdesk Agent

## Purpose

An AI agent works a helpdesk chat step by step: each turn it chooses to search the knowledge base, reset a password, answer, or hand over; it is given at most five turns, then a person takes the chat. A step it does not have, or an answer with nothing in it, also goes to a person; nothing is sent to the user unless the agent answers.

## Business objects

What it acts on (the first, the one it is about):

- [Service Request](../../../model/subjects/request/request/service-request.md)
- [Case](../../../model/subjects/case/case/case.md)
- [Communication](../../../model/subjects/document/evidence/communication.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Service Desk

## Steps

In the model ([it-helpdesk-agent.bpmn](it-helpdesk-agent.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Choose the next step | `Think` |
| Count the turns | `Turns` |
| Search the knowledge base | `Search` |
| Reset the password | `Reset` |
| Answer the user | `Reply` |
| A person takes the chat | `Human` |

## Scenarios

[it-helpdesk-agent.feature](it-helpdesk-agent.feature):

- Search, reset, answer
- Going round in circles: a person takes over after five turns
- The agent hands over at once
- After a reset the agent still has what the knowledge base found
- The agent returns a step it does not have: a person takes the chat, nothing is sent
