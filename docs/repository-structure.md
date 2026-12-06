# Repository structure and ownership

> **Since the subject reclassification,** the canonical model is organized by subject (`model/subjects/`), not by domain: industries are patterns, and an industry's behavior overview lives in `industry-patterns/behavior/`. The history below describes the earlier domain layout; see the [subject reclassification](subject-reclassification.md).

## Responsibilities in the unified catalog

| Area | Responsibility |
|---|---|
| [Canonical model](../model/README.md) | Define reusable business concepts and behavior once. |
| [Industry guides](../catalog.md) | Explain industry context, variants, selection, questions, and pitfalls. |
| [Modeling patterns](../modeling-patterns/catalog.md) | Reusable requirements structures linked to canonical concepts. |
| [Process packages](../processes/) | Business description, executable BPMN and verification scenarios linked to canonical objects. |
| [Policies](../policies/) | Reusable executable policy artifacts and tests. |
| Actual application | Record selected and specialized requirements and define architecture, UI, integration, deployment, and tests. |

Industry guides live in `industry-patterns/`. A concept keeps its canonical Subject → ABE → Entity identity. Subject-owned capabilities, roles, rules, use cases and conceptual workflows reference those entities. A workflow spanning several subjects has one semantic owner and explicit cross-subject references. Executable process packages live separately and reference canonical objects in their Markdown metadata. Industry classification supports discovery; it does not duplicate canonical subject ownership.

The [Workspace pattern](../modeling-patterns/workspace.md) is the first-class reusable interaction definition; concrete workspaces are constructed on demand in the consuming environment, not canonical business entities. The catalog retains illustrative workspace templates, beginning with the Engineering / HR composition in the vision. Workspace is the entry point for selecting and composing the relevant knowledge, capabilities, UIs and integrations. The [vision](../VISION.md) defines the proposed composition layer: Target, Work, Resource, Workspace, Responsibility, contracts, connectors and bindings. These concepts describe how reusable knowledge becomes a running environment; concrete UI choices, credentials, deployment and provider bindings remain with the consuming environment. Standalone OWF and AI-integrated environments use the same knowledge and integration foundation.

## Proposed architect-facing structures

The [architect-led composition model](architect-composition.md) distinguishes the subject catalog tree (Subject → Capability → Concept; industries collect subjects) from the workspace template and composition tree. Capability-to-concept links are selections of canonical knowledge, not duplicate definitions. This is the proposed navigation and composition structure; the existing physical Subject → ABE → Entity layout remains in place pending a separate migration decision.

## Health Care consolidation

The former separate requirements collection has been removed. Its 15 use cases, four workflows, six capabilities, eight roles, and 22 rules now live directly under [Health Care](../industry-patterns/health-care.md). Eighteen entity specifications were merged into existing canonical entities; no new entity identities were created. Canonical attributes already covered the selected vocabulary except Service Delivery's Service Code, which was retained in its canonical attribute list. Operations invoked by use cases, including search and authorized audit query, now appear on their target entity pages.

Business constraints and diagrams were retained in the domain. Architecture placeholders, configuration for the separate collection, and suggested UI page names were removed; the actual app makes those decisions. Cross-domain relationships and the 104 unresolved semantic expressions remain unchanged apart from renamed source paths.

## Industry definition overviews

Industry relationship, role, lifecycle, event, and rule sections moved to domain `behavior.md` pages. Guides retain section anchors linking to the model. Shared integrity rules live on their governing canonical entities, and the [cross-domain relationship view](../model/relationships.md) connects shared concepts. These overviews preserve existing detail and uncertainty; they do not claim all industries have complete standalone use-case specifications.

## Navigation

[model.json](../model/model.json) retains the structural registry and points to [requirements.json](../model/requirements.json) for the behavioral inventory. Both index one model. Validation checks ownership, links, requirement registration, and use-case operation references. Applications should not treat these navigation files as a runtime schema.
