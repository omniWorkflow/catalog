Feature: Deliverable Acceptance
  A project deliverable is validated, reviewed by the client, and closed when accepted; failed validation or client rejection routes it for correction.

  Scenario: Validated and accepted
    Given @stub service:project.validateDeliverable with
      """javascript
      return {"quality":true};
      """
    Given @stub service:project.closeDeliverable with
      """javascript
      return {};
      """
    When @start process:"Deliverable Acceptance" as :c
    And @invoke element:Review in :c
      | accepted | true |
    Then @check :c passed element:AcceptedEnd
      And @check :c status is "end"

  Scenario: Validation failed
    Given @stub service:project.validateDeliverable with
      """javascript
      return {"quality":false};
      """
    Given @stub service:project.closeDeliverable with
      """javascript
      return {};
      """
    When @start process:"Deliverable Acceptance" as :c
    And @invoke element:Correct in :c
    Then @check :c passed element:Correction
      And @check :c status is "end"

  Scenario: Client requests rework
    Given @stub service:project.validateDeliverable with
      """javascript
      return {"quality":true};
      """
    Given @stub service:project.closeDeliverable with
      """javascript
      return {};
      """
    When @start process:"Deliverable Acceptance" as :c
    And @invoke element:Review in :c
      | accepted | false |
    And @invoke element:Rework in :c
    Then @check :c passed element:ReworkEnd
      And @check :c status is "end"
