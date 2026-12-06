# Adding a model to the catalog

The catalog takes models by pull request. A model is accepted when it meets the rules below; the review checks them.

## Your own work

- The model is **yours**: you designed it, or you have the right to contribute it. Do not copy models, diagrams or
  scenarios from another collection, vendor or product, even renamed. A model written for the same purpose as one
  elsewhere is welcome; the steps, rules, scripts and names must be your own.
- No secrets, keys, real addresses of systems or personal data in the model or its tests.

## One folder per model

```
models/<category>/<Model name>/
  <Model name>.bpmn
  <Model name>.feature
  README.md
```

- **Category**: one of the existing folders (Administration, AI, Customer service, Finance, HR, Industry, IT,
  Operations, Procurement, Sales); propose a new one in the pull request if none fits.
- **Name**: what it does, in plain words ("Expense Claim", "Supplier Onboarding"); the folder, the files and the
  process's `name` the same.

## The model

- BPMN 2.0, as OWF's model editor saves it; it passes OWF's model check with no errors.
- Its process has:
  - a **description**: the process's `documentation`, a sentence or two on what it does and its main rules;
  - `owf:category`: its category, as its folder;
  - `owf:keywords`: five to eight words someone looking for it would type (its purpose, synonyms, the industry's words),
    comma separated.
  ```xml
  <bpmn:process id="ExpenseClaim" name="Expense Claim" owf:category="Finance"
      owf:keywords="expenses, reimbursement, receipts, travel, audit, payroll" isExecutable="true">
    <bpmn:documentation>An employee claims expenses; …</bpmn:documentation>
  ```
- Services are named (a service task's implementation, or a Camunda job type), not called directly: the installation
  that takes the model binds them to its own systems.

## Its tests

- A `.feature` file of scenarios in OWF's Gherkin, one for each way through the model.
- **Every scenario passes** in OWF.
- Together they reach **every step and every flow** of the model (OWF's Test tab shows the coverage: 100%).
- Every service the model calls is **stubbed** in each scenario (`@stub service:<name>`): the tests need no outside
  system.

## Its README

What it is for, its steps (who does what), its rules (the conditions, the limits, the deadlines), and its scenarios.

## Checking before you raise the pull request

Copy the model's files into an OWF installation's `processes/` folder, open it in the model editor, and run its tests
from the Test tab: all pass, 100% reached, and the model check has no errors.
