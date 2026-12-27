---
type: workflow
title: "Training Course Request"
description: "Someone asks to attend a course: mandatory training is booked directly, other courses need the manager and, over 2,000, HR as well"
tags: ["training", "learning", "course", "approval", "development", "HR"]
category: "HR"
objects: [model/subjects/request/request/request.md, model/subjects/workforce/worker/worker-skill.md, model/subjects/scheduling/reservation/reservation.md]
objects-missing: ["course"]
industries: [cross-industry]
model: training-course-request.bpmn
tests: training-course-request.feature
---

# Training Course Request

## Purpose

Someone asks to attend a course: mandatory training is booked directly, other courses need the manager and, over 2,000, HR as well, and the employee is told when either declines; after the course attendance is confirmed and the completion recorded, or a no-show noted.

## Business objects

What it acts on (the first, the one it is about):

- [Request](../../../model/subjects/request/request/request.md)
- [Worker Skill](../../../model/subjects/workforce/worker/worker-skill.md)
- [Reservation](../../../model/subjects/scheduling/reservation/reservation.md)

Not in the canonical model yet: course.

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
| Tell the employee (declined) | `TellDeclined` |
| Book the course | `Book` |
| Confirm attendance | `Attend` |
| Record the completion | `RecordCompletion` |

## Scenarios

[training-course-request.feature](training-course-request.feature):

- Mandatory training, attended
- An expensive course: manager and HR approve, then a no-show
- The manager declines
- An expensive course: the manager approves, HR declines
- A course under 2,000: the manager approves, booked
