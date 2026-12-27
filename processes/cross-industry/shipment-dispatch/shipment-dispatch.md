---
type: workflow
title: "Shipment Dispatch"
description: "The day's packed parcels are grouped by carrier, dangerous goods are declared before booking, the manifest is sent, the driver signs for the collection"
tags: ["dispatch", "shipping", "carrier", "dangerous goods", "logistics", "manifest"]
category: "Operations"
objects: [model/subjects/fulfillment/fulfillment/shipment.md, model/subjects/fulfillment/fulfillment/package.md, model/subjects/fulfillment/service-route/service-route.md]
industries: [cross-industry]
model: shipment-dispatch.bpmn
tests: shipment-dispatch.feature
---

# Shipment Dispatch

## Purpose

The day's packed parcels are grouped by carrier, dangerous goods are declared before booking, the manifest is sent, the driver signs for the collection; a carrier that misses its slot is rebooked with the next one, twice at most; then the dock decides whether to rebook again or hold the parcels for the next dispatch.

## Business objects

What it acts on (the first, the one it is about):

- [Shipment](../../../model/subjects/fulfillment/fulfillment/shipment.md)
- [Package](../../../model/subjects/fulfillment/fulfillment/package.md)
- [Service Route](../../../model/subjects/fulfillment/service-route/service-route.md)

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
| Count the missed slots | `CountMissed` |
| Dock decides on the missed collection | `DockDecides` |
| Rebook with the next carrier | `Rebook` |

## Scenarios

[shipment-dispatch.feature](shipment-dispatch.feature):

- Collected on time
- Dangerous goods; the carrier misses its slot and is replaced
- Slots keep being missed: after two rebookings the dock holds the parcels over
- After two rebookings the dock rebooks once more, and it is collected
