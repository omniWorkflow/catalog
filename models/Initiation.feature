Feature: Initiation
  Project initiation validates a proposed charter before kickoff; incomplete charters are returned for revision.

  Scenario: Charter accepted
    Given @stub service:project.validateCharter with
      """javascript
      return {"valid":true};
      """
    When @start process:"Initiation" as :c
    And @invoke element:Charter in :c
    And @invoke element:Kickoff in :c
    Then @check :c passed element:Started
      And @check :c status is "end"

  Scenario: Charter needs revision
    Given @stub service:project.validateCharter with
      """javascript
      return {"valid":false};
      """
    When @start process:"Initiation" as :c
    And @invoke element:Charter in :c
    And @invoke element:Revise in :c
    Then @check :c passed element:Returned
      And @check :c status is "end"
