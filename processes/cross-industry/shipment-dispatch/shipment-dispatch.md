---
type: workflow
title: "Shipment Dispatch"
description: "The day's packed parcels are grouped by carrier, dangerous goods are declared before booking, the manifest is sent, the driver signs for the collection"
tags: ["dispatch", "shipping", "carrier", "dangerous goods", "logistics", "manifest"]
category: "Operations"
industries: [cross-industry]
model: shipment-dispatch.bpmn
tests: shipment-dispatch.feature
---

# Shipment Dispatch

## Purpose

The day's packed parcels are grouped by carrier, dangerous goods are declared before booking, the manifest is sent, the driver signs for the collection; a carrier that misses its slot is rebooked with the next one.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Dg Specialist
- Dock

## Steps

In the model ([shipment-dispatch.bpmn](shipment-dispatch.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Group the parcels | `Group` |
| Declare dangerous goods | `Declare` |
| Send the manifest | `Manifest` |
| Driver signs for the collection | `Collect` |
| Rebook with the next carrier | `Rebook` |

## Scenarios

[shipment-dispatch.feature](shipment-dispatch.feature):

- Collected on time
- Dangerous goods; the carrier misses its slot and is replaced
