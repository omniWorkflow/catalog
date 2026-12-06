# Personal Loan Application

A loan application is credit-scored and its affordability worked out (repayments no more than 35% of income); a clear case is decided automatically, a borderline one by an underwriter who may ask for documents; an offer is signed within 14 days and the money paid out.

Area: Industry. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Credit score | Service `bureau.score` |  |
| Affordability | Rule |  |
| Underwriter decides | Person (Underwriter) |  |
| Applicant uploads payslips | Person (Applicant) |  |
| Send the decline letter | Service `notify.declineLetter` |  |
| Declined | End |  |
| Applicant signs the offer | Person (Applicant) |  |
| 14 days | Timer |  |
| Offer lapsed | End |  |
| Offer refused | End |  |
| Pay out | Service `core.disburse` |  |
| Loan paid out | End |  |

## Rules

- Hard → Decline when `data.creditScore < 500 || data.ratio > 50`
- Rule → Offer when `data.creditScore >= 700 && data.ratio <= 35`
- Says → Offer when `data.decision == 'approve'`
- Says → Documents when `data.decision == 'documents'`
- Signed → Payout when `data.signed == true`
- Hard → Rule otherwise
- Rule → Underwrite otherwise
- Says → Decline otherwise
- Signed → NotSigned otherwise

## Tests

5 scenarios (`Personal Loan Application.feature`), every step and flow reached.
