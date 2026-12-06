# Quote Approval

A quote is priced from the price list; a discount up to 10% is the rep's own, up to 25% needs the sales manager, more needs finance as well; a quote is valid for 30 days and the customer accepts, asks for a revision, or lets it lapse.

Area: Sales. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Price it | Service `pricing.listPrice` |  |
| Work out the total | Rule |  |
| Sales manager approves | Person (SalesManager) |  |
| Finance approves | Person (Finance) |  |
| Rework the discount | Person (SalesRep) |  |
| Send the quote | Service `crm.sendQuote` |  |
| Customer responds | Person (Customer) |  |
| 30 days | Timer |  |
| Quote lapsed | End |  |
| Quote accepted | End |  |

## Rules

- Band → Manager when `data.discount > 10`
- ManagerOk → Deep when `data.decision == 'approve'`
- Deep → Finance when `data.discount > 25`
- FinanceOk → Send when `data.decision == 'approve'`
- Response → Won when `data.response == 'accept'`
- Band → Send otherwise
- ManagerOk → Rework otherwise
- Deep → Send otherwise
- FinanceOk → Rework otherwise
- Response → Rework otherwise

## Tests

3 scenarios (`Quote Approval.feature`), every step and flow reached.
