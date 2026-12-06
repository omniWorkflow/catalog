---
type: workflow
title: "Payroll Run"
description: "Paying staff for a period: missing timesheets are chased, pay is calculated, exceptions are reviewed and pay recalculated, finance approves (the CFO if the cut-off passes), net pay is paid and payslips issued."
tags: ["payroll", "salaries", "approval", "HR", "payments", "payslips"]
category: "Finance"
industries: [cross-industry]
model: payroll-run.bpmn
tests: payroll-run.feature
---

# Payroll Run

## Purpose

Paying staff for a period: missing timesheets are chased, pay is calculated, exceptions are reviewed and pay recalculated, finance approves (the CFO if the cut-off passes), net pay is paid and payslips issued.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Payroll Admin
- Finance Manager
- CFO

## Steps

In the model ([payroll-run.bpmn](payroll-run.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Collect timesheets | `Collect` |
| Chase missing timesheets | `ChaseManagers` |
| Calculate pay | `Calculate` |
| Review exceptions | `ReviewExceptions` |
| Approve the payroll | `Approve` |
| CFO approves | `CfoApproves` |
| Pay net salaries | `Pay` |
| Issue payslips | `Payslips` |

## Scenarios

[payroll-run.feature](payroll-run.feature):

- Everything in: calculated, approved, paid
- Missing timesheets and exceptions; sent back once, then approved
- The cut-off passes: the CFO approves
