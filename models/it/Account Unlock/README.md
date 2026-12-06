# Account Unlock

Someone locked out of their account proves who they are with a one-time code; three failed codes send them to the service desk to verify by a call; the password is reset and they must change it at the next sign-in.

Area: IT. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Send a one-time code | Service `iam.sendCode` |  |
| Enter the code | Person (Requester) |  |
| Check the code | Service `iam.checkCode` |  |
| Count the attempts | Rule |  |
| Verify by a call | Person (ServiceDesk) |  |
| Report to security | Service `security.report` |  |
| Reported to security | End |  |
| Reset, change at next sign-in | Service `iam.resetPassword` |  |
| Unlocked | End |  |

## Rules

- Valid → Reset when `data.valid == true`
- Tries → Desk when `data.attempts >= 3`
- Verified → Reset when `data.verified == true`
- Valid → Tries otherwise
- Tries → EnterCode otherwise
- Verified → Report otherwise

## Tests

3 scenarios (`Account Unlock.feature`), every step and flow reached.
