---
type: workflow
title: "Weekly Timesheet Approval"
description: "A weekly timesheet: hours that do not add up go back to be corrected, up to 40 hours is approved automatically, overtime needs the manager (a deputy after two days), and approved hours are posted to payroll."
tags: ["timesheets", "hours", "approval", "overtime", "payroll"]
category: "HR"
objects: [model/subjects/workforce/time-entry/time-entry.md, model/subjects/case/decision/approval.md]
industries: [cross-industry]
model: weekly-timesheet-approval.bpmn
tests: weekly-timesheet-approval.feature
audit-accepted: ["M5 DeputyApproves: the manager (or deputy) decides each round of overtime approval, and the employee ends the loop by bringing the hours within 40, which posts without overtime approval"]
---

# Weekly Timesheet Approval

## Purpose

A weekly timesheet: hours that do not add up go back to be corrected, up to 40 hours is approved automatically, overtime needs the manager (a deputy after two days), and approved hours are posted to payroll.

## Business objects

What it acts on (the first, the one it is about):

- [Time Entry](../../../model/subjects/workforce/time-entry/time-entry.md)
- [Approval](../../../model/subjects/case/decision/approval.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Employee
- Manager
- Deputy Manager

## Steps

In the model ([weekly-timesheet-approval.bpmn](weekly-timesheet-approval.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check the hours | `Check` |
| Correct the timesheet | `Correct` |
| Approve the overtime | `ManagerApproves` |
| Deputy approves | `DeputyApproves` |
| Post the hours | `Post` |

## Scenarios

[weekly-timesheet-approval.feature](weekly-timesheet-approval.feature):

- A normal week: posted
- Impossible hours corrected; overtime rejected, cut back, posted
- Overtime: the manager is away, the deputy approves
