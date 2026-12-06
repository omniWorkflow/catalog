# Proposal Response

A request for proposal is assessed for go or no-go; on go, the solution, the pricing and the legal review are written in parallel, the bid manager assembles them, an executive signs off before the deadline, and the outcome is recorded when the buyer decides.

Area: Sales. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Go or no-go | Person (BidManager) |  |
| Decline politely | Service `crm.declineRfp` |  |
| Declined | End |  |
| Write the solution | Person (SolutionsEngineer) |  |
| Price it | Person (Finance) |  |
| Review the terms | Person (Legal) |  |
| Assemble the proposal | Person (BidManager) |  |
| Executive signs off | Person (Executive) |  |
| Deadline | Timer |  |
| Deadline missed | End |  |
| Submit | Service `crm.submitProposal` |  |
| Record the buyer's decision | Person (BidManager) |  |
| Start the contract | Service `contracts.start` |  |
| Won | End |  |
| Lost | End |  |

## Rules

- Go → Split when `data.go == true`
- Signed → Submit when `data.decision == 'approve'`
- Won → Contract when `data.won == true`
- Go → Decline otherwise
- Signed → Assemble otherwise
- Won → LostEnd otherwise

## Tests

4 scenarios (`Proposal Response.feature`), every step and flow reached.
