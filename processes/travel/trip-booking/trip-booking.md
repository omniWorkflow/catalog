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

A trip is booked as one transaction: the flight and the hotel together. When no seat or no room can be had, or the traveller cancels or gives no answer, the transaction is cancelled, each booking already made undone with the airline or the hotel (compensation) and the traveller told nothing is charged; only an explicit confirmation books the trip, and the itinerary is sent. Called off later, before departure, the completed booking is undone by a compensation event, the traveller refunded and told.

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
| Seat booked? | `SeatBooked` |
| Cancel the flight | `CancelFlight` |
| Reserve the hotel | `Hotel` |
| Room reserved? | `RoomReserved` |
| Release the hotel | `ReleaseHotel` |
| Traveller confirms | `Confirm` |
| Confirmed? | `Confirmed` |
| Send the itinerary | `Itinerary` |
| Tell the traveller | `Tell` |
| Before departure | `Departure` |
| Travelling? | `Travels` |
| Undo the booking | `UndoTrip` |
| Refund the traveller | `Refund` |
| Confirm the refund | `TellOff` |

## Scenarios

[trip-booking.feature](trip-booking.feature):

- Confirmed: both booked, the itinerary sent
- Cancelled: each booking undone, the transaction cancelled, the traveller told
- Called off before departure: the completed booking undone by compensation
- No decision recorded: the trip is not booked
- No room: the flight already booked is cancelled and the traveller told
- No seat: nothing is booked and the traveller told
