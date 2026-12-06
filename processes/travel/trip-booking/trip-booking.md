---
type: workflow
title: "Trip Booking"
description: "A trip is booked as one transaction: the flight and the hotel together."
tags: ["travel booking", "transaction", "cancellation", "compensation", "flight", "hotel"]
category: "Administration"
industries: [travel]
model: trip-booking.bpmn
tests: trip-booking.feature
---

# Trip Booking

## Purpose

A trip is booked as one transaction: the flight and the hotel together. Cancelled while booking, the transaction is cancelled and each booking already made undone (compensation); confirmed, the itinerary is sent. Called off later, before departure, the completed booking is undone by a compensation event.

## Industry

[Travel](../../../industry-patterns/travel.md)

## Performers

- Traveller

## Steps

In the model ([trip-booking.bpmn](trip-booking.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Book the trip | `Book` |
| Book the flight | `Flight` |
| Cancel the flight | `CancelFlight` |
| Reserve the hotel | `Hotel` |
| Release the hotel | `ReleaseHotel` |
| Traveller confirms | `Confirm` |
| Send the itinerary | `Itinerary` |
| Tell the traveller | `Tell` |
| Before departure | `Departure` |
| Confirm the refund | `TellOff` |

## Scenarios

[trip-booking.feature](trip-booking.feature):

- Confirmed: both booked, the itinerary sent
- Cancelled: each booking undone, the transaction cancelled, the traveller told
- Called off before departure: the completed booking undone by compensation
