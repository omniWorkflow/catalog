---
type: workflow
title: "Permit Application"
description: "A permit application is checked for completeness, reviewed for approval, and issued when approved"
tags: ["permit application", "government", "licensing", "review", "issuance", "compliance"]
category: "Government"
industries: [government]
model: permit-application.bpmn
tests: permit-application.feature
---

# Permit Application

## Purpose

A permit application is checked for completeness, reviewed for approval, and issued when approved; incomplete or denied applications are closed with the appropriate outcome.

## Industry

Government: no industry pattern yet (`industry-patterns/government.md`).

## Performers

- PermitOfficer
- Applicant

## Steps

In the model ([permit-application.bpmn](permit-application.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Validate permit application | `Validate` |
| Review permit application | `Review` |
| Issue permit | `Issue` |
| Request missing documents | `Missing` |

## Scenarios

[permit-application.feature](permit-application.feature):

- Complete application approved
- Complete application denied
- Missing documents
