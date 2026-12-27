---
type: workflow
title: "Event Planning"
description: "An event is prepared: its venue, then its catering."
tags: ["event planning", "venue", "catering", "budget", "escalation", "sponsor"]
category: "Administration"
objects: [model/subjects/work/project/project.md, model/subjects/scheduling/reservation/reservation.md, model/subjects/request/order/order.md]
objects-missing: ["event"]
industries: [cross-industry]
model: event-planning.bpmn
tests: event-planning.feature
audit-accepted: ["M5 Replan: the organiser chooses each new date, and can cancel the event instead of planning it again"]
---

# Event Planning

## Purpose

An event is prepared: its venue, then its catering. Preparing it escalates what it cannot settle itself: a venue over budget goes to the sponsor while the work goes on (a non-interrupting escalation); no venue free stops the preparation and a new date is chosen (an interrupting one), for which the event is prepared again, unless the organiser cancels it. The sponsor's review is recorded; the preparation does not wait for it.

## Business objects

What it acts on (the first, the one it is about):

- [Project](../../../model/subjects/work/project/project.md)
- [Reservation](../../../model/subjects/scheduling/reservation/reservation.md)
- [Order](../../../model/subjects/request/order/order.md)

Not in the canonical model yet: event.

## Industry

[Cross Industry](../../../industry-patterns/cross-industry.md)

## Performers

- Organiser
- Sponsor

## Steps

In the model ([event-planning.bpmn](event-planning.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Prepare the event | `Prepare` |
| Book the venue | `Venue` |
| Order the catering | `Catering` |
| Sponsor reviews the budget | `Sponsor` |
| Choose another date | `NewDate` |
| Send the invitations | `Invite` |

## Scenarios

[event-planning.feature](event-planning.feature):

- Within budget: prepared and invited, no escalation
- Over budget: the sponsor reviews it while the catering is ordered
- No venue: the preparation stops, a new date is chosen and the event is planned again
- No venue on any date: the organiser cancels the event instead
