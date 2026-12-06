---
type: workflow
title: "Employee Exit"
description: "Someone leaves: their equipment comes back (or its value is deducted), their access is revoked and their work handed over in parallel, the final pay is settled, an exit interview is held when they want one, and the record is archived."
tags: ["offboarding", "leaver", "resignation", "access removal", "HR", "equipment return"]
category: "HR"
industries: [cross-industry]
model: employee-exit.bpmn
tests: employee-exit.feature
---

# Employee Exit

## Purpose

Someone leaves: their equipment comes back (or its value is deducted), their access is revoked and their work handed over in parallel, the final pay is settled, an exit interview is held when they want one, and the record is archived.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- IT
- System
- Manager
- HR

## Steps

In the model ([employee-exit.bpmn](employee-exit.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Collect the equipment | `ReturnEquipment` |
| Deduct what is missing | `Deduct` |
| Revoke access | `RevokeAccess` |
| Hand over the work | `Handover` |
| Settle the final pay | `FinalPay` |
| Hold the exit interview | `ExitInterview` |
| Archive the record | `Archive` |

## Scenarios

[employee-exit.feature](employee-exit.feature):

- Everything returned, an exit interview held
- A laptop is missing; no interview
