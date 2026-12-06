# Product Listing Generation

A product's supplier sheet goes through AI steps one after another: pull out the specifications (a merchandiser fills any that are missing), write the listing, check it for claims the shop may not make (rewritten once, then left to the merchandiser), and the merchandiser approves it before it goes live.

Area: AI. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Pull out the specifications | Service `ai.extractSpecs` |  |
| Fill the gaps | Person (Merchandiser) |  |
| Write the listing | Service `ai.writeListing` |  |
| Check the claims | Service `ai.checkClaims` |  |
| Count the passes | Rule |  |
| Merchandiser approves | Person (Merchandiser) |  |
| Put it live | Service `shop.publishListing` |  |
| Listed | End |  |

## Rules

- Complete → Fill when `data.missing > 0`
- Clean → Approve when `data.claims == '' || data.passes >= 2`
- Complete → Merge otherwise
- Clean → Write otherwise

## Tests

2 scenarios (`Product Listing Generation.feature`), every step and flow reached.
