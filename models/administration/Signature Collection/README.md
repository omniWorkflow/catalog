# Signature Collection

A document goes out for electronic signature: the other party signs first (reminded weekly, withdrawn after 30 days), then our signatory; when both have signed it is sealed and filed; a party who declines sends it back to its owner.

Area: Administration. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Send for signature | Service `esign.send` |  |
| Other party signs | Person (Counterparty) |  |
| Each week | Timer |  |
| Remind them | Service `esign.remind` |  |
| Reminded | End |  |
| 30 days | Timer |  |
| Withdraw it | Service `esign.void` |  |
| Withdrawn | End |  |
| Our signatory signs | Person (Signatory) |  |
| Owner deals with the refusal | Person (DocumentOwner) |  |
| Declined | End |  |
| Seal and file | Service `esign.sealAndFile` |  |
| Fully signed | End |  |

## Rules

- TheySigned → WeSign when `data.signed == true`
- WeSigned → Seal when `data.signed == true`
- TheySigned → Owner otherwise
- WeSigned → Owner otherwise

## Tests

4 scenarios (`Signature Collection.feature`), every step and flow reached.
