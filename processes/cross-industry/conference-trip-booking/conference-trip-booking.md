---
type: workflow
title: "Conference Trip Booking"
description: "A trip to a conference is booked in order: the conference place, then the flight, then the hotel"
tags: ["travel", "booking", "saga", "compensation", "conference", "cancellation"]
category: "Industry"
objects: [model/subjects/travel/booking/booking.md, model/subjects/travel/traveler/itinerary.md, model/subjects/travel/booking/booking-item.md]
objects-missing: ["conference registration"]
industries: [cross-industry]
model: conference-trip-booking.bpmn
tests: conference-trip-booking.feature
audit-accepted: ["M5 Another: a person decides each round: the travel desk picks another hotel to try or leaves it blank to give up, which cancels the trip (the business asks for as many tries as needed)"]
---

# Conference Trip Booking

## Purpose

A trip to a conference is booked in order: the conference place, then the flight, then the hotel; when the hotel is full the travel desk may pick another; if a later booking cannot be made the earlier ones are cancelled in reverse order and the traveller told; when the conference is sold out the traveller is told too. The flight and the hotel are booked for the conference asked for.

## Business objects

What it acts on (the first, the one it is about):

- [Booking](../../../model/subjects/travel/booking/booking.md)
- [Itinerary](../../../model/subjects/travel/traveler/itinerary.md)
- [Booking Item](../../../model/subjects/travel/booking/booking-item.md)

Not in the canonical model yet: conference registration.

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
| Tell the traveller it is sold out | `TellSoldOut` |
| Book the flight | `Fly` |
| Book the hotel | `Stay` |
| Travel desk picks another hotel | `Desk` |
| Cancel the flight | `CancelFlight` |
| Cancel the registration | `CancelPlace` |
| Tell the traveller | `Tell` |
| Send the itinerary | `Itinerary` |

## Scenarios

[conference-trip-booking.feature](conference-trip-booking.feature):

- All booked, the flight and a hotel for the conference asked for
- Hotel full; the desk finds another
- Hotel full, the desk gives up: flight and place cancelled
- Hotel full, the desk submits no hotel at all: treated as giving up
- No flight: the place is cancelled
- Sold out: the traveller is told
