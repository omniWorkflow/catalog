---
type: workflow
title: "Permit Application"
description: "A permit application is checked for completeness, reviewed for approval, and issued when approved"
tags: ["permit application", "government", "licensing", "review", "issuance", "compliance"]
category: "Government"
objects: [model/subjects/request/request/application.md, model/subjects/agreement/agreement/entitlement.md, model/subjects/document/evidence/evidence.md, model/subjects/case/decision/decision.md]
objects-missing: ["permit"]
industries: [government]
model: permit-application.bpmn
tests: permit-application.feature
audit-accepted: ["M5 Sent: the applicant decides each round whether to send the missing documents or not (not sending closes the application as incomplete), and each set sent is checked again"]
---

# Permit Application

## Purpose

A permit application is checked for completeness, reviewed for approval, and issued when approved; for an incomplete one the applicant is asked for the missing documents, which are checked again when they come; a denied application, or one whose documents are not sent, is closed and the applicant told.

## Business objects

What it acts on (the first, the one it is about):

- [Application](../../../model/subjects/request/request/application.md)
- [Entitlement](../../../model/subjects/agreement/agreement/entitlement.md)
- [Evidence](../../../model/subjects/document/evidence/evidence.md)
- [Decision](../../../model/subjects/case/decision/decision.md)

Not in the canonical model yet: permit.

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
| Tell the applicant it is closed incomplete | `TellIncomplete` |
| Tell the applicant it is denied | `TellDenied` |

## Scenarios

[permit-application.feature](permit-application.feature):

- Complete application approved
- Complete application denied
- Missing documents not sent: closed as incomplete
- Missing documents sent: checked again, then reviewed and issued
