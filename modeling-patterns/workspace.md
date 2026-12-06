# Workspace

**ID:** workspace  
**Version:** 0.1  
**Status:** Proposed cross-industry modeling pattern

## Intent

A Workspace is a first-class definition of the contextual working environment available to a participant or role for a business purpose. It composes business information, work, resources, UI elements, actions and capability contracts. It is not a new domain data owner, application silo, or fourth operational tower.

Workspace management is a horizontal capability. Specific workspace definitions are constructed on demand for the required business purpose; the catalog retains reusable templates as starting points, not an inventory of every possible workspace. The operational business model remains Target, Work and Resource; Workspace defines how a participant interacts with them.

## Workspace as the composition entry point

A workspace is the starting point for composing a business environment. Begin with the business objective and intended participants, optionally select a workspace template, and determine the business objects, relationships, work, resources, capabilities, UI views, policies, contracts and connectors needed to support that context.

A template is an illustrative, reusable composition of existing catalog knowledge. It is not a prebuilt application or a mandatory model. AI and MDE specialize the template, reuse appropriate existing capabilities and providers, and generate only missing components. The resulting workspace definition and concrete bindings belong to the consuming environment. "On demand" refers to construction and adaptation when needed, not mandatory regeneration on every user visit.

At this stage, the first reference template is the **Engineering / HR business environment**, illustrated in the [vision](../VISION.md#4-illustrative-composition-the-hr-demo). It brings together employees, skills, projects, clients, contacts, responsibilities, work and workflows. The role-specific views below are parts of this one illustrative composition, not separate published templates. The proposed second logical tree organizes workspace templates and consuming-environment compositions. The architect selects these alongside subject matters by drag and drop. A subject may reference a default workspace template; a workspace can span several subjects. See [Architect-led composition](../docs/architect-composition.md). No physical template migration or schema is required at this stage.

## Recognition

Apply when a participant needs a coherent view of business objects, work and actions within an authorized business context, especially when multiple roles, processes or providers share information. A single report or isolated form does not necessarily require its own workspace.

## Roles and relationships

| Concept | Responsibility |
|---|---|
| Workspace definition | Identity, purpose, intended audience, scope, navigation, views, actions, capabilities, required contracts and governing policies. |
| Participant / role | Internal or external person, team or authorized actor for whom a workspace is intended. |
| Scope | Selects the relevant Targets, Work and Resources by business context, relationships, responsibilities and policies. |
| View / UI component | Presents business information or work, including lists, details, forms, dashboards and task/case views. |
| Action | Invokes an authorized entity operation, business capability or workflow through a declared contract. |
| Workspace contract | A required or provided business-facing interface for entities, operations, events or services; shared with other workspaces and workflow consumers. |
| Binding | Selects a compatible provider for a contract. |
| Connector | Adapts communication with an existing application or tool when necessary. |
| Workspace context | Runtime selection of the participant, target, filters and current work; not a duplicate of the business objects. |

A workspace can include multiple views and actions, refer to multiple business subjects, and require multiple contracts. Contracts may be shared across many workspaces and processes. Providers can be horizontal services, generated components or existing applications accessed through connectors. A participant can use multiple workspaces; multiple participants can use the same workspace definition with different authorized context.

```mermaid
flowchart TD
    P[Participant / Role] --> W[Workspace definition]
    W --> S[Scope]
    S --> T[Target]
    S --> K[Work]
    S --> R[Resource]
    W --> V[Views and UI components]
    W --> A[Actions]
    V --> C[Shared contracts]
    A --> C
    C --> B[Provider bindings]
    B --> H[Horizontal services]
    B --> G[Generated components]
    B --> X[Connectors to existing applications]
    Q[Policies] --> S
    Q --> A
```

## Invariants

- One authoritative identity for each business object; workspace views reference it rather than copy it into independent business records.
- Workspace scope and UI visibility do not replace backend authorization. Responsibility informs scope and routing but does not automatically grant permission.
- Actions have defined semantics and contracts; switching a provider must preserve required behavior, authorization and error semantics.
- Workspace definitions do not prescribe a UI framework, data store, workflow engine or integration implementation.
- External participants may hold target responsibilities or receive work assignments, with explicit policy restrictions.

## Composition and specialization

Workspace commonly composes the Party / Role, Assignment, Work Queue, Case, Workflow, Approval and scheduling patterns. The same participant may appear as Target, Resource or external contact in different contexts. A target responsibility is separate from assignment to a particular work item.

A workspace definition can be specialized by business purpose or participant role, and optionally nested or linked for navigation. A concrete environment selects standard UI components, generates specialized views where necessary, and binds contracts to providers. OWF is selected for orchestration when needed; OWM supplies work, target and resource abstractions. Neither is mandated by this abstract pattern.

## First reference template: Engineering / HR environment

| Workspace | Context / scope | Views and actions | Required contracts |
|---|---|---|---|
| HR | Workforce, employment and skills | Employee list, onboarding, qualifications | Workforce, Work, Workflow |
| Project Manager | Projects for which the participant is responsible | Client and contacts, deliverables, tasks, responsibilities | Projects, Clients, Work, Workflow |
| Resource Manager | Employees, skills, availability and assigned project work | Resource views, matching, allocation | Workforce, Work, Scheduling |
| Client | Projects for which the contact has an authorized responsibility | Project progress, deliverable review and approval | Projects, Work, Workflow |

The client workspace does not grant access to internal HR information. The same Client Contact identity is referenced in client relationships, project responsibilities and assigned review work. See the [HR demonstration in the vision](../VISION.md#4-illustrative-composition-the-hr-demo).

## Validation

- Can the same project and its work be viewed by authorized internal and external participants without duplicated business data?
- Can a client contact perform an assigned review but not access unrelated projects or workforce records?
- Can a workspace initiate a workflow and show its case and task status through shared contracts?
- Can a provider be replaced with a compatible implementation without redefining the workspace?
- Can the business environment run without the design-time generator?

## Anti-patterns

Creating independent business entities for each workspace; equating workspace with a screen, database or role; building separate connectors per consumer; treating a UI filter as security; forcing every action through a workflow engine.

## Requirements dimensions

What: business information and views. Who: participants, roles and responsibilities. How: actions and capability contracts. Where: contextual interaction scope. Why: business purpose and policies. When: work lifecycle and context-dependent actions.

This pattern describes requirements-level knowledge and the proposed composition metamodel. It does not register Workspace as a canonical domain entity or implement a runtime schema.
