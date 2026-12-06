# Content Publishing Review

An article is checked automatically for broken links and readability, then by an editor, who may send it back; one that makes product or financial claims also goes to compliance; approved articles are scheduled and published.

Area: Administration. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Check links and readability | Service `cms.lint` |  |
| Author revises | Person (Author) |  |
| Editor reviews | Person (Editor) |  |
| Compliance reviews | Person (Compliance) |  |
| Schedule and publish | Service `cms.publish` |  |
| Published | End |  |

## Rules

- Links → Revise when `data.brokenLinks > 0`
- EditorSays → Claims when `data.decision == 'approve'`
- Claims → Compliance when `data.makesClaims == true`
- ComplianceSays → Schedule when `data.decision == 'approve'`
- Links → Editor otherwise
- EditorSays → Revise otherwise
- Claims → Schedule otherwise
- ComplianceSays → Revise otherwise

## Tests

3 scenarios (`Content Publishing Review.feature`), every step and flow reached.
