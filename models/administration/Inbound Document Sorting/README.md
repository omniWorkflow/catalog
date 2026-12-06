# Inbound Document Sorting

A scanned document is read and given a type with a confidence; under 85% a clerk sorts it; invoices are registered with accounts payable, contracts filed with legal, complaints opened as cases, anything else archived.

Area: Administration. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Read and type it | Service `capture.classify` |  |
| Clerk sorts it | Person (MailRoom) |  |
| Register with payables | Service `ap.registerInvoice` |  |
| File with legal | Service `legal.file` |  |
| Open a case | Service `crm.openCase` |  |
| Archive | Service `dms.archive` |  |
| Sorted | End |  |

## Rules

- Sure → Merge when `data.confidence >= 0.85`
- Type → Invoice when `data.docType == 'invoice'`
- Type → Contract when `data.docType == 'contract'`
- Type → Complaint when `data.docType == 'complaint'`
- Sure → Clerk otherwise
- Type → Archive otherwise

## Tests

4 scenarios (`Inbound Document Sorting.feature`), every step and flow reached.
