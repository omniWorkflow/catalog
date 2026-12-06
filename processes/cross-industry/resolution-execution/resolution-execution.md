---
type: workflow
title: "Resolution Execution"
description: "A governance resolution is checked for execution authority, implemented when authorized, and published in the official record."
tags: ["resolution execution", "governance", "authority", "implementation", "minutes"]
category: "Governance"
objects: [model/subjects/case/decision/decision.md, model/subjects/work/work-effort/work-effort.md]
objects-missing: ["resolution"]
industries: [cross-industry]
model: resolution-execution.bpmn
tests: resolution-execution.feature
---

# Resolution Execution

## Purpose

A governance resolution is checked for execution authority, implemented when authorized, and published in the official record.

## Business objects

What it acts on (the first, the one it is about):

- [Decision](../../../model/subjects/case/decision/decision.md)
- [Work Effort](../../../model/subjects/work/work-effort/work-effort.md)

Not in the canonical model yet: resolution.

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
