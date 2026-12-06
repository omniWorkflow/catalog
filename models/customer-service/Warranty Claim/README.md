# Warranty Claim

A customer reports a fault: in warranty it is diagnosed and repaired, replaced, or returned as no fault found; out of warranty the customer gets a repair quote to accept or decline.

Area: Customer service. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Look up the warranty | Service `warranty.lookup` |  |
| Quote the repair | Service `service.quote` |  |
| Customer decides | Person (Customer) |  |
| Not repaired | End |  |
| Diagnose | Person (Technician) |  |
| Repair it | Person (Technician) |  |
| Send a replacement | Service `logistics.sendReplacement` |  |
| Replaced | End |  |
| Return the unit | Service `logistics.returnUnit` |  |
| Unit returned | End |  |

## Rules

- Covered → Diagnose when `data.inWarranty == true`
- Accepts → Diagnose when `data.acceptQuote == true`
- Diagnosis → Repair when `data.diagnosis == 'repair'`
- Diagnosis → Replace when `data.diagnosis == 'replace'`
- Covered → Quote otherwise
- Accepts → NoRepair otherwise
- Diagnosis → ReturnUnit otherwise

## Tests

4 scenarios (`Warranty Claim.feature`), every step and flow reached.
