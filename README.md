# OmniWorkflow model catalog

Business process models for [OmniWorkflow](https://omniworkflow.com) (OWF), each one ready to run and tested: its BPMN
model, its test scenarios, and what it does. Browse them at [catalog.omniworkflow.com](https://catalog.omniworkflow.com),
or take one from here into your own OWF installation (copy its folder's files into your `processes/` folder).

## What is here

```
models/
  <category>/<Model name>/
    <Model name>.bpmn       the model (BPMN 2.0, OWF's extensions)
    <Model name>.feature    its test scenarios (OWF's Gherkin)
    README.md               what it does, its steps and rules
  examples/<name>/          OWF's own examples, from BPMN Server
```

Categories: Administration, AI, Customer service, Finance, HR, Industry, IT, Operations, Procurement, Sales, Examples.

Every model in a category folder:

- runs in OWF as it is: its services are named, and its tests stub them;
- has test scenarios that all pass, and that together reach **every step and every flow** of the model;
- has a category and keywords (`owf:category`, `owf:keywords` on its process) and a description (its process's
  documentation): what the catalog shows and searches.

## Adding a model

Raise a pull request: see [CONTRIBUTING.md](CONTRIBUTING.md).
