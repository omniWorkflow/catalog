Feature: Design Change
  An engineering design change is assessed for impact; high-impact changes require approval while low-impact changes are applied directly, and rejected changes are recorded.

  Scenario: High-impact change approved
    Given @stub service:engineering.assessChangeImpact with
      """javascript
      return {"highValue":true};
      """
    Given @stub service:engineering.updateDesign with
      """javascript
      return {};
      """
    When @start process:"Design Change" as :c
    And @invoke element:Approve in :c
      | approved | true |
    Then @check :c passed element:Applied
      And @check :c status is "end"

  Scenario: High-impact change rejected
    Given @stub service:engineering.assessChangeImpact with
      """javascript
      return {"highValue":true};
      """
    Given @stub service:engineering.updateDesign with
      """javascript
      return {};
      """
    When @start process:"Design Change" as :c
    And @invoke element:Approve in :c
      | approved | false |
    Then @check :c passed element:Rejected
      And @check :c status is "end"

  Scenario: Low-impact change
    Given @stub service:engineering.assessChangeImpact with
      """javascript
      return {"highValue":false};
      """
    Given @stub service:engineering.updateDesign with
      """javascript
      return {};
      """
    When @start process:"Design Change" as :c
    Then @check :c passed element:Applied
      And @check :c status is "end"
