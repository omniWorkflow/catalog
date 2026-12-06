# Annual Performance Review

The yearly review: the employee assesses themselves and the manager rates them; a gap of two points or more is calibrated by HR, a low rating needs an improvement plan, and the review is recorded. A reminder goes out if the self-assessment waits a week.

Area: HR. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Assess yourself | Person (Employee) |  |
| A week | Timer |  |
| Remind the employee | Service `notify.employee` |  |
| Reminded | End |  |
| Rate the employee | Person (Manager) |  |
| How far apart? | Rule |  |
| Calibrate the rating | Person (HR) |  |
| Hold the review meeting | Person (Manager) |  |
| Agree an improvement plan | Person (Manager) |  |
| Record the review | Service `hr.recordReview` |  |
| Reviewed | End |  |

## Rules

- BigGap → Calibrate when `data.gap >= 2`
- Low → ImprovementPlan when `data.rating <= 2`
- BigGap → Meeting otherwise
- Low → Record otherwise

## Tests

2 scenarios (`Annual Performance Review.feature`), every step and flow reached.
