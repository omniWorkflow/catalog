# Adding a model to the catalog

The catalog takes models by pull request. A model is accepted when it meets the rules below; the review checks them.

## The quickest way

1. Make the model and its tests on [try.omniworkflow.com](https://try.omniworkflow.com) (or in your own OWF install).
   On the try site, the model editor's **Add to catalog** gives you its files and these steps.
2. Open the catalog's [upload page](https://github.com/omniWorkflow/catalog/upload/main/models) (sign in to GitHub) and
   drop the model's `.bpmn` and `.feature` files there. A policy goes on the
   [policies' page](https://github.com/omniWorkflow/catalog/upload/main/models/policies).
3. Say what the model does, and choose **Propose changes**: GitHub makes your copy of the repository and opens the pull
   request.

Or the usual way: fork, add the files under `models/`, open a pull request.

## Your own work

- The model is **yours**: you designed it, or you have the right to contribute it. Do not copy models, diagrams or
  scenarios from another collection, vendor or product, even renamed. A model written for the same purpose as one
  elsewhere is welcome; the steps, rules, scripts and names must be your own.
- No secrets, keys, real addresses of systems or personal data in the model or its tests.

## The files

```
models/<Model name>.bpmn
models/<Model name>.feature
models/policies/<Policy>.rules            (when the model attaches a policy of its own)
models/policies/<Policy>.rules.feature
```

**Name**: what it does, in plain words ("Expense Claim", "Supplier Onboarding"); the files and the process's `name` the
same. No folders per model or per category: the category is on the process.

## The model

- BPMN 2.0, as OWF's model editor saves it, with its diagram; it passes OWF's model check with no errors.
- Its process has:
  - a **description**: the process's documentation, a sentence or two on what it does and its main rules;
  - `owf:category`: one of the catalog's categories (Administration, AI, Customer service, Finance, HR, Industry, IT,
    Operations, Procurement, Sales, …); propose a new one in the pull request if none fits;
  - `owf:keywords`: five to eight words someone looking for it would type, comma separated.
  ```xml
  <bpmn:process id="ExpenseClaim" name="Expense Claim" owf:category="Finance"
      owf:keywords="expenses, reimbursement, receipts, travel, audit, payroll" isExecutable="true">
    <bpmn:documentation>An employee claims expenses; …</bpmn:documentation>
  ```
- **Each step is described** (its documentation): what it does and who does it, in one sentence. The catalog's Report
  and Simulate show it.
- Services are named (a service task's implementation, or a Camunda job type), not called directly: the installation
  that takes the model binds them to its own systems.

## Its tests

- A `.feature` file of scenarios in OWF's Gherkin, one for each way through the model.
- **Every scenario passes** in OWF, and together they reach every step and every flow of the model (the model
  editor's Test tab shows the coverage).
- Every service the model calls is **stubbed** in each scenario (`@stub service:<name>`): the tests need no outside
  system.
- A policy of its own comes with its tests (`<Policy>.rules.feature`), all passing.

## Before you raise the pull request

In OWF (the try site or your install): open the model in the model editor; the model check shows no errors; the Test
tab's **Run all** passes. A policy's own page runs its tests.
