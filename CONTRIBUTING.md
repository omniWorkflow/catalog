# Contributing to the Business Knowledge Catalog

The catalog takes business knowledge and executable models by pull request. For canonical concepts and industry patterns, follow [AGENTS.md](AGENTS.md). This guide covers process and policy contributions to the unified layout.

## The quickest way

1. Make the model and its tests on [try.omniworkflow.com](https://try.omniworkflow.com) (or in your own OWF install).
   On the try site, the model editor's **Add to catalog** gives you its files and these steps.
2. Fork the repository and add the complete process package under `processes/<industry>/<process>/`, or the policy and tests under `policies/`. Use the target branch that contains the unified layout.
3. Open a pull request explaining the business purpose, canonical object links, rules, scenarios and test results. The try site's exported files may need to be arranged into the unified package layout.

## Your own work

- The model is **yours**: you designed it, or you have the right to contribute it. Do not copy models, diagrams or
  scenarios from another collection, vendor or product, even renamed. A model written for the same purpose as one
  elsewhere is welcome; the steps, rules, scripts and names must be your own.
- No secrets, keys, real addresses of systems or personal data in the model or its tests.

## The files

```text
processes/<industry>/<process>/<process>.md
processes/<industry>/<process>/<process>.bpmn
processes/<industry>/<process>/<process>.feature
policies/<Policy>.rules
policies/<Policy>.rules.feature
```

Use a descriptive title and consistent package filenames. Industry folders are a discovery layout, not the semantic owner of a process. Link the primary canonical business object first and related objects thereafter.

## The model

- BPMN 2.0, as OWF's model editor saves it, with its diagram; it passes OWF's model check with no errors.
- The companion Markdown describes purpose, performers, steps, policies where applicable and scenarios. Its front matter carries `type: workflow`, `title`, `description`, `tags`, `category`, `industries`, `objects`, `model` and `tests`. Use canonical entity paths in `objects`; document unresolved concepts in `objects-missing` when applicable. Discovery metadata belongs in Markdown, not BPMN `owf:category`/`owf:keywords` extensions.
- BPMN process documentation describes the behavior and principal business rules.
- **Each step is described** (its documentation): what it does and who does it, in one sentence. The catalog's Report
  and Simulate show it.
- Services are named (a service task's implementation, or a Camunda job type), not called directly: the installation
  that takes the model binds them to its own systems.

## Its tests

- A `.feature` file of scenarios in OWF's Gherkin, covering business outcomes, alternative paths and meaningful rule violations or failures; structural coverage alone does not establish business correctness.
- **Every scenario passes** in OWF, and together they reach every step and every flow of the model (the model
  editor's Test tab shows the coverage).
- Every service the model calls is **stubbed** in each scenario (`@stub service:<name>`): the tests need no outside
  system.
- A policy of its own comes with its tests (`<Policy>.rules.feature`), all passing.

## Before you raise the pull request

In OWF (the try site or your install): open the model in the model editor; the model check shows no errors; the Test
tab's **Run all** passes. A policy's own page runs its tests.
