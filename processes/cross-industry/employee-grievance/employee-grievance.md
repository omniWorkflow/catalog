---
type: workflow
title: "Employee Grievance"
description: "An employee raises a grievance: HR triages it, a minor one is first tried informally by the manager, a serious or unresolved one is investigated, an upheld one is acted on, the employee is told and has ten days to appeal to a panel; an overturned outcome is acted on by HR, and the employee is told the appeal decision."
tags: ["grievance", "complaint", "investigation", "HR", "appeal", "employee relations"]
category: "HR"
objects: [model/subjects/case/case/case.md, model/subjects/workforce/worker/employment.md, model/subjects/case/decision/decision.md]
objects-missing: ["grievance"]
industries: [cross-industry]
model: employee-grievance.bpmn
tests: employee-grievance.feature
---

# Employee Grievance

## Purpose

An employee raises a grievance: HR triages it, a minor one is first tried informally by the manager, a serious or unresolved one is investigated, an upheld one is acted on, the employee is told and has ten days to appeal to a panel; an overturned outcome is acted on by HR, and the employee is told the appeal decision.

## Business objects

What it acts on (the first, the one it is about):

- [Case](../../../model/subjects/case/case/case.md)
- [Employment](../../../model/subjects/workforce/worker/employment.md)
- [Decision](../../../model/subjects/case/decision/decision.md)

Not in the canonical model yet: grievance.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- HR
- Manager
- Investigator
- System
- Employee
- Appeal Panel

## Steps

In the model ([employee-grievance.bpmn](employee-grievance.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Triage | `Triage` |
| Resolve informally | `Informal` |
| Investigate | `Investigate` |
| Take action | `TakeAction` |
| Tell the employee | `Tell` |
| Appeal? | `AppealWindow` |
| Appeal panel decides | `Panel` |
| Act on the appeal decision | `ActOnAppeal` |
| Tell the employee the appeal decision | `TellAppeal` |

## Scenarios

[employee-grievance.feature](employee-grievance.feature):

- Minor, resolved informally, no appeal in ten days
- Serious, upheld and acted on; appealed to the panel
- Minor but unresolved: investigated, not upheld, accepted
- Not upheld, appealed, and the panel overturns it: HR acts on the new outcome and the employee is told
