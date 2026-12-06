---
type: workflow
title: "Access Request"
description: "Someone asks for access to an application: their manager approves, the application owner approves privileged access, it is granted by the identity system (by hand when that fails), and it lapses after 90 days unless renewed."
tags: ["access management", "IAM", "permissions", "approval", "recertification", "security"]
category: "IT"
industries: [cross-industry]
model: access-request.bpmn
tests: access-request.feature
---

# Access Request

## Purpose

Someone asks for access to an application: their manager approves, the application owner approves privileged access, it is granted by the identity system (by hand when that fails), and it lapses after 90 days unless renewed.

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
- The manager says no
- The owner says no to admin
