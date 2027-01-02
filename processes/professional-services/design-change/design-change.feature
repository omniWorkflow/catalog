Feature: Design Change
  An engineering design change is assessed for impact; high-impact changes require approval while low-impact changes are applied directly, and rejected changes are recorded and the requester told; a change whose impact is not known goes to approval.

  Scenario: High-impact change approved
    Given @stub service:engineering.assessChangeImpact with
      """javascript
      return {"highValue":true};
      """
    And @stub service:engineering.updateDesign with
      """javascript
      return {};
      """
    And @stub service:engineering.recordRejection with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design-change as :c
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Approve in :c
      | approved | true |
    Then @check :c passed element:Applied
      And @check :c status is "end"

  Scenario: High-impact change rejected
    Given @stub service:engineering.assessChangeImpact with
      """javascript
      return {"highValue":true};
      """
    And @stub service:engineering.updateDesign with
      """javascript
      return {};
      """
    And @stub service:engineering.recordRejection with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design-change as :c
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Approve in :c
      | approved | false |
    Then @check :c passed element:RecordRejection
      And @check :c passed element:Rejected
      And @check :c passed element:Update 0 times
      And @check :c status is "end"

  Scenario: Low-impact change
    Given @stub service:engineering.assessChangeImpact with
      """javascript
      return {"highValue":false};
      """
    And @stub service:engineering.updateDesign with
      """javascript
      return {};
      """
    And @stub service:engineering.recordRejection with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design-change as :c
    Then @check :c passed element:Approve 0 times
      And @check :c passed element:Applied
      And @check :c status is "end"

  Scenario: Impact not assessed: the change is not applied without approval
    Given @stub service:engineering.assessChangeImpact with
      """javascript
      return {};
      """
    And @stub service:engineering.updateDesign with
      """javascript
      return {};
      """
    And @stub service:engineering.recordRejection with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design-change as :c
    Then @check :c passed element:Update 0 times
    And user:tester @login with role of "EngineeringLead"
    When @invoke element:Approve in :c
      | approved | true |
    Then @check :c passed element:Applied
      And @check :c status is "end"
