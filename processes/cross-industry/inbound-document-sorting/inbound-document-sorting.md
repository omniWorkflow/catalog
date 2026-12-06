---
type: workflow
title: "Inbound Document Sorting"
description: "A scanned document is read and given a type with a confidence"
tags: ["document classification", "mail room", "OCR", "routing", "intake", "scanning"]
category: "Administration"
industries: [cross-industry]
model: inbound-document-sorting.bpmn
tests: inbound-document-sorting.feature
---

# Inbound Document Sorting

## Purpose

A scanned document is read and given a type with a confidence; under 85% a clerk sorts it; invoices are registered with accounts payable, contracts filed with legal, complaints opened as cases, anything else archived.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Mail Room

## Steps

In the model ([inbound-document-sorting.bpmn](inbound-document-sorting.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Read and type it | `Read` |
| Clerk sorts it | `Clerk` |
| Register with payables | `Invoice` |
| File with legal | `Contract` |
| Open a case | `Complaint` |
| Archive | `Archive` |

## Scenarios

[inbound-document-sorting.feature](inbound-document-sorting.feature):

- An invoice, read with confidence
- A contract
- Unsure: the clerk says complaint
- Something else: archived
