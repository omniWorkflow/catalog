# From Applications to an AI-Extensible Business Operating Environment

**Date:** December 6, 2026  
**Status:** Strategic vision — proposed direction

## 1. The shift

The future of business software may be less about developing separate applications and more about AI composing an integrated business environment from reusable capability patterns.

Rather than purchasing or generating a separate application for every function, an organization could maintain a shared business model and selectively introduce capabilities such as scheduling, estimating and financial analysis. AI discovers, generates, adapts, integrates and tests these capabilities.

The unit of development becomes the **capability**; the unit of user interaction becomes the **business context**.

## 2. Horizontal versus vertical capabilities

Horizontal capabilities are domain-independent mechanisms that support many business functions. Vertical capabilities embody specialized business semantics, calculations and constraints. A third category consists of industry-specific configurations that combine both.

### Horizontal foundation

| Capability | Responsibility |
|---|---|
| Model management | Entities, relationships, metadata and metamodel |
| Workspace management | Context, views, navigation, dashboards and available actions |
| Policy management | Definition, evaluation and governance of rules and constraints |
| Work management | Tasks, cases, responsibilities, assignments and work views |
| Workflow management | Process definition, execution and orchestration |
| Collaboration | Annotations, discussions and sharing |
| Communication | Notifications, email and messaging |
| Content management | Documents, attachments and versions |
| Security management | Identity, authorization and audit |
| Integration management | APIs, connectors and events |
| AI management | Generation, reasoning, assistance and agents |
| Search and discovery | Cross-entity discovery and retrieval |

Workflow and work management belong in the horizontal foundation because they organize how work is performed, independent of what the business does. Workspace and policy management are similarly horizontal: the mechanisms are generic while individual workspace definitions and policies may encode vertical knowledge.

Horizontal capabilities should operate on generic entity references and declared contracts, rather than requiring business-specific implementations for every entity.

### Vertical business capabilities

Examples include financial analysis, business analysis, cost estimating, procurement, inventory, engineering design and resource planning.

Some capabilities are hybrid. Scheduling combines generic optimization machinery with domain-specific objectives and constraints. Project management combines generic work structure with specialized project controls. The reusable mechanisms can be separated from the domain-specific semantics.

### Industry patterns

Engineering, construction, healthcare, insurance and manufacturing provide industry-specific models, workflows, policies and configurations. They select and specialize both horizontal and vertical capabilities.

## 3. Integrated business environment

The proposed direction is business-centric, not application-centric.

A user selects a project, customer, contract or asset and gains access to the capabilities applicable to that object, subject to context, role and policy. A workspace is a contextual view of the environment rather than a separate application with its own isolated data.

```mermaid
flowchart TD
    U[Users and AI agents] --> W[Workspace management]
    W --> B[Business context: entities and relationships]
    B --> V[Vertical capabilities]
    B --> H[Horizontal capabilities]
    V --> H
    V --> M[Metamodel and integration contracts]
    H --> M
```

This does not require a single database, monolith or unrestricted access. Capabilities still need explicit contracts, ownership, authorization, transactional guarantees and independent verification. The integrated experience must not erase modular boundaries.

## 4. Example: Engineering management

An engineering company manages projects and deliverables using a common business model.

| Capability | Application in context |
|---|---|
| Project management | Project structure and WBS |
| Workflow | Studies, design work and change requests |
| Estimating | Effort per task and skill |
| Resource management | People, skills and availability |
| Scheduling | Allocation and optimization, potentially using OR-Tools |
| Financial analysis | Budgets, costs and forecasts |
| Work management | Tasks, cases, Kanban and assignments |
| Collaboration | Documents, annotations and discussions |
| Policy management | Qualifications, approvals, access and allocation constraints |
| Workspace management | Project, resource and management perspectives |

The user opens a project and sees its deliverables, tasks, schedule, financial information and discussions in context. A resource manager opens a person or team and sees qualifications, availability and workload. Both interact with the same environment through different workspaces.

## 5. The Business Knowledge Catalog

The unified [catalog](README.md) brings industry patterns, the canonical business model, modeling patterns, and executable process artifacts into one repository. Its central organizing principle is subject matter: each reusable business concept has one canonical definition, and industries select and specialize those definitions. Business processes are linked to the subjects, entities, and requirements whose behavior they realize; industry classification is a complementary discovery view, not a separate semantic model.

The catalog is a knowledge resource for AI and human designers, not a runtime database or a monolithic application. It captures what is reusable across implementations and leaves organization-specific architecture, integration, and policy choices to the consuming environment. Functional capability patterns are a proposed extension; their implementation is not implied by this vision.

## 6. The capability pattern catalog

The catalog should capture reusable software knowledge, not just source code. Each pattern should define:

- Purpose, terminology and conceptual model
- Entities, relationships and data ownership
- Operations, interfaces and integration contracts
- Business rules, invariants and execution behavior
- Workspace and user interaction patterns
- Test scenarios, failure modes and edge cases
- Optional reference implementation

The goal is to reuse the knowledge needed to generate and verify implementations. Stable, validated horizontal components should normally be reused rather than regenerated for every environment. AI can generate specialized vertical behavior and adapt integration contracts where necessary.

## 7. Strategic implications for OWF, OWM and MDE

| Initiative | Potential role |
|---|---|
| Omni Workflow (OWF) | Horizontal workflow and work orchestration foundation |
| OWM | Common abstractions for Target, Work and Resource |
| MDE Workbench | Definition, management and verification of models and capability patterns |
| AI | Generation, integration, customization and assistance |
| Capability catalog | Reusable business and architectural knowledge |

OWF should be positioned as an embeddable, domain-independent foundation for AI-generated business environments, not merely a standalone workflow application. OWM and MDE provide complementary semantic and model-driven foundations.

## 8. Market positioning

**From AI-generated applications to AI-extensible business environments.**

The proposed Business Operating System is an integrated environment in which horizontal capabilities provide a stable foundation, vertical capabilities express specialized business knowledge, and AI assembles and extends the environment.

This is a strategic hypothesis, not a claim that the market has already abandoned applications or that all these capabilities are implemented today. It builds on established ideas in composable architecture, model-driven engineering and AI-assisted development while emphasizing entity-centric workspaces and verifiable capability patterns.

## 9. Proposed validation

Build a small capability catalog with workflow, work management, project management, resource management and scheduling. Use it to compose two different domain environments, reusing the horizontal foundation and specializing vertical behavior. Evaluate semantic consistency, integration effort, correctness, security and the ability to replace or extend individual capabilities.

The key question is whether the same reusable knowledge and horizontal mechanisms can support substantially different business contexts without regenerating the entire environment.
