---
type: workflow
title: "Signature Collection"
description: "A document goes out for electronic signature: the other party signs first (reminded weekly, withdrawn after 30 days), then our signatory"
tags: ["e-signature", "signing", "documents", "reminders", "expiry", "contracts"]
category: "Administration"
industries: [cross-industry]
model: signature-collection.bpmn
tests: signature-collection.feature
---

# Signature Collection

## Purpose

A document goes out for electronic signature: the other party signs first (reminded weekly, withdrawn after 30 days), then our signatory; when both have signed it is sealed and filed; a party who declines sends it back to its owner.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Counterparty
- Signatory
- Document Owner

## Steps

In the model ([signature-collection.bpmn](signature-collection.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Send for signature | `Send` |
| Other party signs | `TheySign` |
| Remind them | `Remind` |
| Withdraw it | `Void` |
| Our signatory signs | `WeSign` |
| Owner deals with the refusal | `Owner` |
| Seal and file | `Seal` |

## Scenarios

[signature-collection.feature](signature-collection.feature):

- Reminded once, both sign
- The other party declines
- Our signatory declines
- Never signed: withdrawn
