Feature: Change Order
  A construction change order estimates impact, routes high-value changes for approval, and updates the project baseline when authorized.

  Scenario: High-value change approved
    Given @stub service:construction.estimateChange with
      """javascript
      return {"highValue":true};
      """
    And @stub service:construction.authorizeChange with
      """javascript
      return {};
      """
    And @stub service:construction.updateBaseline with
      """javascript
      return {};
      """
    When @start process:"Change Order" as :c
    And @invoke element:Approve in :c
      | approved | true |
    Then @check :c passed element:Applied
      And @check :c status is "end"

  Scenario: High-value change rejected
    And @stub service:construction.estimateChange with
      """javascript
      return {"highValue":true};
      """
    And @stub service:construction.authorizeChange with
      """javascript
      return {};
      """
    And @stub service:construction.updateBaseline with
      """javascript
      return {};
      """
    When @start process:"Change Order" as :c
    And @invoke element:Approve in :c
      | approved | false |
    Then @check :c passed element:Rejected
      And @check :c status is "end"

  Scenario: Low-value change
    And @stub service:construction.estimateChange with
      """javascript
      return {"highValue":false};
      """
    And @stub service:construction.authorizeChange with
      """javascript
      return {};
      """
    And @stub service:construction.updateBaseline with
      """javascript
      return {};
      """
    When @start process:"Change Order" as :c
    Then @check :c passed element:Applied
      And @check :c status is "end"
