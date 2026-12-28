# Model and policy audit

How to audit a process model (`.bpmn`, its tests `.feature`, its page `.md`) or a policy (`.rules`, its tests
`.rules.feature`) for defects: a case that gets stuck, a decision that ignores its answer, a loop with no way out,
rework that never comes back for review, a promise the model does not keep. The [quality standard](PROCESS-QUALITY.md)
scores how good a model is; this audit finds what is wrong with it. A model with an open audit error does not pass the
standard's publication gates, whatever its score.

## When

- Every new or changed model or policy, before it is merged.
- The whole catalog after a change to the engine, the audit or a shared policy.
- Automatically, on every pull request and push to `main` ([.github/workflows/audit.yml](.github/workflows/audit.yml)):
  the validator, the tool's tests, and the structure and logic layers over the whole catalog. An error fails the check.
- Before a release: the release bundle is made only from a catalog that passes (below, [Releasing](#releasing)).

## How

Run each layer in order. Each one finds what the one before cannot.

1. **Structure**: the engine's model check (`bpmn-server verify`). Broken references, invalid timers, unreachable
   steps, a step with no way on. The audit tool runs it first (its findings are `S:<code>`) when a built bpmn-server
   is beside the catalog, or named with `--engine`.
2. **Logic**: the audit tool's checks below, from the root of the repository:

   ```bash
   node tools/model-audit/audit.mjs                       # the whole catalog
   node tools/model-audit/audit.mjs processes/cross-industry/tender   # one model, or any folder or file
   ```

3. **Scenarios**: every scenario passes in OWF, and together they reach every step, every way out of every decision
   and every end. A defect the audit finds gets a scenario that fails before the fix and passes after it.
4. **Review**: a person (or an agent reviewing as one) goes through the [reviewer checklist](#reviewer-checklist): what
   needs knowing what the business means, which no tool can check.

## The tool's checks

Severity: **error** blocks the merge; **warning** is resolved or accepted with a reason; **info** is read and judged.

### Models

| Check | Finds | Why it matters | Usually resolved by |
|---|---|---|---|
| M1 | A decision with no default way whose conditions do not cover every value | A value none of them matches leaves the case stuck | A default way, or conditions that cover every value |
| M2 | Two ways out of one decision whose conditions can both hold | The way taken depends on the order of the flows in the file, not on the rule | Conditions that exclude each other (`>= 60 && < 80`) |
| M3 | A "not empty" test (`!= ''`) with no check for a missing value | `undefined != ''` is true: when a service returns nothing, the case takes the "found" way | Test for the value being present (`data.x != null && data.x != ''`) |
| M4 | A person is asked a decision (yes/no, a choice, "approved", "paid", "repaired") and nothing reads the answer | The process goes on the same way whatever they answer | A decision on the answer, or remove the question |
| M5 | A loop that nothing counts and no timer leaves | It can go round for ever; with no way out at all, it never ends | A count with a limit, a timer, or a way to give up; or accept it when a person decides each round |
| M6 | Work is sent back (revise, correct, clarify, "request missing documents") and the case then ends, or goes on without the work being looked at again | The corrected work is never checked; "returned" is recorded as an outcome | A way back to the check or review |
| M7 | A refusal, cancellation or failure ends with no step that tells anyone (info) | The person waiting is never told | A notice, or accept it when the caller tells them |
| M8 | The page or documentation names a period ("within 72 hours", "weekly", "ten-day standstill") that no timer, condition or policy has | The model does not keep a promise its description makes | A timer or rule, or a description that says what the model does |
| M9 | A value worked out by a script that nothing uses afterwards (info) | A rule that was meant to decide something does not | Use it, or remove it |
| M10 | A condition reads data that nothing sets | The decision always sees it missing | Set it (a form, an output), or fix the name |
| M11 | A decision whose default way, when no condition holds, leads to success (approve, pay, book) while its other ways are refusals | Missing information is treated as approval: a publication gate of the quality standard | Make the default the safe way, and test for success explicitly |
| M12 | An end no scenario checks (info); a model with no tests (warning) | That outcome is untested | A scenario that ends there |
| M13 | A policy the model attaches that does not exist | The policy is silently not applied | Add the policy, or fix the name |
| M14 | No business request (`<name>.txt`), or an empty one | Nothing says what was asked for; the model can not be made again from it | Write it ([AGENTS.md](AGENTS.md), The business request) |
| M15 | A wait on a person or a message with no deadline, reminder or escalation: no timer on it or around it, no timed rule in its policy, no timer it races | The case can wait for ever | Add a reminder, an escalation or a lapse, or accept it with the reason (who chases it outside the model) |
| M16 | A task for a role in no lane, or in a lane not named exactly as its group; a task for one person in a lane | OWF offers a lane's tasks to the group of the lane's name too: another group may take it | Put it in the lane named as its group (`AppOwner`, not `App Owner`) |
| M17 | An element's documentation that is not its first child (a process's after its lanes, say) | Not valid BPMN: a reader that looks for the description where BPMN puts it finds none, as the catalog site did | Move the documentation first in the element |

### Policies

| Check | Finds | Why it matters |
|---|---|---|
| P1 | A "first row that matches" table with no row for everything else (`-`) | A value no row matches gets nothing: no due date, no priority |
| P2 | A row that can never match (after the catch-all, or covered by a row above it) | The rule the row states is never applied |
| P3 | An assignment with no one to fall back on | When no one matches, the task is left unassigned |
| P4 | Data the policy reads that a model attaching it never sets; a policy no model attaches (info) | The rule sees the value missing in that model |
| P5 | No tests; fewer scenarios than rules (info); a denial no scenario checks | A rule is untested |

## Reviewer checklist

The tool reads the model's structure and data. These need knowing what the business means. For each model:

- **R1 Invariants.** List what must never happen (pay without approval, release without verification, onboard a
  supplier whose checks failed) and trace every path to confirm none reaches it. A failed check is passed only by
  the same check run again, not by a different one.
- **R2 Decisions see every option.** Each decision can produce every outcome the business has (an AI asked to "refund
  or refuse" returns a refusal the process acts on), and each outcome has its way out.
- **R3 Answers are used as meant.** A yes/no that M4 did not flag is still read where it matters: "contained" decides
  whether the case closes as handled, "paid" whether the order is released.
- **R4 Money and quantities.** Nothing pays or refunds more than was owed, ordered or approved; a recalculated value
  is recalculated again when what it depends on changes.
- **R5 State is reset.** A flag set by an earlier decision (fraud suspected, on hold) is cleared when a later decision
  overturns it.
- **R6 Waits have an end.** Every wait on a person or another party (a customer's confirmation, a fee payment, a
  supplier) has a deadline and something that happens at it.
- **R7 Rework comes back.** Work sent back is checked again by whoever rejected it; a repeat check runs again after
  an adjustment.
- **R8 Identity.** Separation of duties compares signed-in people, not names typed into a form.
- **R9 Undo is complete.** When a later step fails or the case is cancelled, everything already done is undone
  (bookings released, refunds issued), not only what the cancelling step names.
- **R10 Scope of events.** A message or signal reaches only the cases it is meant for.
- **R11 Outcomes are told.** Each outcome reaches the person who asked, or the caller is documented as telling them
  (M7 lists the refusals; approvals and closures need the same).
- **R12 The page matches the model.** The `.md`, the process documentation and the task descriptions describe what
  the model does: no feature the model lacks, no step it skips.
- **R13 The model does what was asked.** The business request (`<name>.txt`) and the model agree: every rule
  the request states is in the model, and a change to what the model does for the business is in the request too.

For each policy: its thresholds and roles agree with the models that attach it; every rule, and every row of a
table, has a scenario; a denial is tested. And:

- **What a rule does is checked, not only that it ran.** The tests' coverage counts a rule reached; a scenario must
  say what it did (who is reminded, the priority, the due date). A reminder to `${actors.candidate}` on a task the
  policy assigns to one person reminded no one, and every test passed.
- **No one acts on their own case (R8).** A policy that chooses among a group (auditors, approvers) keeps out the
  person the case is about: a rule that sends their own to the group instead, and a denial when they ask to complete it.

## Triage

Each finding is one of:

- **A defect**: write a scenario that fails, fix the model or policy, run the scenarios and the audit again.
- **Accepted**: the behaviour is what the business wants. Record it in the page's front matter with the reason, and
  the audit shows it as accepted instead of counting it:

  ```yaml
  audit-accepted: ["M5 Review: a person decides each round; the design lead stops a design that keeps failing"]
  ```

  The form is `<check> [<element id>]: <reason>`; without an element id it accepts every finding of that check in
  the model. The element id is the one the finding is at (the tool prints it for a loop, `[at <id>]`, and `--json`
  gives it for every finding).
- **A false finding**: the tool is wrong. Improve the check in `tools/model-audit/` (with a test), do not accept it.

## Passing

A model or policy passes the audit when the structure layer and the tool report no error, every warning is fixed or
accepted, its scenarios pass and cover every end, and the reviewer checklist is done. Record the review in the pull
request: the tool's output, the findings fixed, the ones accepted and why.

## Diagrams

A model's diagram (`<name>.svg` beside it) is drawn from the model, never edited: the picture OWF draws (the model
page's, the catalog site's). After a change to a model, draw it again and commit it with the model:

```bash
node tools/diagrams/diagrams.mjs                 # every diagram there is, drawn again; or a model's folder
node tools/diagrams/diagrams.mjs --all           # and one for each model that has none
node tools/diagrams/diagrams.mjs --check         # what CI runs: exits 1 when a diagram is not its model's
```

A site shows a model's `.svg` when there is one, so a stale one shows an older model; a model with none is drawn when
it is shown. The release bundle has one for every model.

## Releasing

The catalog ships as a release bundle: the catalog at a commit, with each scenario's run as a test case (its steps,
data and logs: the read-only catalog site shows these runs, and simulates from them, without running the engine), every
policy's test results, and the audit's findings. The catalog site cannot make one; it is made with bpmn-internal's try
app, which runs models:

```bash
cd bpmn-internal/apps/try
npm run catalog-bundle -- --tar        # the catalog's last commit; --catalog <checkout>, --engine <bpmn-server>
```

It runs the audit (layers 1 and 2), every scenario and every policy test, draws every model's diagram, and writes `bundles/catalog-<commit>/`:

| | |
|---|---|
| `processes/<industry>/<name>/test-cases/<scenario>.json` | each scenario's run (bpmn-web's `owf-test-case` file) |
| `test-results.json`, `TEST-RESULTS.md` | every scenario's and policy test's result, the totals, the engine's version |
| `audit.json` | the audit's findings |
| `processes/<industry>/<name>/<name>.svg` | every model's diagram, drawn from it |

It exits 1, and the bundle is not to be shipped, when a scenario or a policy test fails or the audit finds an error.
A bundle is served by the catalog app (bpmn-server `apps/catalog`, `CATALOG_PATH=<bundle>`). A test case whose model
has changed since it ran is not shown as that model's run: a changed model needs a new bundle. Test cases are not
committed: they are made again from the scenarios at every release.
