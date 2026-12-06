# Tender

A tender is published, bids are taken until the closing date, then opened together; with no bids it is re-published once; a panel scores technical and price separately, the best combined score wins after a ten-day standstill in which losers may challenge.

Area: Procurement. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Publish the tender | Service `tender.publish` |  |
| Bids come in | Person (Procurement) |  |
| Closing date | Timer |  |
| Open the bids | Service `tender.openBids` |  |
| Count the publications | Rule |  |
| Tender failed | End |  |
| Score the technical bids | Person (Panel) |  |
| Score the prices | Service `tender.scorePrices` |  |
| Combine 60/40 | Rule |  |
| Standstill: challenges? | Person (Procurement) |  |
| Legal reviews the challenge | Person (Legal) |  |
| Award the contract | Service `tender.award` |  |
| Awarded | End |  |

## Rules

- AnyBids → Split when `data.bidCount > 0`
- Again → Failed when `data.publications > 2`
- Challenge → Legal when `data.challenged == true`
- Upheld → Split when `data.upheld == true`
- AnyBids → Retry otherwise
- Again → Publish otherwise
- Challenge → Award otherwise
- Upheld → Award otherwise

## Tests

3 scenarios (`Tender.feature`), every step and flow reached.
