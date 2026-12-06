# Shipment Dispatch

The day's packed parcels are grouped by carrier, dangerous goods are declared before booking, the manifest is sent, the driver signs for the collection; a carrier that misses its slot is rebooked with the next one.

Area: Operations. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Group the parcels | Service `wms.parcelsFor` |  |
| Declare dangerous goods | Person (DgSpecialist) |  |
| Send the manifest | Service `carrier.manifest` |  |
| Driver signs for the collection | Person (Dock) |  |
| Slot missed (2 hours) | Timer |  |
| Rebook with the next carrier | Service `carrier.rebook` |  |
| Dispatched | End |  |

## Rules

- Dg → Declare when `data.dangerous == true`
- Dg → Merge otherwise

## Tests

2 scenarios (`Shipment Dispatch.feature`), every step and flow reached.
