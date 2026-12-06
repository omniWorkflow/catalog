Feature: Design
  An engineering design is checked for complete requirements, developed and reviewed, then published; incomplete requests are returned for clarification.

  Scenario: Requirements complete
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    Given @stub service:engineering.publishDesign with
      """javascript
      return {};
      """
    When @start process:"Design" as :c
    And @invoke element:Develop in :c
    And @invoke element:Review in :c
    Then @check :c passed element:Designed
      And @check :c status is "end"

  Scenario: Requirements incomplete
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":false};
      """
    Given @stub service:engineering.publishDesign with
      """javascript
      return {};
      """
    When @start process:"Design" as :c
    And @invoke element:Clarify in :c
    Then @check :c passed element:NeedsClarification
      And @check :c status is "end"
