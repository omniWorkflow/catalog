# Training Course Request

Someone asks to attend a course: mandatory training is booked directly, other courses need the manager and, over 2,000, HR as well; after the course attendance is confirmed and the completion recorded, or a no-show noted.

Area: HR. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Manager approves | Person (Manager) |  |
| HR approves | Person (HR) |  |
| Request declined | End |  |
| Book the course | Service `learning.book` |  |
| Confirm attendance | Person (Employee) |  |
| Record the completion | Service `learning.recordCompletion` |  |
| Course completed | End |  |
| No-show noted | End |  |

## Rules

- IsMandatory → Book when `data.mandatory == true`
- ManagerSaid → Costly when `data.decision == 'approve'`
- Costly → HRApproves when `data.cost > 2000`
- HRSaid → Book when `data.hrDecision == 'approve'`
- Attended → RecordCompletion when `data.attended == true`
- IsMandatory → ManagerApproves otherwise
- ManagerSaid → Declined otherwise
- Costly → Book otherwise
- HRSaid → Declined otherwise
- Attended → NoShow otherwise

## Tests

5 scenarios (`Training Course Request.feature`), every step and flow reached.
