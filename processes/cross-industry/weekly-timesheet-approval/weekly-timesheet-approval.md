---
type: workflow
title: "Weekly Timesheet Approval"
description: "A weekly timesheet: hours that do not add up go back to be corrected, up to 40 hours is approved automatically, overtime needs the manager (a deputy after two days), and approved hours are posted to payroll and projects."
tags: ["timesheets", "hours", "approval", "overtime", "payroll", "projects"]
category: "HR"
industries: [cross-industry]
model: weekly-timesheet-approval.bpmn
tests: weekly-timesheet-approval.feature
---

# Weekly Timesheet Approval

## Purpose

A weekly timesheet: hours that do not add up go back to be corrected, up to 40 hours is approved automatically, overtime needs the manager (a deputy after two days), and approved hours are posted to payroll and projects.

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
