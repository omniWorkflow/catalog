# Conference Trip Booking

A trip to a conference is booked in order: the conference place, then the flight, then the hotel; when the hotel is full the travel desk may pick another; if a later booking cannot be made the earlier ones are cancelled in reverse order and the traveller told.

Area: Industry. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Register for the conference | Service `events.register` |  |
| Sold out | On error |  |
| No place at the conference | End |  |
| Book the flight | Service `travel.bookFlight` |  |
| No flight | On error |  |
| Book the hotel | Service `travel.bookHotel` |  |
| Hotel full | On error |  |
| Travel desk picks another hotel | Person (TravelDesk) |  |
| Cancel the flight | Service `travel.cancelFlight` |  |
| Cancel the registration | Service `events.cancel` |  |
| Tell the traveller | Service `notify.tripFailed` |  |
| Trip cancelled | End |  |
| Send the itinerary | Service `notify.itinerary` |  |
| Trip booked | End |  |

## Rules

- Another → Stay when `data.hotel != ''`
- Another → CancelFlight otherwise

## Tests

5 scenarios (`Conference Trip Booking.feature`), every step and flow reached.
