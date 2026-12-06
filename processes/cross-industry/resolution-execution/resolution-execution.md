---
type: workflow
title: "Resolution Execution"
description: "A governance resolution is checked for execution authority, implemented when authorized, and published in the official record."
tags: ["resolution execution", "governance", "authority", "implementation", "minutes"]
category: "Governance"
industries: [cross-industry]
model: resolution-execution.bpmn
tests: resolution-execution.feature
---

# Resolution Execution

## Purpose

A governance resolution is checked for execution authority, implemented when authorized, and published in the official record.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- ResolutionOwner

## Steps

In the model ([resolution-execution.bpmn](resolution-execution.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Verify execution authority | `Verify` |
| Execute resolution | `Execute` |
| Publish resolution record | `Publish` |

## Scenarios

[resolution-execution.feature](resolution-execution.feature):

- Authorized resolution executed
- Unauthorized resolution blocked
