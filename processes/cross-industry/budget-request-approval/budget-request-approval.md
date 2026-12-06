---
type: workflow
title: "Budget Request Approval"
description: "A department asks for budget: an incomplete request goes back to its author, finance gives a recommendation, the department head decides up to 50,000 and the executive committee above it"
tags: ["budget", "capex", "approval", "finance", "spending", "planning"]
category: "Finance"
industries: [cross-industry]
model: budget-request-approval.bpmn
tests: budget-request-approval.feature
---

# Budget Request Approval

## Purpose

A department asks for budget: an incomplete request goes back to its author, finance gives a recommendation, the department head decides up to 50,000 and the executive committee above it; an approved request becomes a budget line.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Requester
- Finance Analyst
- Department Head
- Executive Committee

## Steps

In the model ([budget-request-approval.bpmn](budget-request-approval.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Is it complete? | `Validate` |
| Complete the request | `ReturnToAuthor` |
| Finance recommends | `FinanceReview` |
| Department head decides | `DeptHead` |
| Executive committee decides | `Committee` |
| Create the budget line | `Allocate` |
| Tell the requester | `Inform` |

## Scenarios

[budget-request-approval.feature](budget-request-approval.feature):

- A small request, supported and approved
- Incomplete, then large: the committee rejects it
- Finance does not support it
