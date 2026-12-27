---
type: workflow
title: "Change Order"
description: "A construction change order estimates impact, routes high-value changes for approval, and updates the project baseline when authorized."
tags: ["change order", "construction", "cost", "approval", "baseline", "scope"]
category: "Construction"
objects: [model/subjects/request/order/change-request.md, model/subjects/work/project/project.md, model/subjects/agreement/agreement/agreement.md, model/subjects/case/decision/approval.md]
industries: [construction]
model: change-order.bpmn
tests: change-order.feature
---

# Change Order

## Purpose

A construction change order estimates impact, routes high-value changes for approval, and updates the project baseline when authorized. A change the estimate does not mark as low-value goes to the project manager too; when they reject it, the requester is told.

## Business objects

What it acts on (the first, the one it is about):

- [Change Request](../../../model/subjects/request/order/change-request.md)
- [Project](../../../model/subjects/work/project/project.md)
- [Agreement](../../../model/subjects/agreement/agreement/agreement.md)
- [Approval](../../../model/subjects/case/decision/approval.md)

## Industry

Construction: no industry pattern yet (`industry-patterns/construction.md`).

## Performers

- ProjectManager

## Steps

In the model ([change-order.bpmn](change-order.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Estimate change impact | `Estimate` |
| Approve change order | `Approve` |
| Authorize change order | `Authorize` |
| Update project baseline | `Update` |
| Tell the requester the change is rejected | `NotifyRejected` |

## Scenarios

[change-order.feature](change-order.feature):

- High-value change approved
- High-value change rejected, and the requester is told
- Low-value change
- A change the estimate does not mark as low-value still needs the project manager's approval
