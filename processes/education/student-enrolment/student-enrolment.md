---
type: workflow
title: "Student Enrolment"
description: "An applicant's grades are checked against the course entry requirement"
tags: ["education", "admissions", "enrolment", "university", "scholarship", "offer"]
category: "Industry"
objects: [model/subjects/request/request/application.md, model/subjects/party/party/person.md, model/subjects/agreement/agreement/engagement.md, model/subjects/finance/payment/payment.md]
objects-missing: ["course"]
industries: [education]
model: student-enrolment.bpmn
tests: student-enrolment.feature
---

# Student Enrolment

## Purpose

An applicant's grades are checked against the course entry requirement; a near miss goes to the admissions tutor; an offer is accepted within 21 days (or withdrawn, and the applicant told), the fee is paid or a scholarship applied, and the student is enrolled and given an ID.

## Business objects

What it acts on (the first, the one it is about):

- [Application](../../../model/subjects/request/request/application.md)
- [Person](../../../model/subjects/party/party/person.md)
- [Engagement](../../../model/subjects/agreement/agreement/engagement.md)
- [Payment](../../../model/subjects/finance/payment/payment.md)

Not in the canonical model yet: course.

## Industry

Education: no industry pattern yet (`industry-patterns/education.md`).

## Performers

- System
- Admissions Tutor
- Applicant

## Steps

In the model ([student-enrolment.bpmn](student-enrolment.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Course requirement | `Requirement` |
| Admissions tutor decides | `Tutor` |
| Send the rejection | `Reject` |
| Applicant accepts the offer | `Accept` |
| Tell the applicant the offer is withdrawn | `TellWithdrawn` |
| Pay the fee | `Fee` |
| Apply the scholarship | `Scholar` |
| Enrol and issue an ID | `Enrol` |

## Scenarios

[student-enrolment.feature](student-enrolment.feature):

- Meets the requirement, pays the fee
- A near miss, offered by the tutor, on a scholarship
- A near miss the tutor rejects
- Far below: rejected
- Never accepts: the offer is withdrawn and the applicant told
- Exactly at the requirement: an offer, not the tutor
