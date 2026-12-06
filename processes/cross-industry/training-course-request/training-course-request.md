---
type: workflow
title: "Training Course Request"
description: "Someone asks to attend a course: mandatory training is booked directly, other courses need the manager and, over 2,000, HR as well"
tags: ["training", "learning", "course", "approval", "development", "HR"]
category: "HR"
industries: [cross-industry]
model: training-course-request.bpmn
tests: training-course-request.feature
---

# Training Course Request

## Purpose

Someone asks to attend a course: mandatory training is booked directly, other courses need the manager and, over 2,000, HR as well; after the course attendance is confirmed and the completion recorded, or a no-show noted.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Manager
- HR
- Employee

## Steps

In the model ([training-course-request.bpmn](training-course-request.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Manager approves | `ManagerApproves` |
| HR approves | `HRApproves` |
| Book the course | `Book` |
| Confirm attendance | `Attend` |
| Record the completion | `RecordCompletion` |

## Scenarios

[training-course-request.feature](training-course-request.feature):

- Mandatory training, attended
- An expensive course: manager and HR approve, then a no-show
- The manager declines
- A cheap course goes straight to booking; HR declines an expensive one
- A course under 2,000: the manager approves, booked
