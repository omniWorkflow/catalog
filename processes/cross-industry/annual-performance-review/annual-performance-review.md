---
type: workflow
title: "Annual Performance Review"
description: "The yearly review: the employee assesses themselves and the manager rates them"
tags: ["performance review", "appraisal", "goals", "HR", "calibration", "feedback"]
category: "HR"
industries: [cross-industry]
model: annual-performance-review.bpmn
tests: annual-performance-review.feature
---

# Annual Performance Review

## Purpose

The yearly review: the employee assesses themselves and the manager rates them; a gap of two points or more is calibrated by HR, a low rating needs an improvement plan, and the review is recorded. A reminder goes out if the self-assessment waits a week.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Employee
- System
- Manager
- HR

## Steps

In the model ([annual-performance-review.bpmn](annual-performance-review.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Assess yourself | `SelfAssess` |
| Remind the employee | `Remind` |
| Rate the employee | `ManagerRates` |
| How far apart? | `Gap` |
| Calibrate the rating | `Calibrate` |
| Hold the review meeting | `Meeting` |
| Agree an improvement plan | `ImprovementPlan` |
| Record the review | `Record` |

## Scenarios

[annual-performance-review.feature](annual-performance-review.feature):

- Ratings agree, a good year
- Late self-assessment, ratings far apart, a low rating
