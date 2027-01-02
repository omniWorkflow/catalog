Feature: Study
  An engineering study validates its plan before execution, then evaluates findings; an invalid plan is revised and
  validated again, or withdrawn.

  Scenario: Study plan valid
    Given @stub service:engineering.validateStudyPlan with
      """javascript
      return {"valid":true};
      """
    And user:tester @login with role of "Engineer"
    When @start process:study as :c
    And @invoke element:Plan in :c
    And @invoke element:Execute in :c
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Evaluate in :c
    Then @check :c passed element:Complete
      And @check :c passed element:Revise 0 times
      And @check :c status is "end"

  Scenario: Study plan revised, validated again and carried out
    Given @stub service:engineering.validateStudyPlan with
      """javascript
      return {"valid": data.revisionDecision === 'resubmit'};
      """
    And user:tester @login with role of "Engineer"
    When @start process:study as :c
    And @invoke element:Plan in :c
    And @invoke element:Revise in :c
      | revisionDecision | "resubmit" |
    And @invoke element:Execute in :c
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Evaluate in :c
    Then @check :c passed element:Validate 2 times
      And @check :c passed element:Complete
      And @check :c status is "end"

  Scenario: Study plan needs revision and is withdrawn
    Given @stub service:engineering.validateStudyPlan with
      """javascript
      return {"valid":false};
      """
    And user:tester @login with role of "Engineer"
    When @start process:study as :c
    And @invoke element:Plan in :c
    And @invoke element:Revise in :c
      | revisionDecision | "withdraw" |
    Then @check :c passed element:Returned
      And @check :c passed element:Execute 0 times
      And @check :c status is "end"
