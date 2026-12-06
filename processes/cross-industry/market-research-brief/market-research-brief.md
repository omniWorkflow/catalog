---
type: workflow
title: "Market Research Brief"
description: "An AI plans a research brief and three AI researchers work side by side on competitors, pricing and regulation"
tags: ["AI", "orchestrator", "research", "parallel", "report", "analyst review"]
category: "AI"
objects: [model/subjects/document/evidence/evidence.md, model/subjects/measurement/measure/analytic-fact.md]
objects-missing: ["research brief"]
industries: [cross-industry]
model: market-research-brief.bpmn
tests: market-research-brief.feature
---

# Market Research Brief

## Purpose

An AI plans a research brief and three AI researchers work side by side on competitors, pricing and regulation; a fourth pass writes the brief from their notes; an analyst approves it or sends it back with comments for another pass.

## Business objects

What it acts on (the first, the one it is about):

- [Evidence](../../../model/subjects/document/evidence/evidence.md)
- [Analytic Fact](../../../model/subjects/measurement/measure/analytic-fact.md)

Not in the canonical model yet: research brief.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Analyst

## Steps

In the model ([market-research-brief.bpmn](market-research-brief.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Plan the research | `Plan` |
| Research competitors | `Competitors` |
| Research pricing | `Pricing` |
| Research regulation | `Regulation` |
| Write the brief | `Write` |
| Analyst reviews | `Review` |
| Publish to the library | `Publish` |

## Scenarios

[market-research-brief.feature](market-research-brief.feature):

- Sent back once, then approved
