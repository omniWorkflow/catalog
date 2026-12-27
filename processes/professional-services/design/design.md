---
type: workflow
title: "Design"
description: "An engineering design is developed on a validated requirements baseline, reviewed revision by revision, and published only after release controls"
tags: ["design", "requirements", "engineering", "drawings", "review", "release"]
category: "Engineering"
objects: [model/subjects/production/bill-of-material/product-specification.md, model/subjects/request/request/request.md, model/subjects/case/decision/approval.md]
objects-missing: ["design"]
industries: [professional-services]
model: design.bpmn
tests: design.feature
audit-accepted: ["M5 ReviewOutcome: the engineering lead decides each round (approve, revise or reject) and stops a design that keeps failing by rejecting it", "M5 Clarified: the requester decides each round to resubmit a corrected baseline for validation or to withdraw the request, which ends the case"]
---

# Design

## Purpose

An engineering design is produced on a validated requirements baseline, reviewed, and published only when an approved revision passes independent release controls.

- The host validates that the requirements baseline belongs to the project, is approved and covers the scope. If not, the requester corrects the request, which is validated again, or withdraws it.
- The designer records the design artifact and its revision; a design with no artifact or revision goes back to the designer before review. Each new revision clears any earlier review decision.
- The engineering lead approves, sends back for revision, or rejects the exact artifact and revision reviewed. A revision goes back to the designer and is reviewed again; a rejection is reported to the requester and designer with the findings.
- An approval counts only when it names the current artifact and revision. The host then verifies the reviewer's authority and separation of duties, and publication must be confirmed. A stale or mismatched approval, failed release controls or an unconfirmed publication ends the case as not released, and the design owner is told so they reconcile it.

## Business objects

What it acts on (the first, the one it is about):

- [Product Specification](../../../model/subjects/production/bill-of-material/product-specification.md)
- [Request](../../../model/subjects/request/request/request.md)
- [Approval](../../../model/subjects/case/decision/approval.md)

Not in the canonical model yet: design.

## Industry

[Professional Services](../../../industry-patterns/professional-services.md)

## Performers

- Designer
- EngineeringLead
- Requester
- System

## Steps

In the model ([design.bpmn](design.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Validate baseline | `Requirements` |
| Clarify requirements | `Clarify` |
| Develop or revise | `Develop` |
| Reset review | `ResetReview` |
| Review design | `Review` |
| Report the rejection | `NotifyRejection` |
| Verify release controls | `VerifyRelease` |
| Publish approved revision | `Publish` |
| Report the held release | `ReportHold` |

## Scenarios

[design.feature](design.feature):

- Approved revision passes release controls and publication
- Missing baseline is clarified and revalidated before design
- Invalid requirements can be withdrawn without design or publication
- Review requests revision and only the new version is approved
- Rejected design is never released
- Stale approval cannot release a newer revision
- Approval of another artifact cannot release the current design
- An unidentified artifact is returned to the designer
- Release guard blocks an approved design when authority or separation of duties fails
- An unconfirmed publication is not reported as successful
