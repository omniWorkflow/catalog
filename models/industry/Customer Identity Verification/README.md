# Customer Identity Verification

A new bank customer's identity document is verified while they are screened against sanctions and politically exposed persons; a business customer also declares its owners; a risk rating decides: low opens the account, medium needs a second document, high goes to enhanced due diligence by compliance.

Area: Industry. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Verify the identity document | Service `idv.verify` |  |
| Sanctions and PEP screening | Service `compliance.screenPerson` |  |
| Declare the owners | Person (Applicant) |  |
| Risk rating | Rule |  |
| Refused (sanctions) | End |  |
| Second document | Person (Onboarding) |  |
| Enhanced due diligence | Person (Compliance) |  |
| Declined | End |  |
| Record the extra checks | Service `audit.log` |  |
| Open the account | Service `core.openAccount` |  |
| Account opened | End |  |

## Rules

- Business → Owners when `data.kind == 'business'`
- Hit → Blocked when `data.risk == 'blocked'`
- Risk → Open when `data.risk == 'low'`
- Risk → SecondDoc when `data.risk == 'medium'`
- Verified → Record when `data.verified == true`
- Business → Merge otherwise
- Hit → Risk otherwise
- Risk → Edd otherwise
- Verified → Declined otherwise

## Tests

4 scenarios (`Customer Identity Verification.feature`), every step and flow reached.
