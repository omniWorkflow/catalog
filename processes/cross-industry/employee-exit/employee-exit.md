---
type: workflow
title: "Employee Exit"
description: "Someone leaves: their equipment comes back (or a standard charge of 500 is deducted), their access is revoked and their work handed over in parallel, the final pay is settled once the manager confirms the handover, an exit interview is held when they want one, and the record is archived."
tags: ["offboarding", "leaver", "resignation", "access removal", "HR", "equipment return"]
category: "HR"
objects: [model/subjects/workforce/worker/employment.md, model/subjects/resource/equipment-model/equipment.md, model/subjects/information/consent/access-restriction.md, model/subjects/finance/payment/payment.md]
industries: [cross-industry]
model: employee-exit.bpmn
tests: employee-exit.feature
audit-accepted: ["M5 HandedOver: the manager confirms the handover each round; the final pay must wait until the work is handed over, and the task returns to the manager until it is"]
---

# Employee Exit

## Purpose

Someone leaves: their equipment comes back (or a standard charge of 500 is deducted), their access is revoked and their work handed over in parallel, the final pay is settled once the manager confirms the handover, an exit interview is held when they want one, and the record is archived.

## Business objects

What it acts on (the first, the one it is about):

- [Employment](../../../model/subjects/workforce/worker/employment.md)
- [Equipment](../../../model/subjects/resource/equipment-model/equipment.md)
- [Access Restriction](../../../model/subjects/information/consent/access-restriction.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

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
- The work is not handed over yet; the manager confirms it later and only then is the final pay settled
