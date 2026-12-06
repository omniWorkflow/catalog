---
type: workflow
title: "Trip Booking"
description: "A trip is booked as one transaction: the flight and the hotel together."
tags: ["travel booking", "transaction", "cancellation", "compensation", "flight", "hotel"]
category: "Administration"
objects: [model/subjects/travel/booking/booking.md, model/subjects/travel/traveler/itinerary.md, model/subjects/travel/traveler/traveler.md, model/subjects/finance/payment/payment.md]
industries: [travel]
model: trip-booking.bpmn
tests: trip-booking.feature
---

# Trip Booking

## Purpose

A trip is booked as one transaction: the flight and the hotel together. Cancelled while booking, the transaction is cancelled and each booking already made undone (compensation); confirmed, the itinerary is sent. Called off later, before departure, the completed booking is undone by a compensation event.

## Business objects

What it acts on (the first, the one it is about):

- [Booking](../../../model/subjects/travel/booking/booking.md)
- [Itinerary](../../../model/subjects/travel/traveler/itinerary.md)
- [Traveler](../../../model/subjects/travel/traveler/traveler.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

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
