# Connector catalog: business capability modeling

**Status:** Initial classification for review; not a runtime connector registry.
**Source:** [OWF connector profiles](https://github.com/omniWorkflow/owf/tree/7dd8176f2dd335cdbffc7aa13d351d7d21dd509a/catalog/connectors), snapshot `7dd8176`, derived from BPMN Kit. Counts are taken from the checked-in aggregate profile inventory, not live API testing.

## Purpose

Connectors allow the architect to reuse functionality that an organization already has. The catalog must explain what business capability an external system can satisfy, not merely list API endpoints. In the unified Capability Explorer, existing systems, new business capabilities and common reusable capabilities can be selected together. Horizontal/vertical classifications remain internal metadata. Workspace construction follows selection.

**Subject → Capability → Canonical concepts and business operations → Contract → Provider binding → Connector operation.**

A connector is a technical adapter, not a business capability or the owner of a canonical concept. A provider may satisfy several capabilities across multiple subjects; one capability may have several alternative providers or a generated implementation. Store a connector profile reference once; discover it through many semantic mappings. Do not copy vendor schemas into the canonical model or equate a vendor object name with a canonical entity without checking meaning.

The business catalog owns semantic mappings and contract requirements. OWF currently owns the imported technical definitions. Both OWF and an application integrator should reuse the same definitions/executor where applicable. A particular installation owns its provider bindings, credentials, permissions and authority over business data.

## Inventory and readiness

100 profiles, 76 with operations and 24 with none; 15,626 imported operation definitions in total. Populated does not mean supported end-to-end or tested. A known product can have a narrow or failed import. In particular, HubSpot's six imported operations concern CRM extension cards, not customer/contact CRUD; ClickUp's two concern questions; Shopify and Okta are empty. Do not advertise those capabilities as currently bindable from these profiles.

The following classification is a **candidate business-purpose model** for all 100 connector IDs. It is based on provider purpose and the available imported metadata, not a complete operation-by-operation semantic validation. Subject names are canonical where possible; horizontal mechanisms and gaps are explicitly marked.

| Capability family | Subject or horizontal area | Candidate business purpose | Connector profiles | With operations |
|---|---|---|---:|---:|
| Workforce and payroll | Workforce; Billing and Payments; Accounting (payroll coverage to review) | Employee administration, attendance, leave, payroll | 3 | 3 |
| Clients, sales and customer support | Parties and Roles; Cases and Decisions; Requests, Quotes and Orders | Customer/contact management, sales pipeline, service cases | 7 | 6 |
| Marketing and outreach | Parties and Roles; Documents and Evidence; potential marketing capability gap | Campaigns, audiences, outreach | 3 | 2 |
| Projects and work | Work and Projects; Cases and Decisions | Project/task management and issue tracking | 4 | 4 |
| Accounting, billing and payments | Accounting; Billing and Payments; Agreements and Entitlements; Financial Accounts where appropriate | Accounting, invoices, collections, subscriptions, payment processing | 14 | 11 |
| Commerce | Products, Offerings, and Prices; Requests, Quotes, and Orders; Fulfillment and Logistics | Product catalog, sales orders, fulfillment | 3 | 2 |
| Documents, content and design | Documents and Evidence; Information Governance; Agreements and Entitlements for signatures | Document/content management, design, e-signature, file access | 12 | 8 |
| Communication and collaboration | Horizontal: communication, notification and collaboration; Documents and Evidence when business communications are recorded | Messaging, meetings, email, notification delivery | 15 | 13 |
| Software engineering and operations | Horizontal or specialized IT/engineering capability; Work and Projects and Cases and Decisions when managing work/incidents; Service Provisioning and Networks only where semantics fit | Source control, deployment, infrastructure, monitoring, incident management | 18 | 13 |
| Identity and integration infrastructure | Horizontal: security, integration and data management; Information Governance where applicable | Identity, access, webhooks, data integration, backend services | 7 | 4 |
| AI, translation, search and analytics | Horizontal: AI, search and analytics; Measurement and Usage when business metrics are modeled | AI inference, translation, search, event analytics, metrics | 10 | 7 |
| External specialist data and media | Context-dependent; Locations and Sites or Measurement and Usage for weather/observations if needed; media domain gap | Weather, imagery, media and streaming | 4 | 3 |

## Connector inventory by capability family

| Family | Connector ID | Imported operations | Status |
|---|---|---:|---|
| Workforce and payroll | bamboohr | 164 | Imported; not live-verified |
| Workforce and payroll | personio | 13 | Imported; not live-verified |
| Workforce and payroll | gusto | 213 | Imported; not live-verified |
| Clients, sales and customer support | hubspot | 6 | Imported; not live-verified |
| Clients, sales and customer support | pipedrive | 213 | Imported; not live-verified |
| Clients, sales and customer support | copper-crm | 75 | Imported; not live-verified |
| Clients, sales and customer support | zoho-crm | 7 | Imported; not live-verified |
| Clients, sales and customer support | zendesk | 676 | Imported; not live-verified |
| Clients, sales and customer support | freshdesk | 62 | Imported; not live-verified |
| Clients, sales and customer support | intercom | 0 | Empty; import or coverage gap |
| Marketing and outreach | activecampaign | 31 | Imported; not live-verified |
| Marketing and outreach | mailchimp | 272 | Imported; not live-verified |
| Marketing and outreach | klaviyo | 0 | Empty; import or coverage gap |
| Projects and work | asana | 271 | Imported; not live-verified |
| Projects and work | jira | 499 | Imported; not live-verified |
| Projects and work | trello | 324 | Imported; not live-verified |
| Projects and work | clickup | 2 | Imported; not live-verified |
| Accounting, billing and payments | quickbooks-online | 15 | Imported; not live-verified |
| Accounting, billing and payments | xero | 235 | Imported; not live-verified |
| Accounting, billing and payments | zoho-books | 10 | Imported; not live-verified |
| Accounting, billing and payments | stripe | 612 | Imported; not live-verified |
| Accounting, billing and payments | paypal | 8 | Imported; not live-verified |
| Accounting, billing and payments | adyen | 28 | Imported; not live-verified |
| Accounting, billing and payments | square | 200 | Imported; not live-verified |
| Accounting, billing and payments | mollie | 128 | Imported; not live-verified |
| Accounting, billing and payments | plaid | 351 | Imported; not live-verified |
| Accounting, billing and payments | brex | 0 | Empty; import or coverage gap |
| Accounting, billing and payments | chargebee | 0 | Empty; import or coverage gap |
| Accounting, billing and payments | recurly | 201 | Imported; not live-verified |
| Accounting, billing and payments | paddle | 0 | Empty; import or coverage gap |
| Accounting, billing and payments | lago | 217 | Imported; not live-verified |
| Commerce | shopify | 0 | Empty; import or coverage gap |
| Commerce | bigcommerce | 49 | Imported; not live-verified |
| Commerce | magento | 455 | Imported; not live-verified |
| Documents, content and design | notion | 65 | Imported; not live-verified |
| Documents, content and design | coda | 125 | Imported; not live-verified |
| Documents, content and design | confluence | 130 | Imported; not live-verified |
| Documents, content and design | figma | 59 | Imported; not live-verified |
| Documents, content and design | miro | 197 | Imported; not live-verified |
| Documents, content and design | docusign | 414 | Imported; not live-verified |
| Documents, content and design | dropbox | 0 | Empty; import or coverage gap |
| Documents, content and design | box | 0 | Empty; import or coverage gap |
| Documents, content and design | contentful | 0 | Empty; import or coverage gap |
| Documents, content and design | cloudinary | 0 | Empty; import or coverage gap |
| Documents, content and design | webflow | 126 | Imported; not live-verified |
| Documents, content and design | supabase-storage | 108 | Imported; not live-verified |
| Communication and collaboration | slack | 174 | Imported; not live-verified |
| Communication and collaboration | discord | 250 | Imported; not live-verified |
| Communication and collaboration | zoom | 373 | Imported; not live-verified |
| Communication and collaboration | twilio | 58 | Imported; not live-verified |
| Communication and collaboration | twilio-voice | 32 | Imported; not live-verified |
| Communication and collaboration | twilio-video | 39 | Imported; not live-verified |
| Communication and collaboration | telnyx | 361 | Imported; not live-verified |
| Communication and collaboration | vonage-sms | 1 | Imported; not live-verified |
| Communication and collaboration | telegram-bot | 74 | Imported; not live-verified |
| Communication and collaboration | resend | 142 | Imported; not live-verified |
| Communication and collaboration | sendgrid | 3 | Imported; not live-verified |
| Communication and collaboration | postmark | 43 | Imported; not live-verified |
| Communication and collaboration | novu | 149 | Imported; not live-verified |
| Communication and collaboration | lob | 0 | Empty; import or coverage gap |
| Communication and collaboration | ably | 0 | Empty; import or coverage gap |
| Software engineering and operations | github | 1254 | Imported; not live-verified |
| Software engineering and operations | gitlab | 0 | Empty; import or coverage gap |
| Software engineering and operations | bitbucket | 303 | Imported; not live-verified |
| Software engineering and operations | circleci | 22 | Imported; not live-verified |
| Software engineering and operations | docker | 28 | Imported; not live-verified |
| Software engineering and operations | kubernetes | 0 | Empty; import or coverage gap |
| Software engineering and operations | vercel | 113 | Imported; not live-verified |
| Software engineering and operations | netlify | 120 | Imported; not live-verified |
| Software engineering and operations | digitalocean | 290 | Imported; not live-verified |
| Software engineering and operations | linode | 350 | Imported; not live-verified |
| Software engineering and operations | cloudflare | 0 | Empty; import or coverage gap |
| Software engineering and operations | launchdarkly | 105 | Imported; not live-verified |
| Software engineering and operations | datadog | 0 | Empty; import or coverage gap |
| Software engineering and operations | sentry | 0 | Empty; import or coverage gap |
| Software engineering and operations | pagerduty | 473 | Imported; not live-verified |
| Software engineering and operations | grafana | 314 | Imported; not live-verified |
| Software engineering and operations | meraki | 263 | Imported; not live-verified |
| Software engineering and operations | servicenow | 20 | Imported; not live-verified |
| Identity and integration infrastructure | okta | 0 | Empty; import or coverage gap |
| Identity and integration infrastructure | openfga | 24 | Imported; not live-verified |
| Identity and integration infrastructure | svix | 44 | Imported; not live-verified |
| Identity and integration infrastructure | hookdeck | 101 | Imported; not live-verified |
| Identity and integration infrastructure | airbyte | 0 | Empty; import or coverage gap |
| Identity and integration infrastructure | appwrite | 95 | Imported; not live-verified |
| Identity and integration infrastructure | airtable | 0 | Empty; import or coverage gap |
| AI, translation, search and analytics | openai | 376 | Imported; not live-verified |
| AI, translation, search and analytics | anthropic | 0 | Empty; import or coverage gap |
| AI, translation, search and analytics | cohere | 42 | Imported; not live-verified |
| AI, translation, search and analytics | replicate | 36 | Imported; not live-verified |
| AI, translation, search and analytics | deepl | 66 | Imported; not live-verified |
| AI, translation, search and analytics | algolia | 62 | Imported; not live-verified |
| AI, translation, search and analytics | amplitude | 0 | Empty; import or coverage gap |
| AI, translation, search and analytics | mixpanel | 0 | Empty; import or coverage gap |
| AI, translation, search and analytics | posthog | 2531 | Imported; not live-verified |
| AI, translation, search and analytics | influxdb | 197 | Imported; not live-verified |
| External specialist data and media | weatherbit | 47 | Imported; not live-verified |
| External specialist data and media | nasa | 1 | Imported; not live-verified |
| External specialist data and media | spotify | 89 | Imported; not live-verified |
| External specialist data and media | twitch | 0 | Empty; import or coverage gap |

## Concrete modeling examples

The following operation identifiers are present in the source profiles. Proposed business contracts are not existing standardized APIs, and mappings require field, identity, lifecycle, authorization and failure-semantics verification before execution.

| Subject | Capability | Canonical concepts | Candidate logical operation | Actual OWF profile operation |
|---|---|---|---|---|
| Workforce | Employee management | [Worker](../model/subjects/workforce/worker/worker.md), [Employment](../model/subjects/workforce/worker/employment.md) | listEmployees | `bamboohr.Employees_getDirectory`, `personio.get_company_employees` |
| Workforce | Employee management | Worker, Employment | getEmployee | `personio.get_company_employees_employee_id`, `gusto.Employees_getEmployeeById` |
| Workforce | Leave management | Worker, leave request (specialization/gap to review) | requestLeave / recordDecision | `bamboohr.TimeOff_requestCreation` / `bamboohr.TimeOff_changeRequestStatus` |
| Workforce | Time recording | [Time Entry](../model/subjects/workforce/time-entry/time-entry.md) | listAttendance | `personio.get_company_attendances` (attendance/time-entry meaning to reconcile) |
| Work and Projects | Project and task management | [Project](../model/subjects/work/project/project.md), [Work Effort](../model/subjects/work/work-effort/work-effort.md), [Assignment](../model/subjects/work/work-effort/assignment.md) | listProjects / createTask | `asana.getProjects` / `asana.createTask` |
| Billing and Payments | Invoicing | [Invoice](../model/subjects/finance/invoice/invoice.md) | listInvoices / createInvoice | `xero.getInvoices` / `xero.createInvoices`; `stripe.GetInvoices` / `stripe.PostInvoices` |
| Accounting | Ledger account management | [Ledger Account](../model/subjects/accounting/ledger-account/ledger-account.md) | listLedgerAccounts | `xero.getAccounts` |
| Cases and Decisions | Customer support cases | [Case](../model/subjects/case/case/case.md) | listCases / createCase | `zendesk.ListTickets` / `zendesk.CreateTicket` |
| Horizontal communication | Notifications | [Communication](../model/subjects/document/evidence/communication.md) if retained as business record | sendMessage | `slack.chat_postMessage` |

## Proposed mapping anatomy

```yaml
subject: workforce
capability: employee-management
concepts: [worker, employment, position]
contract:
  operation: listEmployees
  returns: employee references and authorized summary attributes
providers:
  - connector: bamboohr
    operation: Employees_getDirectory
    mappingStatus: candidate
  - connector: personio
    operation: get_company_employees
    mappingStatus: candidate
  - generated: workforce-service
```

This is illustrative syntax, not an OWF format change. A real mapping identifies the versioned operation, input/output transformation, identity mapping and authority, required access, side effects, error semantics and verification. For example, a request to create an employee must not accidentally create a duplicate employment, and creating a payment intent does not establish that payment has settled.

## HR / Engineering composition

Suppose the architect already has BambooHR and Asana, and selects Workforce, Skills Management, Project Management, OWF and OWM. The integrator proposes using BambooHR for authoritative employee information, Asana for the selected project/task functionality, and generated or reused skills/responsibility management where the selected providers do not satisfy requirements. Existing IDs are mapped through stable references. An OWF onboarding process consumes the same employee contract as the workspace UI. The architect chooses the authoritative provider per capability/operation, resolves overlap in task ownership between Asana and OWF/OWM, and verifies the composed workspaces before deployment.

A selected product is not proof that its entire API or feature set is available. An existing connector profile is not proof of account authorization. Capability discovery must distinguish candidate mapping, validated mapping, configured provider and tested integration.

## Next step

Model a small number of high-value subject capabilities (Workforce, Work and Projects, Parties and Roles, Accounting and Billing/Payments) and their logical operations. Bind verified connector operations to those contracts; mark gaps explicitly rather than creating canonical entities from API names. Then extend the classification with reviewed, many-to-many semantic mappings. No runtime changes or live calls are part of this exercise.
