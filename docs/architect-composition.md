# Architect-led business environment composition

**Status:** Proposed conceptual architecture. No repository migration, schema or workbench implementation is implied.

## Primary process

An architect composes an application by selecting and dragging subject matters and workspace templates into an application composition. AI assists with discovery, reconciliation, integration, generation and verification. The architect determines scope and approves the resulting design.

This is the primary engineering process of the integrated offering. An independently adopted OWF can still use the same catalog and connectors without MDE or this composition workbench.

## Two logical folder structures

### 1. Business knowledge catalog

```text
Catalog
├── Subjects
│   ├── Workforce
│   │   ├── Employee Management
│   │   │   └── Concepts: Worker, Employment, Position
│   │   └── Skills Management
│   │       └── Concepts: Skill, Worker Skill
│   ├── Project Management
│   │   └── Capabilities
│   │       └── Concepts: Project, Work Effort, Assignment
│   └── Clients and Contacts
│       └── Capabilities
│           └── Concepts: Customer, Person, Party Role
└── Industries
    └── Engineering Services
        └── References to Workforce, Work, Parties and Roles, ...
```

The intended architect-facing hierarchy is **Subject → Capability → Concept**. Industries are named collections of subject references, with relevant selection and specialization guidance. A subject may have a corresponding workspace template; this is a useful default, not a mandatory one-to-one mapping.

The example names above are business-facing groupings, not proposed canonical renames. The current catalog physically organizes canonical entities by Subject → ABE → Entity. Capabilities select concepts through references, potentially sharing them across capabilities and subjects. No concept definition is duplicated merely to place it under a capability. Rules, processes, operations, roles and scenarios are linked to the capabilities and concepts they realize. Whether to change the underlying storage hierarchy is a separate design decision.

### 2. Workspace composition

```text
Workspace templates
└── Engineering / HR environment (first reference template)
    ├── Workforce perspective
    ├── Project perspective
    ├── Resource perspective
    └── Client perspective

Application composition (architect's working model)
└── Engineering Services Environment
    ├── Selected subjects and capabilities (references)
    ├── Selected and specialized workspaces
    ├── Shared contracts and provider bindings
    └── Policies and verification scenarios
```

The second structure organizes the reusable workspace templates and, in the architect's consuming environment, the composed workspace definitions. The catalog retains templates; concrete compositions belong to the application. A workspace may span multiple subjects, and a subject may support multiple workspaces. The Engineering / HR composition in the [vision](../VISION.md#4-illustrative-composition-the-hr-demo) is the first illustrative template, not four separate published templates.

## Unified Capability Explorer (revised interaction)

Expose one selection tree to the architect rather than requiring separate horizontal and vertical selections. The tree includes existing systems the organization can integrate, new subject/business capabilities, and common reusable capabilities. The existing logical subject and workspace structures remain useful internally; a template can seed the resulting workspace. After selection, the integrator resolves dependencies and constructs the workspace on demand. See the [connector capability catalog](../connectors/README.md) for how existing providers map to subjects and contracts.

## Architect workbench

```mermaid
flowchart LR
    S[Subject and capability tree] -->|drag and drop references| A[Application composition]
    W[Workspace template tree] -->|drag and drop templates| A
    I[Industry selections] --> S
    A --> D[Resolve concepts, capabilities and dependencies]
    D --> C[Bind contracts, policies and connectors]
    C --> R[Reuse existing components or generate gaps]
    R --> V[Verify and review]
    V --> E[Running environment]
```

The primary interaction is drag and drop, not programming or writing an entire application specification from scratch.

1. The architect creates an application composition and optionally selects an industry to discover relevant subjects.
2. The architect drags required subjects (or individual capabilities) and workspace templates into the composition.
3. The integrator proposes the subject's associated workspace template where available and resolves the capabilities, concepts, rules, processes and dependencies required by the chosen workspaces. References are reconciled rather than copied; missing dependencies or unresolved choices are surfaced to the architect.
4. The architect refines scope, workspaces, participants, responsibilities and policies. The integrator selects existing components and connectors, chooses OWF automatically when orchestration is needed, and identifies missing custom logic and UIs for generation.
5. The integrator binds contracts to providers and derives verification scenarios. The architect reviews the resulting composition and authorizes realization and deployment.

Selecting a subject brings its knowledge into scope; it need not instantiate every capability, entity or process in that subject. Selecting a workspace brings its requirements into scope and may introduce additional subject/capability dependencies. Both directions should be supported.

## Engineering / HR illustration

| Architect selects | Composition contribution |
|---|---|
| Workforce | Employee, employment, position and skills |
| Work / project capabilities | Projects, work, assignments |
| Parties and Roles / client capabilities | Clients, contacts and participation |
| Engineering / HR workspace template | Contextual workforce, project, resource and client views |
| Process capabilities as required | Onboarding, project work and approvals using OWF |
| Responsibility and policy configuration | Internal and external accountability and authorized access |

The resulting environment retains the three operational towers — Target, Work, Resource — and constructs workspaces over them. Shared workspace contracts connect the UIs and processes to reusable horizontal capabilities, generated components and existing systems through connectors.

The distinction is deliberate: **subject matter defines what business knowledge is available; workspace defines how it is assembled and used; application composition records what the architect has selected.**
