---
type: workflow
title: "Software Release"
description: "A release candidate is built, tested and security-scanned side by side"
tags: ["release management", "CI/CD", "deployment", "canary", "testing", "security scan"]
category: "IT"
objects: [model/subjects/work/work-effort/work-effort.md, model/subjects/case/decision/approval.md, model/subjects/information/system/system.md]
objects-missing: ["software release"]
industries: [cross-industry]
model: software-release.bpmn
tests: software-release.feature
audit-accepted: ["M5 Scan: the loop back through Fix and rebuild (Fix) is worked by a person each round: a developer fixes each failed or rejected candidate and the product owner decides at each sign-off; a candidate that keeps failing is never released, which is the control the business wants"]
---

# Software Release

## Purpose

A release candidate is built, tested and security-scanned side by side; a failure goes back to the developers; it is released to staging, signed off by the product owner, rolled out to production in a canary first, and promoted or withdrawn on its error rate.

## Business objects

What it acts on (the first, the one it is about):

- [Work Effort](../../../model/subjects/work/work-effort/work-effort.md)
- [Approval](../../../model/subjects/case/decision/approval.md)
- [System](../../../model/subjects/information/system/system.md)

Not in the canonical model yet: software release.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Developer
- Product Owner

## Steps

In the model ([software-release.bpmn](software-release.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Build | `Build` |
| Run the tests | `Test` |
| Security scan | `Scan` |
| Quality gate | `Gate` |
| Fix and rebuild | `Fix` |
| Deploy to staging | `Staging` |
| Product owner signs off | `SignOff` |
| Canary to 5% | `Canary` |
| Roll out to all | `Promote` |
| Withdraw the canary | `Withdraw` |

## Scenarios

[software-release.feature](software-release.feature):

- Clean, signed off, promoted
- A critical finding, fixed; the product owner sends it back once; the canary fails
