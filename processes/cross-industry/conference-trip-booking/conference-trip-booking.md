---
type: workflow
title: "Conference Trip Booking"
description: "A trip to a conference is booked in order: the conference place, then the flight, then the hotel"
tags: ["travel", "booking", "saga", "compensation", "conference", "cancellation"]
category: "Industry"
industries: [cross-industry]
model: conference-trip-booking.bpmn
tests: conference-trip-booking.feature
---

# Conference Trip Booking

## Purpose

A trip to a conference is booked in order: the conference place, then the flight, then the hotel; when the hotel is full the travel desk may pick another; if a later booking cannot be made the earlier ones are cancelled in reverse order and the traveller told.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- System
- Travel Desk

## Steps

In the model ([conference-trip-booking.bpmn](conference-trip-booking.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Register for the conference | `Register` |
| Book the flight | `Fly` |
| Book the hotel | `Stay` |
| Travel desk picks another hotel | `Desk` |
| Cancel the flight | `CancelFlight` |
| Cancel the registration | `CancelPlace` |
| Tell the traveller | `Tell` |
| Send the itinerary | `Itinerary` |

## Scenarios

[conference-trip-booking.feature](conference-trip-booking.feature):

- All booked
- Hotel full; the desk finds another
- Hotel full, the desk gives up: flight and place cancelled
- No flight: the place is cancelled
- Sold out
