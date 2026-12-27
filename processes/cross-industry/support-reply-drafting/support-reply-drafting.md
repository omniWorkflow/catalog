---
type: workflow
title: "Support Reply Drafting"
description: "An AI drafts a reply to a customer's email and a second AI pass scores it against the house style"
tags: ["AI", "evaluator", "drafting", "customer service", "email reply", "quality"]
category: "AI"
objects: [model/subjects/document/evidence/communication.md, model/subjects/case/case/case.md]
industries: [cross-industry]
model: support-reply-drafting.bpmn
tests: support-reply-drafting.feature
---

# Support Reply Drafting

## Purpose

An AI drafts a reply to a customer's email and a second AI pass scores it against the house style; a draft scoring under 8 is redrafted with the critique, up to three drafts in all; if none of them scores 8, a support agent writes the reply; a good draft is checked and sent by an agent.

## Business objects

What it acts on (the first, the one it is about):

- [Communication](../../../model/subjects/document/evidence/communication.md)
- [Case](../../../model/subjects/case/case/case.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Support Agent

## Steps

In the model ([support-reply-drafting.bpmn](support-reply-drafting.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Draft a reply | `Draft` |
| Count the drafts | `Count` |
| Score against the house style | `Critique` |
| Agent checks and sends | `Check` |
| Agent writes the reply | `Write` |
| Send | `Send` |

## Scenarios

[support-reply-drafting.feature](support-reply-drafting.feature):

- Good on the second draft
- Never good enough: the agent writes it
- Good on the third and last draft: the agent checks it
