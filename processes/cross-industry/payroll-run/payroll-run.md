---
type: workflow
title: "Payroll Run"
description: "Paying staff for a period: missing timesheets are chased, pay is calculated, exceptions are reviewed and pay recalculated, finance approves (the CFO if the cut-off passes), net pay is paid and payslips issued."
tags: ["payroll", "salaries", "approval", "HR", "payments", "payslips"]
category: "Finance"
objects: [model/subjects/workforce/time-entry/time-entry.md, model/subjects/workforce/worker/employment.md, model/subjects/finance/payment/payment.md]
objects-missing: ["payslip"]
industries: [cross-industry]
model: payroll-run.bpmn
tests: payroll-run.feature
---

# Payroll Run

## Purpose

Paying staff for a period: missing timesheets are chased, pay is calculated, exceptions are reviewed and pay recalculated, finance approves (the CFO if the cut-off passes), net pay is paid and payslips issued.

## Business objects

What it acts on (the first, the one it is about):

- [Time Entry](../../../model/subjects/workforce/time-entry/time-entry.md)
- [Employment](../../../model/subjects/workforce/worker/employment.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

Not in the canonical model yet: payslip.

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
