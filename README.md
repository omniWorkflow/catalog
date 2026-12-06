# Business Knowledge Catalog

Reusable business knowledge for AI-assisted engineering of integrated business environments, combining the canonical business model, industry patterns, modeling patterns, business processes and policies in one repository.

## What is this catalog?

The catalog captures **what businesses manage, what they need to do, and how their work is performed**. Its purpose is to let AI and human designers understand business requirements, select and compose reusable knowledge, and realize it through verified software capabilities and executable workflows, rather than inventing every application independently.

It is a catalog of business knowledge, not a collection of separate applications, a runtime database, or only a BPMN library. See the [strategic vision](VISION.md) for the broader direction: moving from AI-generated applications toward AI-extensible business environments.

The immediate focus is the **metamodel and the relationships between kinds of knowledge**. The current contents provide material to exercise that structure; their completeness and quality are separate questions.

The catalog supports [Method Driven Engineering (MDE)](https://github.com/AI-MDE/mde) for requirements selection and composition, and [OmniWorkflow (OWF)](https://github.com/omniWorkflow/owf) for executable workflow realization. MDE consults the catalog when eliciting requirements for a new business domain or capability; see the [industry-patterns feature](https://github.com/AI-MDE/mde/blob/main/method/features/business-requirements/industry-patterns.md).

The industry patterns adapt recurring business concepts inspired by *The Data Model Resource Book, Revised Edition, Volume 2: A Library of Universal Data Models by Industry Types*. This is a derived MDE planning and knowledge resource, not a reproduction of the book.

## The conceptual metamodel

| Concept | Meaning |
|---|---|
| Subject | A coherent area of business knowledge with one responsibility; the principal semantic organizing unit. |
| Business entity | A reusable business concept with attributes, relationships, operations and lifecycle. |
| Industry pattern | An industry-specific selection, specialization and interpretation of subjects and their concepts. |
| Modeling pattern | A reusable structure of business requirements (e.g. case, assignment, approval or scheduling), bound to existing concepts. |
| Business capability | What the business needs to be able to do, independent of implementation. |
| Business rule | A constraint, decision or invariant governing business behavior. |
| Business role | A responsibility or capacity in which a participant acts. |
| Use case | An interaction that achieves a business objective, with preconditions, outcomes and alternatives. |
| Workspace | A first-class, on-demand composition of scope, UIs, actions and contracts, optionally based on a reusable template; see [Workspace pattern](modeling-patterns/workspace.md). |
| Business process | Coordinated behavior that achieves a business outcome by acting on business entities and realizing requirements. |
| Policy | A configurable rule or governance mechanism controlling how work or decisions are carried out. |
| Scenario | Concrete circumstances and expected business outcomes used to establish or verify behavior. |
| Executable realization | An implementation artifact, such as BPMN, a policy file or an executable test; distinct from the business meaning it realizes. |

The existing canonical model groups entities within subjects using its current ABE structure. This overview does not prescribe changes to that grouping or require every kind of concept to become a runtime entity.

```mermaid
flowchart TD
    I[Industry pattern] -->|selects and specializes| S[Subject]
    S -->|organizes| E[Business entities]
    S -->|owns reusable requirements| R[Capabilities, rules, roles, use cases and conceptual workflows]
    P[Modeling pattern] -->|binds to| E
    B[Business process] -->|acts on| E
    B -->|realizes| R
    W[Workspace] -->|presents| E
    W -->|exposes work and actions| B
    W -->|uses| C[Shared contracts]
    B -->|uses| C
    B -->|governed by| G[Policies]
    W -->|scoped by| G
    B -->|implemented by| X[Executable artifacts]
    T[Business scenarios] -->|verify| B
```

## From business knowledge to running environments

The catalog supports discovery, assessment, composition, realization and verification. The operational composition model uses three independent, potentially hierarchical perspectives:

| Concept | Responsibility |
|---|---|
| Target | References the business object on which work is performed; preserves business context. |
| Work | Represents manual and process-generated cases, tasks and other work. |
| Resource | Represents people, groups or other capacity that can perform work. |
| Responsibility | Links an internal or external participant to a target in an accountable capacity. Distinct from assignment to a work item. |
| [Workspace](modeling-patterns/workspace.md) | First-class interaction model composed of UIs, scope, views, actions and capabilities over the three towers. |
| Contract | Declares a business-facing interface shared by workspaces, workflows and functional components. |
| Connector | Adapts communication with an existing system or tool; a binding selects the provider. |

Workspace is the entry point for composing a business environment: start with its business purpose and participants, select the necessary knowledge and capabilities, then bind services and connectors and construct the required UIs. Workspaces are constructed on demand; the catalog retains templates, not exhaustive predefined workspace definitions. Our initial reference template is the Engineering / HR environment illustrated in [VISION.md](VISION.md#4-illustrative-composition-the-hr-demo).

A client contact may hold project responsibility and act as an external resource when assigned work. Policies govern access independently of responsibility. These are conceptual composition relationships, not a change to canonical entity ownership or a claim that all runtime features exist.

OWF remains usable standalone, without MDE. It can also be embedded in existing applications or selected automatically by an AI application integrator when workflow is needed. Both modes share the knowledge base, contracts and reusable connector definitions. Workspace contracts can be satisfied by horizontal services, AI-generated components or existing applications. See [VISION.md](VISION.md) for the adoption model and the HR/workforce/project/client illustration.

## Architect-led composition

The primary engineering workflow is for an architect to drag and drop subject matters, capabilities and workspace templates into an application composition. Two logical trees support this: the subject-based catalog (Subject → Capability → Concept, with industries as subject collections) and workspace templates/compositions. A subject can have an associated workspace template, but workspaces may span subjects. AI resolves dependencies, reconciles shared concepts, selects execution mechanisms and binds connectors; the architect controls scope and reviews the result.

See [Architect-led composition](docs/architect-composition.md) for the proposed structure and primary process. The existing Subject → ABE → Entity storage and process packages remain unchanged.

## Coherent model

The [canonical model](model/README.md) owns reusable business definitions and behavior. It carries **common models only**, organized as **Subject → ABE → Entity**: a subject is an area of reusable business knowledge with one responsibility (Parties and Roles, Agreements, Billing and Payments, Workforce, …). Industries are patterns: they select and explain subjects and name what an application typically adds; the application adds its own concepts. Start with the [Subject index](model/subjects/index.md), or see how the model was [reclassified by subject](docs/subject-reclassification.md).

## Business processes and subject matter

The business process catalog extends the canonical model with reusable executable behavior. A process is not a disconnected diagram: it has business meaning that is linked to the rest of the model.

**Subject matter is the semantic connection.** The primary business object identifies what the process is about. Its canonical subject establishes the process's principal business context; related objects may belong to other subjects. A process may participate in several subjects and apply to several industries, without creating duplicate definitions or duplicate process artifacts. A cross-subject process should have one clear semantic owner based on its business responsibility, with explicit references to the other participating subjects.

For example, a claim settlement process belongs to the Insurance Coverage and Claims subject by responsibility, while also using concepts from Finance and Documents. Insurance is an industry discovery view, not a second copy of those subjects.

The existing process packages use `processes/<industry>/<process>/`, with three complementary artifacts:

| Artifact | Purpose |
|---|---|
| Markdown (`.md`) | Business description, industry classification, business object references, performers, steps and scenarios. |
| BPMN (`.bpmn`) | Executable process orchestration. |
| Gherkin (`.feature`) | Executable verification scenarios. |

The current Markdown front matter links `objects` to canonical entity paths (the primary object first), records `industries`, and identifies unresolved concepts using `objects-missing` where applicable.

The intended metamodel strengthens these links: a business process references its subject matter, primary target and participating entities, the capabilities and use cases it realizes, applicable business rules and roles, relevant operations and lifecycle transitions, and the scenarios that verify it. Explicit typed links and reverse discovery are the proposed direction, not a claim that all these relationships already exist.

Conceptual workflows remain subject-owned requirements; BPMN packages realize them. Multiple executable realizations may implement the same conceptual workflow, and one process may realize multiple requirements. The canonical model owns business meaning; the executable artifact owns orchestration. Industry folders are a current discovery layout, not the semantic ownership mechanism.

Missing concepts or requirements discovered during process design are feedback into the model. Only reusable business knowledge belongs in the canonical model; application-specific detail remains with the application.

## Connector knowledge

The [connector capability catalog](connectors/README.md) classifies the existing OWF connector profiles by business purpose and links candidate operations to canonical subjects, capabilities and concepts. The technical connector inventory stays in OWF; semantic mappings support both standalone workflow and integrated environment composition. Imported definitions are not proof of a tested integration.

## Repository areas

```text
VISION.md           strategic vision and future direction
catalog.md          discovery index of industry patterns (start here)
model/              canonical business definitions, requirements, and navigation
industry-patterns/  industry context, variants, selection guidance, and questions
modeling-patterns/  cross-industry requirements patterns bound to canonical concepts
processes/         business process descriptions, BPMN models and Gherkin tests
policies/          reusable executable policies and their tests
pattern-anatomy.md  target anatomy of an industry pattern and roadmap
tools/              reference-model import, analysis, and canonical-model validation
docs/               architecture and modeling guidance
references/         upstream source snapshots with license and provenance
workday/            independent Workday source model (not canonical model/)
```

Subjects live under `model/subjects/`; each concept has one canonical home. The [reference snapshots](references/README.md) are inputs for analysis, separate from the canonical model.

See [repository responsibilities and migration details](docs/repository-structure.md) for how definitions, industry guidance, and application decisions fit together.

## Validation

From the repository root, run:

```bash
node tools/coherent-model/validate.mjs
node --test tools/coherent-model/*.test.mjs
```

Validation checks canonical ownership, specialization, bindings, aliases, relationship navigation, and local Markdown links across the repository. Executable processes and policies also require OWF validation and tests. Additional checks of process-to-subject and requirement bindings are proposed; a passing execution test alone does not certify business correctness. Relationships marked `review` remain explicit semantic questions, not validation failures. See the [validator guide](tools/coherent-model/README.md) and [importer tests](tools/reference-model-analyzer/README.md#install).

## Industry patterns

Start with the [Catalog](catalog.md). Each pattern provides business context, complexity variants, canonical selections, modeling questions, guidance, and pitfalls. Definitions of entities, relationships, roles, lifecycles, events, and rules live in the linked model pages.

- [Cross-industry concepts](industry-patterns/cross-industry.md)
- [Manufacturing](industry-patterns/manufacturing.md)
- [Telecommunications](industry-patterns/telecommunications.md)
- [Professional Services](industry-patterns/professional-services.md)
- [E-Commerce](industry-patterns/e-commerce.md)
- [Health Care](industry-patterns/health-care.md)
- [Insurance](industry-patterns/insurance.md)
- [Financial Services](industry-patterns/financial-services.md)
- [Travel](industry-patterns/travel.md)

### Applied industry extensions

These patterns extend the catalog beyond the original book-derived industry subjects.

- [Physical Therapy Clinic](industry-patterns/physical-therapy-clinic.md)
- [Industrial & Commercial Crane Rental Orchestration](industry-patterns/crane-rental-orchestration.md)
- [Equipment Service and Field Service](industry-patterns/equipment-service.md)

### Complexity variants

- **Simple**: the minimum concepts a focused application or a prototype needs.
- **Standard**: normal operational coverage and controls.
- **Enterprise**: organizational, planning, integration, analytics, and governance extensions.

## Modeling patterns

[Modeling patterns](modeling-patterns/catalog.md) capture requirements structures that recur across industries: Case, Assignment, Approval, Decision, Document/Evidence, Lifecycle, SLA, Escalation, Work Queue, Party/Role, Audit/History, Workflow, Recurring Service, and Constraint-Based Scheduling. They are recognized by meaning, not keywords. A pattern's abstract roles are bound to existing domain concepts rather than copied into the model.

- [Modeling pattern catalog](modeling-patterns/catalog.md)
- [Modeling pattern anatomy](modeling-patterns/pattern-anatomy.md)
- [Requirements modeling overview](modeling-patterns/requirements-modeling-overview.md)
- [Recurring Service and Constraint-Based Scheduling](modeling-patterns/service-scheduling.md)
- [Case management reference architecture](modeling-patterns/case-management-architecture.md)
- [Data Migration](modeling-patterns/data-migration.md): converting and migrating legacy data (formerly the Legacy Conversion domain)

## Canonical business behavior

Reusable requirements live in their owning subject. Use cases and workflows reference the same canonical entities as industry selections. Application-specific choices and architecture belong to the actual application.

- [Health Care use cases](model/subjects/care/use-cases/README.md)
- [Health Care workflows](model/subjects/care/workflows/README.md)
- [Requirements registry](model/requirements.json)

## Standalone source models

[Workday source model](workday/README.md) retains Workday's published WWS service inventory and provides an extractor for authorized XLSX and WSDL/XSD source files. It is intentionally separate from the unified MDE model and must not be mistaken for the complete proprietary Workday internals.

## Reference model importer

The [importer and analyzer](tools/reference-model-analyzer/README.md) imports authorized local JSON/CSV, SID-style UML/XMI, and BIAN JSON/CSV/OpenAPI exports. It compares them with the coherent model and produces normalized JSON plus JSON/Markdown reports. Original source concepts, including unmapped types, are preserved; proposed mappings require review.

## MDE use

An MDE agent eliciting requirements:

1. Reads the [Catalog](catalog.md), then the pattern or patterns closest to the business, and any modeling patterns the requirements signal.
2. Chooses the variant the goal needs.
3. Follows canonical bindings, reuses shared concepts, and resolves overlaps and specialization before choosing the application vocabulary. Takes only what the business confirms (concepts, relationships, lifecycles, baseline rules, roles), named in the business's own words. A pattern informs the meaning, never the vocabulary.
4. Turns unanswered modeling questions into open Questions with the pattern's suggested defaults, and checks the model against the anti-patterns.
5. Records in the Domain's `## Industry patterns` section which patterns and variants were used, what was taken, and what was left out.

6. Discovers relevant process packages through their canonical business objects and subject matter. Compares their declared scope, rules and scenarios against selected requirements before reusing or adapting the executable realization.

The resulting specifications remain application-specific and traceable. Reusable business knowledge is distinct from the organization's architecture, deployment and runtime data.
