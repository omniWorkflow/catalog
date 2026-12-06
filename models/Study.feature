Feature: Study
  An engineering study validates its plan before execution, then evaluates findings; an invalid plan is returned for revision.

  Scenario: Study plan valid
    Given @stub service:engineering.validateStudyPlan with
      """javascript
      return {"valid":true};
      """
    When @start process:"Study" as :c
    And @invoke element:Plan in :c
    And @invoke element:Execute in :c
    And @invoke element:Evaluate in :c
    Then @check :c passed element:Complete
      And @check :c status is "end"

  Scenario: Study plan needs revision
    Given @stub service:engineering.validateStudyPlan with
      """javascript
      return {"valid":false};
      """
    When @start process:"Study" as :c
    And @invoke element:Plan in :c
    And @invoke element:Revise in :c
    Then @check :c passed element:Returned
      And @check :c status is "end"
