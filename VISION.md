# From Applications to an AI-Extensible Business Operating Environment

**Date:** December 6, 2026  
**Status:** Strategic vision — proposed direction

## 1. The shift

The future of business software may be less about developing separate applications and more about AI composing an integrated business environment from reusable capability patterns.

Rather than purchasing or generating a separate application for every function, an organization could maintain a shared business model and selectively introduce capabilities such as scheduling, estimating and financial analysis. AI discovers, generates, adapts, integrates and tests these capabilities.

The unit of development becomes the **capability**; the unit of user interaction becomes the **business context**.

The practical value of the catalog is to support five operations: discover relevant knowledge, assess gaps in an existing environment, compose compatible capabilities, realize them through reuse/generation/integration, and verify the resulting behavior. Its success is measured by reliable running functionality, not the number of catalog entries.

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

A user selects a project, customer, contract or asset and gains access to the capabilities applicable to that object, subject to context, role and policy. A workspace is a contextual view of the environment rather than a separate application with its own isolated data. It is also the entry point for composition: define the business purpose, then assemble the required business objects, work, resources, UIs, capabilities, policies and contracts.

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

### Primary architect workflow

The architect composes an application by dragging and dropping subject matters and workspace templates. The [architect-led composition model](docs/architect-composition.md) defines two logical structures: a subject-based knowledge catalog (Subject → Capability → Concept, with industries as collections of subjects) and a workspace template/composition tree. Subject workspaces are useful defaults, not mandatory one-to-one mappings. AI resolves dependencies, selects OWF when required, and integrates or generates the missing functionality.

The architect can also start from a unified Capability Explorer: declare existing systems and select new business or common capabilities in one tree. The horizontal/vertical distinction remains internal. The [connector capability catalog](connectors/README.md) provides the semantic bridge from selected capabilities to existing providers. Workspace construction follows the selection.

## 4. Illustrative composition: the HR demo

