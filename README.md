# OmniWorkflow model catalog

Business process models for [OmniWorkflow](https://omniworkflow.com) (OWF), each one ready to run and tested: its BPMN
model, its test scenarios, and what each step does. Browse them, simulate them and take them at
[catalog.omniworkflow.com](https://catalog.omniworkflow.com).

## What is here

```
models/
  <Model name>.bpmn             the model (BPMN 2.0, OWF's extensions); its category and keywords on its process
  <Model name>.feature          its test scenarios (OWF's Gherkin)
  policies/
    <Policy>.rules              a policy models attach (who works on a task, by when, who is told, who may see it)
    <Policy>.rules.feature      the policy's own tests
```

One folder, flat: a model's category is `owf:category` on its process, not a folder. Every model:

- runs in OWF as it is: its services are named, and its tests stub them;
- has test scenarios that all pass;
- has a description on its process and on each step, a category and keywords: what the catalog shows and searches.

## Taking a model

- **Into an OWF install you have:** on the catalog, a model's **Download** gives its package (`.owf.zip`); import it on
  your site (**Processes → Import**). Or copy its files into your `processes/` folder (a policy into
  `processes/policies/`).
- **No OWF yet:** `npx @omniworkflow/owf init my-workflows` (the older name works too: `npx bpmn-server init`), put the
  model's files in `my-workflows/processes/`, then `npm start` in `my-workflows`. The catalog's **Install** says it
  step by step.

## Adding a model

By pull request: see [CONTRIBUTING.md](CONTRIBUTING.md).
