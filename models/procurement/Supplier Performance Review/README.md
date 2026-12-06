# Supplier Performance Review

Each quarter a supplier is scored from its delivery, quality and invoice records and the buyer's rating; a good score keeps it preferred, a middling one gets an improvement plan checked after 90 days, a poor one goes to the category manager to keep or exit.

Area: Procurement. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Pull the metrics | Service `erp.supplierMetrics` |  |
| Buyer rates the relationship | Person (Buyer) |  |
| Score it | Rule |  |
| Keep preferred | Service `erp.setStatus` |  |
| Supplier kept | End |  |
| Agree an improvement plan | Person (Buyer) |  |
| Check the plan | Person (Buyer) |  |
| Category manager decides | Person (CategoryManager) |  |
| Kept under watch | End |  |
| Start the exit | Service `erp.setStatus` |  |
| Exiting | End |  |

## Rules

- Grade → Preferred when `data.score >= 80`
- Grade → Plan when `data.score >= 60`
- Improved → Kept when `data.improved == true`
- Keep → Watch when `data.decision == 'keep'`
- Grade → Category otherwise
- Improved → Category otherwise
- Keep → Exit otherwise

## Tests

4 scenarios (`Supplier Performance Review.feature`), every step and flow reached.
