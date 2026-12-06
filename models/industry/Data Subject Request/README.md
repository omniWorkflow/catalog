# Data Subject Request

A person asks to see, correct or erase their personal data; their identity is verified first; the request is answered within 30 days (the privacy team is warned at 25); an erasure is refused where the law requires the data to be kept.

Area: Industry. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Verify identity | Person (PrivacyTeam) |  |
| Not verified, closed | End |  |
| Export their data | Service `privacy.export` |  |
| Correct the records | Person (DataOwner) |  |
| Check legal holds | Service `privacy.retentionHolds` |  |
| Erase | Service `privacy.erase` |  |
| Refusal reason | Rule |  |
| Reply to the person | Person (PrivacyTeam) |  |
| 25 days | Timer |  |
| Warn the privacy team | Service `notify.privacyDeadline` |  |
| Deadline warning sent | End |  |
| Answered | End |  |

## Rules

- Verified → Kind when `data.verified == true`
- Kind → Export when `data.kind == 'access'`
- Kind → Correct when `data.kind == 'correct'`
- Keep → Refuse when `data.mustKeep == true`
- Verified → Unverified otherwise
- Kind → Holds otherwise
- Keep → Erase otherwise

## Tests

5 scenarios (`Data Subject Request.feature`), every step and flow reached.
