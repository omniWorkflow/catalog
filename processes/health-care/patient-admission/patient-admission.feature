Feature: Patient Admission
  A patient referred for admission is triaged; an emergency is admitted straight to a free bed, others (and an emergency when no bed is free) are booked by the bed manager when one is free (after 48 hours waiting an escalation notice is sent and the booking goes on); no one is admitted without a bed; on arrival identity and consent are taken, a nurse assesses, and the care plan starts.

  Scenario: Emergency: straight to a bed
    Given @stub service:pas.findBed with
      """javascript
      return {"bed":"AMU-4"};
      """
      And @stub service:notify.bedEscalation with
      """javascript
      return {};
      """
      And @stub service:ehr.carePlan with
      """javascript
      return {};
      """
    When @start process:patient-admission as :c
      | patient | "MRN-1" |
      | ward | "AMU" |
      And @invoke element:Triage in :c
        | acuity | "emergency" |
      And @invoke element:Arrive in :c
        | consent | true |
      And @invoke element:Assess in :c
        | fallsRisk | true |
    Then @check :c passed element:Bed
      And @check :c passed element:Admitted
      And @check :c passed element:Wait 0 times
      And @check :c data.bed is "AMU-4"
      And @check :c status is "end"

  Scenario: Planned: a long wait, escalated, then admitted
    Given @stub service:pas.findBed with
      """javascript
      return {};
      """
      And @stub service:notify.bedEscalation with
      """javascript
      return {};
      """
      And @stub service:ehr.carePlan with
      """javascript
      return {};
      """
    When @start process:patient-admission as :c
      | patient | "MRN-2" |
      | ward | "Ortho" |
      And @invoke element:Triage in :c
        | acuity | "planned" |
      And @invoke element:Long in :c
      And @invoke element:Wait in :c
        | bed | "OR-2" |
      And @invoke element:Arrive in :c
        | consent | true |
      And @invoke element:Assess in :c
        | fallsRisk | false |
    Then @check :c passed element:Escalate
      And @check :c passed element:Escalated
      And @check :c passed element:Admitted
      And @check :c status is "end"

  Scenario: No consent
    Given @stub service:pas.findBed with
      """javascript
      return {};
      """
      And @stub service:notify.bedEscalation with
      """javascript
      return {};
      """
      And @stub service:ehr.carePlan with
      """javascript
      return {};
      """
    When @start process:patient-admission as :c
      | patient | "MRN-3" |
      | ward | "Surg" |
      And @invoke element:Triage in :c
        | acuity | "urgent" |
      And @invoke element:Wait in :c
        | bed | "S-1" |
      And @invoke element:Arrive in :c
        | consent | false |
    Then @check :c passed element:NoConsent
      And @check :c passed element:Assess 0 times
      And @check :c status is "end"

  Scenario: Emergency, but no bed free: the bed manager books one
    Given @stub service:pas.findBed with
      """javascript
      return {};
      """
      And @stub service:notify.bedEscalation with
      """javascript
      return {};
      """
      And @stub service:ehr.carePlan with
      """javascript
      return {};
      """
    When @start process:patient-admission as :c
      | patient | "MRN-4" |
      | ward | "AMU" |
      And @invoke element:Triage in :c
        | acuity | "emergency" |
    Then @check :c passed element:Bed
      And @check :c passed element:Arrive 0 times
    When @invoke element:Wait in :c
        | bed | "AMU-7" |
      And @invoke element:Arrive in :c
        | consent | true |
      And @invoke element:Assess in :c
        | fallsRisk | false |
    Then @check :c passed element:Admitted
      And @check :c data.bed is "AMU-7"
      And @check :c status is "end"
