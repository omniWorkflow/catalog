---
type: workflow
title: "Business Travel Request"
description: "An employee asks to travel"
tags: ["travel", "booking", "approval", "security check", "flights", "hotel"]
category: "Industry"
objects: [model/subjects/request/request/request.md, model/subjects/travel/booking/booking.md, model/subjects/travel/traveler/itinerary.md, model/subjects/case/decision/approval.md]
industries: [cross-industry]
model: business-travel-request.bpmn
tests: business-travel-request.feature
---

# Business Travel Request

## Purpose

An employee asks to travel; the trip's cost is estimated; the manager approves, and international travel also needs a risk check by security; then flights and hotel are booked in parallel and the itinerary sent. A trip the manager or security refuses is not booked and the employee is told.

## Business objects

What it acts on (the first, the one it is about):

- [Request](../../../model/subjects/request/request/request.md)
- [Booking](../../../model/subjects/travel/booking/booking.md)
- [Itinerary](../../../model/subjects/travel/traveler/itinerary.md)
- [Approval](../../../model/subjects/case/decision/approval.md)

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Manager
- Security

## Steps

In the model ([business-travel-request.bpmn](business-travel-request.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Estimate the cost | `Estimate` |
| Manager approves | `Manager` |
| Security checks the destination | `Risk` |
| Book flights | `Flights` |
| Book the hotel | `Hotel` |
| Send the itinerary | `Itinerary` |
| Tell the employee it is not approved | `TellRefused` |

## Scenarios

[business-travel-request.feature](business-travel-request.feature):

- Domestic: approved and booked
- International: cleared by security
- International: not safe
- The manager says no