The existing [OmniWorkflow HR demo](https://demo.omniworkflow.com/) is a useful reference for the intended experience: a running business environment in which people interact with HR business objects, perform work and initiate processes.

This Engineering / HR environment is our first workspace template: an illustrative composition spanning workforce, skills, projects, clients, contacts and responsibilities, with HR and project perspectives. The catalog need not contain fixed definitions of all possible workspaces. Each required workspace is constructed on demand from business intent, optionally starting from this template, with AI and MDE selecting and composing reusable knowledge and implementations.

This section illustrates how such an environment **could be composed** from the metamodel, reusable horizontal services, and bound backend contracts. It is not an implementation plan, a description of every feature currently deployed, or a request to rebuild the demo.

### 4.1 Business model: define only the business-specific concepts

The catalog supplies reusable semantics, principally from the [Workforce subject](model/subjects/workforce/README.md). The HR environment selects and specializes them rather than importing the entire canonical model.

| HR business object | Meaning and relationships |
|---|---|
| Employee | A specialization or business-facing name for [Worker](model/subjects/workforce/worker/worker.md); a person participating in employment and work. |
| Employment | An [Employment](model/subjects/workforce/worker/employment.md) relationship identifying the employee's organizational context and applicable terms. |
| Department | An organizational unit that groups employees and establishes management context. |
| Position | A [Position](model/subjects/workforce/position/position.md) describing an organizational role. |
| Leave Request | An HR-specific request referencing an employee, dates, leave type and decision status; specialize reusable request semantics as appropriate. |

Illustrative relationships: an employee belongs to a department and holds a position through the relevant employment context; a manager has responsibility for employees; a leave request concerns an employee. Business rules define eligibility, leave entitlement, approval authority and permitted state changes.

### 4.2 Operational model: the three towers

| Tower | HR illustration |
|---|---|
| Target | Employee, Department, Position, Leave Request — the business objects on which work is performed. |
| Work | Onboarding case, leave approval process, performance review, employee exit, and their tasks. |
| Resource | Employee, Manager, HR Specialist, HR Team — the people or groups available to perform work, with roles, responsibilities and qualifications. |

Work references its target and the resource responsible for performing it. A target may belong to a hierarchy; a work item may belong to a case or process; resources may belong to teams or groups. These are independent structures, linked as needed. An employee can be both the subject of HR work and the resource performing work, without duplicating the underlying business identity.

OWM supplies the generic work-management concepts; OWF orchestrates the executable processes. The catalog already contains examples of [New Starter Onboarding](processes/cross-industry/new-starter-onboarding/new-starter-onboarding.md), [Annual Performance Review](processes/cross-industry/annual-performance-review/annual-performance-review.md) and [Employee Exit](processes/cross-industry/employee-exit/employee-exit.md). Leave approval is used below as an illustrative HR process, not a claim that a corresponding package already exists in this catalog.

### 4.3 Workspace: a first-class interaction model

The [Workspace modeling pattern](modeling-patterns/workspace.md) defines the reusable concept for this interaction and composition layer. The following role-specific workspaces are illustrative parts of the first template, not an inventory of separately published templates.

A workspace defines a participant's business context and the UIs, views, actions, capabilities and contracts available within that context. It is not a new data silo, nor a fourth operational tower. Multiple workspaces may operate on the same Targets, Work and Resources.

| Workspace | Scope | UI components and actions |
|---|---|---|
| Employee self-service | My profile, requests and tasks | Profile view; leave balance; request form; my requests; task list. |
| Manager | Employees for whom I am responsible | Team view; employee details; approval inbox; workload and absence views. |
| HR administration | Workforce and authorized HR cases | Employee list and detail; onboarding/exit actions; case and work views; HR-specific forms. |

Standard UI components are supplied by the horizontal environment where available; specialized views, forms or functional components may be generated by AI. Workspace scope limits the visible context, while backend policy enforcement remains authoritative.

### 4.4 Workspace contracts, connectors and generated components

A workspace is composed from UIs and contracts, not from a mandatory custom backend. A **contract** declares a business-facing interface; a **binding** selects the implementation that satisfies it; a **connector** adapts communication with a provider when needed. Contracts are plural and reusable across workspaces, workflows and other consumers. They are not necessarily implemented by the workspace itself.

| Illustrative contract | Operations or events | Possible binding |
|---|---|---|
| Workforce | listEmployees, getEmployee | Connector to an existing HR application or demo data service. |
| Leave Management | getLeaveBalance, validateLeaveRequest, recordLeaveDecision | AI-generated HR-specific logic, or connector to a compatible existing leave-management system. |
| Workflow | startLeaveApproval, listCases, completeTask | OWF adapter/API. |
| Work and Responsibility | listMyWork, resolveManager, listAssignedEmployees | OWM work/resource services and the workforce provider. |
| Notification | sendNotification | Reusable communication service or connector to an existing email tool. |
| Policy and Identity | currentUser, authorizeAction, evaluateApprovalAuthority | Shared identity and policy services. |
| Business Events | LeaveRequested, LeaveApproved, LeaveRejected | Event contracts and configured message or webhook bindings. |

Operation names are illustrative logical contracts, not claims about existing endpoint names. Contracts declare input/output schemas, business identity references, authorization, errors and side-effect expectations. Connectors translate these to concrete APIs and credentials; they do not become a second owner of the business model. A provider can be replaced without changing the workspace if the contract and semantics remain compatible.

### 4.5 Composition diagram

```mermaid
flowchart TD
    K[Business Knowledge Catalog] --> A[AI and MDE: select, specialize, compose]
    A --> T[Target: Employee, Department, Leave Request]
    A --> W[Work: onboarding, leave approval, review]
    A --> R[Resource: Employee, Manager, HR Team]
    A --> U[Workspaces: Employee, Manager, HR]
    T --- W
    W --- R
    U --> C[Workspace contracts]
    W --> C
    C --> H[Horizontal services: OWF, OWM, policy, notifications]
    C --> G[AI-generated HR components: leave rules, specialized UI and services]
    C --> X[Connectors to existing HR and other systems]
    H --> P[Authorized providers and business data]
    G --> P
    X --> P
```

### 4.6 One end-to-end business scenario: leave approval

1. An employee opens the Employee workspace. The Workforce and Leave Management contracts retrieve the employee context and applicable leave balance.
2. The employee submits a leave request through a form. The Leave Management provider validates the dates, entitlement and eligibility; the request is persisted by its designated owner.
3. The Workflow contract starts the leave approval process in OWF, linking the case to the Leave Request and retaining Employee context.
4. The approval task is assigned to the responsible manager, resolved through the workforce/responsibility contract and governed by approval policies. The Manager workspace exposes the task and relevant employee/request data.
5. The manager approves or rejects. Backend authorization prohibits unauthorized decisions, including self-approval where the policy disallows it. An approval rechecks any required entitlement or concurrency constraints before committing the business change.
6. OWF orchestrates recording the decision through the Leave Management contract. The provider updates the request and any balance/reservation consistently and idempotently. Notification is sent after the relevant business outcome is durable.
7. The Employee and HR workspaces show the same authoritative request status and associated work history. If a provider fails or an outcome is uncertain, the workflow follows a defined recovery policy instead of reporting a successful approval prematurely.

The corresponding business scenarios test eligible approval, rejection, insufficient entitlement, unauthorized approval, and provider failure or duplicate submission. These are proposed illustrative scenarios, not executed tests.

### 4.7 What is reused, generated or integrated?

| Source | Contribution |
|---|---|
| Business Knowledge Catalog | Canonical HR concepts, relationships, reusable process patterns, business rules and scenarios. |
| MDE and AI | Select concepts, specialize HR requirements, compose workspace definitions and contracts, generate missing components and integration bindings, and derive tests. |
| OWF and OWM | Generic process execution, work, target context, responsibilities and resource assignments. |
| Horizontal environment | Workspace rendering, task/case views, policy enforcement, identity, collaboration, notification and integration facilities where implemented. |
| AI-generated custom components | Missing HR-specific business logic, forms, UI and services; subject to review and testing. |
| Existing applications and tools | Business data and functions accessed through compatible contracts and connectors; their data ownership remains intact. |

The point of the example is that defining a handful of HR objects, their relationships, the work, roles, workspaces and contracts should be sufficient to describe the running environment. Implementation follows by reuse, generation and integration rather than writing a complete standalone HR application. The actual amount of generation and reuse must be measured in a later implementation exercise.

### 4.8 Concrete catalog integration: Employee Onboarding

This illustration uses existing catalog artifacts rather than inventing an HR model. The selected business area is Workforce / Employee Onboarding. The following composition is proposed; the existing entity definitions, BPMN, tests and live demo remain unchanged.

#### Select the subject matter and business objects

| HR concept | Existing canonical definition | Role in the composition |
|---|---|---|
| Employee | [Worker](model/subjects/workforce/worker/worker.md) | Business context; may also perform work as a Resource. |
| Employment | [Employment](model/subjects/workforce/worker/employment.md) | Primary onboarding Target; a particular employment relationship. |
| Position | [Position](model/subjects/workforce/position/position.md) | Organizational role and placement context. |
| Department | [Organization Unit](model/subjects/party/party/organization-unit.md) | Organizational scope. |
| Manager relationship | [Reporting Relationship](model/subjects/party/party/reporting-relationship.md) | Basis for resolving the responsible manager for the relevant position/unit. |
| Person | [Person](model/subjects/party/party/person.md) | Personal identity associated with the employment context. |
| Laptop | [Equipment](model/subjects/resource/equipment-model/equipment.md) | Equipment to allocate or deliver. |
| Access restrictions | [Access Restriction](model/subjects/information/consent/access-restriction.md) | Relevant access governance. |

The business capability is Employee Onboarding, scoped to the Workforce subject and using Parties and Roles, Resources, and Information. It selects these existing definitions and specializes them to the HR environment; it does not define duplicate Employee, Manager or Department models. Employee Onboarding is an illustrative capability designation, not a claim of an existing registered capability.

#### Reuse the existing workflow

[New Starter Onboarding](processes/cross-industry/new-starter-onboarding/new-starter-onboarding.md) already references Employment (primary), Person, Equipment and Access Restriction. Its [BPMN](processes/cross-industry/new-starter-onboarding/new-starter-onboarding.bpmn) and [Gherkin tests](processes/cross-industry/new-starter-onboarding/new-starter-onboarding.feature) are executable artifacts. The current flow runs account creation, payroll setup and equipment preparation in parallel; the equipment branch differs for remote and office workers. Induction follows the join; a check-in routes to HR follow-up if required.

```mermaid
flowchart LR
    S[Workforce subject] --> E[Employment: primary target]
    E --> P[New Starter Onboarding]
    E --- W[Worker / Person]
    E --- O[Position / Organization Unit]
    P --> A[Accounts]
    P --> B[Payroll]
    P --> C[Equipment preparation]
    A --> J[Join]
    B --> J
    C --> J
    J --> I[Manager induction]
    I --> F[Check-in and HR follow-up]
```

#### Bind work, resources and contracts

| Existing BPMN element | Work or operation | Illustrative contract and provider |
|---|---|---|
| Accounts | Create accounts | Identity contract; connector binding to existing `iam.createUser` service. |
| Payroll | Register in payroll | Payroll contract; connector binding to existing `payroll.addEmployee` service. |
| Post / Desk | Prepare remote or office equipment | Equipment contract; IT Support or Facilities work, with asset system integration if required. |
| Induction | Manager induction and buddy selection | Workforce responsibility contract; resolve the actual manager from reporting relationships. |
| CheckIn | Manager check-in | Work contract, scheduled according to onboarding policy. |
| HrFollowUp | Resolve outstanding concerns | HR work and case management. |

The two service names are present in the BPMN; other contract operations and bindings are illustrative proposals. OWF provides orchestration, and OWM provides the target/work/resource perspective. The same reusable connectors and contracts can be used by an independently installed OWF or an AI-composed environment. The integrator selects OWF when it recognizes the requirement for coordinated, long-running business work.

#### Compose contextual workspaces

| Workspace | UI / actions | Shared contracts |
|---|---|---|
| HR | Employment details; start onboarding; case progress and exceptions | Workforce, Workflow, Work |
| Manager | Team members; induction/check-in tasks; case context | Workforce, Work, Workflow |
| IT / Facilities | Assigned provisioning tasks and equipment details | Work, Equipment, Identity |

The UI is a projection of the same business objects and work; it is not a new HR database. Workspace actions invoke contracts that bind to horizontal services, existing applications through connectors, or AI-generated components for gaps.

#### Minimal composition specification (illustrative, not an implemented schema)

```yaml
subject: workforce
capability: employee-onboarding
target: employment
context: [worker, person, position, organization-unit]
workflow: new-starter-onboarding
resources: [manager, HR, ITSupport, facilities]
workspaces: [HR, manager, IT-facilities]
contracts: [workforce, workflow, work, identity, payroll, equipment]
policies:
  - resolve-manager-from-reporting-relationship
  - restrict-access-to-authorized-participants
  - verify-provisioning-before-completion
```

This is a composition model, not runtime data. Names resolve to canonical knowledge and selected implementation bindings; the syntax is only an illustration of the metamodel.

#### What this exercise reveals

The existing BPMN accepts a starter name, start date and remote flag, rather than a stable Employment identifier. It uses generic candidate groups, and its day-one induction and 30-day check-in are task labels, not enforced timer waits. The existing tests cover office/remote and HR follow-up paths with stubbed services, not identity resolution, access scope or provider failure. Integration would require explicit target binding, resource assignment, lifecycle and contract semantics. These are identified gaps, not changes made in this illustration.

The main result is the semantic bridge: a business capability selects entities and requirements from the subject, an existing executable process realizes its work, workspaces expose that work in context, and contracts connect it to business systems. AI integrates what is available and generates only the missing functionality.

### 4.9 Extended HR demo context: workforce, projects and clients

The current demo model, as described by the product owner, also includes Skills, Projects, Clients, Contacts and Responsibilities. The preceding onboarding and leave examples are therefore intentionally narrow slices of a broader operational environment, not its complete scope.

| Concept | Canonical knowledge to select | Operational role |
|---|---|---|
| Skill | [Skill](model/subjects/workforce/worker/skill.md), [Worker Skill](model/subjects/workforce/worker/worker-skill.md) | Resource capabilities and qualifications for work. |
| Project | [Project](model/subjects/work/project/project.md) | Target of project-related work; provides context for deliverables and assignments. |
| Client | [Customer](model/subjects/party/party/customer.md) where the client is a customer; otherwise the appropriate Party Role | Target or business context for projects and service work. |
| Contact | Person, Party Role, and [Party Contact](model/subjects/party/contact-mechanism/party-contact.md), according to the meaning of the contact record | Client relationship and communication context. |
| Responsibility | A relationship between a resource or role and the target for which it is accountable; [Assignment](model/subjects/work/work-effort/assignment.md) supplies related work-allocation semantics | Determines accountability and can inform task assignment and workspace scope. |

A responsibility for a Target is distinct from an assignment to perform a particular Work item. Neither requires duplicating the underlying Party identity. The exact responsibility mapping is a metamodel question, not a claim that Assignment is an equivalent canonical concept.

Responsibility is not restricted to employees or internal teams. An external Client Contact can also hold a responsibility for a Project in a defined capacity. For example, a project can have an internal project manager, a client project representative, a client technical reviewer, and a client deliverable approver. Several participants can hold different responsibilities for the same Target, and one participant can hold responsibilities for several Targets. Model responsibility as a relationship between a participant (Party/Role or a resource reference) and a Target, with a responsibility type and, where needed, scope and effective dates. Where a client contact must perform workflow work, the contact can also participate as an external Resource and receive an Assignment.

Responsibility can inform task routing and workspace scope, including a client-facing project workspace. It is not by itself a grant of authorization: explicit policies determine what the external participant can see, approve or change. The client contact remains the same business identity across client relationships, project responsibilities and work assignments.

For illustration, a client sponsors a project, a contact participates in the client relationship, employees possess skills, and employees, teams or external client contacts hold responsibilities for targets. Project work can require skills and be assigned to suitable resources. A manager's workspace can expose both the people and projects within their responsibility; a project workspace exposes the project's client, contacts, work and assigned people. All use shared contracts and authoritative providers. These are proposed composition relationships; the demo's precise implementation and cardinalities have not been inspected in this exercise.

This broader scope provides a useful illustration of horizontal reuse: the same Target, Work, Resource, Workspace, Contract and Connector concepts serve HR and project management together. No separate application boundary or duplicated workforce model is needed.

## 5. Example: Engineering management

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

## 6. The Business Knowledge Catalog

The unified [catalog](README.md) brings industry patterns, the canonical business model, modeling patterns, and executable process artifacts into one repository. Its central organizing principle is subject matter: each reusable business concept has one canonical definition, and industries select and specialize those definitions. Business processes are linked to the subjects, entities, and requirements whose behavior they realize; industry classification is a complementary discovery view, not a separate semantic model.

The catalog is a knowledge resource for AI and human designers, not a runtime database or a monolithic application. It captures what is reusable across implementations and leaves organization-specific architecture, integration, and policy choices to the consuming environment. Functional capability patterns are a proposed extension; their implementation is not implied by this vision.

## 7. The capability pattern catalog

The catalog should capture reusable software knowledge, not just source code. Each pattern should define:

- Purpose, terminology and conceptual model
- Entities, relationships and data ownership
- Operations, interfaces and integration contracts
- Business rules, invariants and execution behavior
- Workspace and user interaction patterns
- Test scenarios, failure modes and edge cases
- Optional reference implementation

The goal is to reuse the knowledge needed to generate and verify implementations. Stable, validated horizontal components should normally be reused rather than regenerated for every environment. AI can generate specialized vertical behavior and adapt integration contracts where necessary.

## 8. Strategic implications for OWF, OWM and MDE

| Initiative | Potential role |
|---|---|
| Omni Workflow (OWF) | Horizontal workflow and work orchestration foundation |
| OWM | Common abstractions for Target, Work and Resource |
| MDE Workbench | Definition, management and verification of models and capability patterns |
| AI | Generation, integration, customization and assistance |
| Capability catalog | Reusable business and architectural knowledge |

OWF should be positioned as an embeddable, domain-independent foundation for AI-generated business environments, not merely a standalone workflow application. OWM and MDE provide complementary semantic and model-driven foundations.

## 9. Adoption modes and shared integration foundation

The framework is composable, not an all-or-nothing platform. Organizations may adopt individual capabilities independently, embed them in existing applications, or compose a larger business environment.

| Adoption mode | Offering |
|---|---|
| Standalone | OWF runs independently for process design, execution and task/case interaction. MDE is not required. |
| Embedded | An existing application uses OWF or other capabilities through APIs, UI components, contracts and connectors. |
| Integrated environment | The AI application generator/integrator uses the catalog and MDE to compose business objects, capabilities, workspaces, policies and integrations, reusing OWF and OWM where applicable. |

MDE is an engineering mechanism, not a mandatory runtime dependency. A generated environment should run without MDE. Existing ERP, HR, project and financial systems can retain ownership of their data and operations. The integrator generates missing functionality rather than replacing working systems unnecessarily.

### One shared foundation

- **Repository / knowledge base:** OWF and the application integrator discover the same subject-based business knowledge, canonical entities, rules, patterns and process packages. An independently deployed OWF need not depend on live access to the catalog at runtime.
- **Contracts and connectors:** the same business-facing operation, entity, service and event contracts and reusable connector definitions serve OWF processes, generated components and workspace UIs. Bindings select concrete providers; credentials and authorization remain installation-specific. There should not be separate connector frameworks for OWF and the integrator.
- **Automatic capability selection:** when the application integrator identifies coordinated, long-running or approval-driven work, it selects OWF and incorporates the relevant workflow contract, process and bindings. It does not require the user to explicitly request OWF. Simple business operations need not become workflows.

| Requirement | Preferred realization |
|---|---|
| Multi-step business process | OWF |
| Work, target context, responsibilities and assignment | OWM |
| Existing business service | Connector to an existing provider |
| Missing specialized business behavior | AI-generated component |
| Contextual interaction | Workspace and UI components |
| Rules and constraints | Policy mechanism |
| Resource optimization | Scheduling capability |

The integrator should establish these selections at composition time, and generated applications invoke the selected providers at runtime through their contracts. Automatic selection and shared registries are architectural goals, not claims that every integration is already implemented.

**Use what you need. Integrate what you already have. Generate what is missing.**

## 10. Market positioning

**From AI-generated applications to AI-extensible business environments.**

The proposed Business Operating System is an integrated environment in which horizontal capabilities provide a stable foundation, vertical capabilities express specialized business knowledge, and AI assembles and extends the environment.

This is a strategic hypothesis, not a claim that the market has already abandoned applications or that all these capabilities are implemented today. It builds on established ideas in composable architecture, model-driven engineering and AI-assisted development while emphasizing entity-centric workspaces and verifiable capability patterns.

## 11. Proposed validation

Build a small capability catalog with workflow, work management, project management, resource management and scheduling. Use it to compose two different domain environments, reusing the horizontal foundation and specializing vertical behavior. Evaluate semantic consistency, integration effort, correctness, security and the ability to replace or extend individual capabilities.

The key question is whether the same reusable knowledge and horizontal mechanisms can support substantially different business contexts without regenerating the entire environment.
