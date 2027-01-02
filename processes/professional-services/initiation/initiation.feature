Feature: Initiation
  Project initiation validates a proposed charter before kickoff; an incomplete charter is revised and validated
  again, or withdrawn.

  Scenario: Charter accepted
    Given @stub service:project.validateCharter with
      """javascript
      return {"valid":true};
      """
    And user:tester @login with role of "ProjectManager"
    When @start process:initiation as :c
    And @invoke element:Charter in :c
    And @invoke element:Kickoff in :c
    Then @check :c passed element:Started
      And @check :c passed element:Revise 0 times
      And @check :c status is "end"

  Scenario: Charter revised, validated again and kicked off
    Given @stub service:project.validateCharter with
      """javascript
      return {"valid": data.revisionDecision === 'resubmit'};
      """
    And user:tester @login with role of "ProjectManager"
    When @start process:initiation as :c
    And @invoke element:Charter in :c
    And @invoke element:Revise in :c
      | revisionDecision | "resubmit" |
    And @invoke element:Kickoff in :c
    Then @check :c passed element:Validate 2 times
      And @check :c passed element:Started
      And @check :c status is "end"

  Scenario: Charter needs revision and is withdrawn
    Given @stub service:project.validateCharter with
      """javascript
      return {"valid":false};
      """
    And user:tester @login with role of "ProjectManager"
    When @start process:initiation as :c
    And @invoke element:Charter in :c
    And @invoke element:Revise in :c
      | revisionDecision | "withdraw" |
    Then @check :c passed element:Returned
      And @check :c passed element:Kickoff 0 times
      And @check :c status is "end"
