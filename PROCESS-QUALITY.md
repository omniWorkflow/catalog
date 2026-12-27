# Business process quality standard

Status: proposed for review — 2026-12-06.

## Objective

The catalog should contain reusable business process knowledge, not collections of tasks with artificial gateways. A small, correct subprocess is valuable; node count and diagram complexity are not quality measures.

## Scoring rubric (100 points)

| Criterion | Max | Evidence |
|---|---:|---|
| Business relevance | 15 | Clear trigger, business objective, scope, outcome, owner and recognizable use case |
| Business rules | 20 | Actual decisions, calculations, constraints and invariants; explicit data or documented service contracts |
| Scenario coverage | 15 | Realistic alternatives, exceptions, rework, cancellations and escalation where applicable |
| Process integrity | 10 | Correct BPMN semantics, guarded state changes, termination and synchronization |
| Business data | 10 | Meaningful input/output fields, object identifiers, state transitions and validation |
| Responsibilities | 10 | Roles, accountability, authorization, separation of duties when required |
| Automation and integration | 5 | Meaningful service contracts, events, external dependencies and failure handling where applicable |
| Test quality | 10 | Independent expected business outcomes, boundary, negative, permission and exception scenarios |
| Reusability | 5 | Configurable policies, data and thresholds; explicit assumptions and scope |

For each applicable criterion: zero = absent or fundamentally incorrect; approximately half = partially addressed; full points = complete for the stated scope and supported by evidence. Do not penalize small well-defined subprocesses for not modeling their caller. Mark nonapplicable expectations explicitly; judge the criterion against the appropriate scope. Never add nodes merely to raise a score.

| Score | Classification | Action |
|---|---|---|
| 85–100 | Excellent | Feature prominently |
| 70–84 | Good | Minor improvements |
| 50–69 | Incomplete | Significant enhancement |
| 30–49 | Superficial | Redesign |
| 0–29 | Placeholder | Remove or replace |

## Publication gates

A score of 70 is necessary but insufficient. The following block publication regardless of score (the [audit](AUDIT.md) finds them):
- An invalid or untested BPMN model, failed scenarios, or unmet repository contribution requirements.
- A critical business invariant violated on a reachable path (e.g. release without approval, payment without required authorization, or onboarding without required verification).
- Missing business-critical information treated as approval or success.
- A required side effect represented by an undocumented magic Boolean, without a meaningful service contract.
- Material missing negative, boundary, exception or authorization tests for the declared scope.
- Unclear ownership or misleading claims about production readiness.

Examples intended to teach BPMN syntax can be kept in a separately labeled educational collection. Reusable subprocesses have their own declared scope and contract, not a lower standard.

## Authoring procedure

1. Start with business context, actors, target entities, trigger, preconditions and successful/unsuccessful outcomes.
2. Write rules and invariants before drawing the diagram.
3. Develop a scenario matrix with concrete input, expected decision, state changes and prohibited outcomes.
4. Identify which logic belongs in the process, policy, application or external service. Specify service input/output and failure semantics. Do not hide the whole process behind a service.
5. Model the smallest BPMN structure that correctly implements those requirements. Include explicit review outcomes, meaningful loops and asynchronous events where justified.
6. Add independent Gherkin tests for the business scenarios. Verify forbidden actions never execute, data changes are correct and external effects are controlled.
7. Run model validation and tests in OWF; review diagram and domain correctness; record evidence, score and disposition.

## Initial catalog review

Inventory: 104 BPMN files. Initial qualitative static review of ten BPMN models and their corresponding feature files; these provisional total scores are not a completed criterion-by-criterion audit. The remaining 94 are unrated. No OWF runtime tests were executed during this review.

| Model | Preliminary score | Main issue / enhancement |
|---|---:|---|
| Supplier Invoice Approval | 78 | Useful duplicate check, tolerance, thresholds and escalation. Add receipt matching, supplier authorization, currency and duplicate-race handling; validate thresholds and missing data. |
| Insurance Claim | 77 | Good deductible calculation, investigation and appeals. Specify coverage limits, appeal authority, evidence, settlement and payment failure. |
| Purchase-to-Pay Cycle | 73 | Budget decision, quantity comparison, partial receipt and chasing. Missing invoice intake and three-way matching before payment; release blocked until fixed. |
| Customer Identity Verification | 68 | Parallel checks and risk routing. Missing/malformed screening or document score can fall through to low risk; fail closed and model beneficial-owner checks as appropriate. |
| Background Check | 49 | Useful narrow subprocess but lacks a documented evidence/consent/result contract, unavailable or disputed results and actionable tests. |
| Emergency Response | 46 | Critical classification and paging, but recovery completion closes the incident unconditionally. Model recovery verification, escalation and failed recovery. |
| Board Voting | 44 | Distribution immediately precedes tally; no explicit vote collection. Model eligible electorate, ballot period, quorum, abstention, threshold, ties and audit. |
| Design | 41 | Review completion always publishes; clarification ends rather than revalidates. Require explicit decision, revision-specific approval, rework and release guard. |
| Study | 40 | Invalid plan revision ends rather than revalidates; findings evaluation cannot request further investigation. Model acceptance criteria, evidence and iteration. |
| Resource Allocation | 38 | Availability Boolean hides selection. Model skill, effort, time window, capacity, conflicts, alternatives and reservation confirmation. |

A high score does not override a publication gate. The first three are promising examples, not production-ready endorsements. Review the weakest first and review control-critical models in parallel. The initial engineering Design redesign is a proposed pilot, not a certified model.

## Catalog-wide review register

For every model record: name, scope (business process / reusable subprocess / educational), per-criterion score, evidence from model and tests, overall score, critical defects, required enhancements, owner, review status, test run evidence and decision (retain / improve / redesign / remove). Keep unreviewed models explicitly unrated. Review overlapping models for consolidation; preserve distinct business variants where justified.

## Quality target

Prefer 25–40 excellent, genuinely reusable models over 100 superficial ones. Do not remove any existing model until its scope, overlap, dependency impact and replacement are reviewed.
