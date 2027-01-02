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
    And @stub service:construction.notifyChangeRejected with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:change-order as :c
    And user:tester @login with role of "ProjectManager"
    And @invoke element:Approve in :c
      | approved | true |
    Then @check :c passed element:Applied
      And @check :c status is "end"

  Scenario: High-value change rejected, and the requester is told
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
    And @stub service:construction.notifyChangeRejected with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:change-order as :c
    And user:tester @login with role of "ProjectManager"
    And @invoke element:Approve in :c
      | approved | false |
    Then @check :c passed element:NotifyRejected
      And @check :c passed element:Rejected
      And @check :c status is "end"

  Scenario: Low-value change
    Given @stub service:construction.estimateChange with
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
    And @stub service:construction.notifyChangeRejected with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:change-order as :c
    Then @check :c passed element:Applied
      And @check :c status is "end"

  Scenario: A change the estimate does not mark as low-value still needs the project manager's approval
    Given @stub service:construction.estimateChange with
      """javascript
      return {};
      """
    And @stub service:construction.authorizeChange with
      """javascript
      return {};
      """
    And @stub service:construction.updateBaseline with
      """javascript
      return {};
      """
    And @stub service:construction.notifyChangeRejected with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:change-order as :c
    Then @check :c element:Approve status is "wait"
