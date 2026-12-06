---
type: workflow
title: "Initiation"
description: "Project initiation validates a proposed charter before kickoff"
tags: ["project initiation", "charter", "kickoff", "governance", "scope"]
category: "Project Management"
industries: [professional-services]
model: initiation.bpmn
tests: initiation.feature
---

# Initiation

## Purpose

Project initiation validates a proposed charter before kickoff; incomplete charters are returned for revision.

## Industry

[Professional Services](../../../industry-patterns/professional-services.md)

## Performers

- ProjectManager

## Steps

In the model ([initiation.bpmn](initiation.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Prepare project charter | `Charter` |
| Validate project charter | `Validate` |
| Run project kickoff | `Kickoff` |
| Revise project charter | `Revise` |

## Scenarios

[initiation.feature](initiation.feature):

- Charter accepted
- Charter needs revision
