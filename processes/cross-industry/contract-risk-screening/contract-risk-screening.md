---
type: workflow
title: "Contract Risk Screening"
description: "An incoming contract is read by three AI checks side by side (liability, termination, data protection), each giving a risk from 0 to 10"
tags: ["AI", "contract review", "risk", "parallel checks", "legal", "data protection"]
category: "AI"
industries: [cross-industry]
model: contract-risk-screening.bpmn
tests: contract-risk-screening.feature
---

# Contract Risk Screening

## Purpose

An incoming contract is read by three AI checks side by side (liability, termination, data protection), each giving a risk from 0 to 10; the highest decides: low is cleared automatically, medium goes to a contract manager, high to legal counsel.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Contract Manager
- Legal

## Steps

In the model ([contract-risk-screening.bpmn](contract-risk-screening.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Liability check | `Liability` |
| Termination check | `Termination` |
| Data protection check | `Privacy` |
| Highest risk | `Highest` |
| Clear it | `Clear` |
| Contract manager reviews | `Manager` |
| Legal counsel reviews | `Counsel` |

## Scenarios

[contract-risk-screening.feature](contract-risk-screening.feature):

- Low risk throughout
- Medium: the manager accepts
- High on data protection: counsel sends it back
