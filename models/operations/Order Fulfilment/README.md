# Order Fulfilment

A paid order is allocated to the nearest warehouse with stock (split across two when none has it all), picked, packed and handed to the carrier; a pick that finds an item missing or damaged goes back to allocation.

Area: Operations. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Allocate to a warehouse | Service `wms.allocate` |  |
| Split the shipment | Rule |  |
| Pick | Person (Picker) |  |
| Release the allocation | Service `wms.release` |  |
| Pack | Person (Packer) |  |
| Book the carrier | Service `carrier.book` |  |
| Send tracking | Service `notify.tracking` |  |
| Shipped | End |  |

## Rules

- Split → SplitShip when `String(data.warehouses).includes(',')`
- PickOk → Pack when `data.pickOk == true`
- Split → Merge otherwise
- PickOk → Release otherwise

## Tests

2 scenarios (`Order Fulfilment.feature`), every step and flow reached.
