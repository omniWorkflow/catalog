# Customer Message Routing

An AI reads an incoming message and names its topic with a confidence; a confident billing, technical or sales message goes straight to that team's queue; an unsure one is routed by a person first; an urgent one is also flagged to the duty manager.

Area: AI. Written by OmniWorkflow for its model library: our own process, rules and scripts.

## Steps

| Step | Kind | What |
|---|---|---|
| Name the topic | Service `ai.classifyMessage` |  |
| Route it by hand | Person (Dispatcher) |  |
| Flag to the duty manager | Service `notify.dutyManager` |  |
| Billing team answers | Person (Billing) |  |
| Technical team answers | Person (TechSupport) |  |
| Sales team answers | Person (Sales) |  |
| Answered | End |  |

## Rules

- Sure → Urgent when `data.confidence >= 0.8`
- Urgent → Flag when `data.urgent == true`
- Topic → Billing when `data.topic == 'billing'`
- Topic → Technical when `data.topic == 'technical'`
- Sure → Triage otherwise
- Urgent → Topic otherwise
- Topic → Sales otherwise

## Tests

3 scenarios (`Customer Message Routing.feature`), every step and flow reached.
