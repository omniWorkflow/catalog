---
type: workflow
title: "Background Check"
description: "A reusable check of a person's identity and references, called by other processes (a call activity): Security checks them, and the result goes back to the process that called it."
tags: ["background check", "screening", "identity", "references", "vetting", "reusable"]
category: "HR"
industries: [cross-industry]
model: background-check.bpmn
tests: background-check.feature
---

# Background Check

## Purpose

A reusable check of a person's identity and references, called by other processes (a call activity): Security checks them, and the result goes back to the process that called it.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Security

## Steps

In the model ([background-check.bpmn](background-check.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check identity and references | `Check` |

## Scenarios

[background-check.feature](background-check.feature):

- Cleared
- Not cleared
