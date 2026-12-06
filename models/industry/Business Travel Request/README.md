# Business Travel Request

An employee asks to travel; the trip's cost is estimated; the manager approves, and international travel also needs a risk check by security; then flights and hotel are booked in parallel and the itinerary sent.

Area: Industry. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Estimate the cost | Service `travel.estimate` |  |
| Manager approves | Person (Manager) |  |
| Not approved | End |  |
| Security checks the destination | Person (Security) |  |
| Book flights | Service `travel.bookFlights` |  |
| Book the hotel | Service `travel.bookHotel` |  |
| Send the itinerary | Service `notify.itinerary` |  |
| Booked | End |  |

## Rules

- Approved → Abroad when `data.decision == 'approve'`
- Abroad → Risk when `data.international == true`
- Safe → Split when `data.riskOk == true`
- Approved → Denied otherwise
- Abroad → Split otherwise
- Safe → Denied otherwise

## Tests

4 scenarios (`Business Travel Request.feature`), every step and flow reached.
