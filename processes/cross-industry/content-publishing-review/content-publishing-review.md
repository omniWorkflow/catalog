---
type: workflow
title: "Content Publishing Review"
description: "An article is checked automatically for broken links and readability, then by an editor, who may send it back"
tags: ["content", "publishing", "editorial review", "compliance", "marketing", "approval"]
category: "Administration"
industries: [cross-industry]
model: content-publishing-review.bpmn
tests: content-publishing-review.feature
---

# Content Publishing Review

## Purpose

An article is checked automatically for broken links and readability, then by an editor, who may send it back; one that makes product or financial claims also goes to compliance; approved articles are scheduled and published.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Author
- Editor
- Compliance

## Steps

In the model ([content-publishing-review.bpmn](content-publishing-review.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Check links and readability | `Lint` |
| Author revises | `Revise` |
| Editor reviews | `Editor` |
| Compliance reviews | `Compliance` |
| Schedule and publish | `Schedule` |

## Scenarios

[content-publishing-review.feature](content-publishing-review.feature):

- Clean and approved
- Broken links fixed; compliance sends it back once
- The editor wants changes
