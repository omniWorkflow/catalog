---
type: workflow
title: "Access Request"
description: "Someone asks for access to an application: their manager approves, the application owner approves privileged access, it is granted by the identity system (by hand when that fails), and it lapses after 90 days unless renewed."
tags: ["access management", "IAM", "permissions", "approval", "recertification", "security"]
category: "IT"
objects: [model/subjects/request/request/request.md, model/subjects/information/consent/access-restriction.md, model/subjects/case/decision/approval.md, model/subjects/information/system/system.md]
objects-missing: ["access grant"]
industries: [cross-industry]
model: access-request.bpmn
tests: access-request.feature
---

# Access Request

## Purpose

Someone asks for access to an application: their manager approves, the application owner approves privileged access (and any request whose level is not read or write), a refusal is told to the requester, it is granted by the identity system (by hand when that fails), and it lapses after 90 days unless renewed; each renewal starts a new 90 days.

## Business objects

What it acts on (the first, the one it is about):

- [Request](../../../model/subjects/request/request/request.md)
- [Access Restriction](../../../model/subjects/information/consent/access-restriction.md)
- [Approval](../../../model/subjects/case/decision/approval.md)
- [System](../../../model/subjects/information/system/system.md)

Not in the canonical model yet: access grant.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Manager
- App Owner
- System
- Service Desk

## Steps

In the model ([access-request.bpmn](access-request.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Manager approves | `Manager` |
| Application owner approves | `Owner` |
| Tell the requester access is denied | `NotifyDenied` |
| Grant the access | `Grant` |
| Grant it by hand | `Manual` |
| Renew before it lapses | `Use` |
| Revoke the access | `Revoke` |

## Policies

- [Line manager approval](../../../policies/Line%20manager%20approval.rules)
- [Application owner](../../../policies/Application%20owner.rules)

## Scenarios

[access-request.feature](access-request.feature):

- Read access, granted, renewed once, then let go
- Admin access: the owner approves, the identity system fails, granted by hand, lapses
- The manager says no, and the requester is told
- The owner says no to admin, and the requester is told
- A request with no level named is not granted without the application owner
