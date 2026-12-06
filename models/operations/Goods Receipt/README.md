# Goods Receipt

A delivery is matched to its purchase order; quantities within 2% are accepted, larger differences go to the buyer; items needing inspection are sampled by quality before they are put away; a rejected lot is returned to the supplier.

Area: Operations. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Match to the order | Service `erp.poLine` |  |
| Difference | Rule |  |
| Buyer accepts the difference | Person (Buyer) |  |
| Sample the lot | Person (Quality) |  |
| Return to the supplier | Service `erp.returnToVendor` |  |
| Returned | End |  |
| Post the receipt and put away | Service `wms.putAway` |  |
| In stock | End |  |

## Rules

- Within → Inspect when `data.diffPct <= 2`
- BuyerOk → Inspect when `data.acceptDiff == true`
- Inspect → Sample when `data.inspect == true`
- LotOk → PutAway when `data.lotOk == true`
- Within → Buyer otherwise
- BuyerOk → ReturnLot otherwise
- Inspect → PutAway otherwise
- LotOk → ReturnLot otherwise

## Tests

4 scenarios (`Goods Receipt.feature`), every step and flow reached.
