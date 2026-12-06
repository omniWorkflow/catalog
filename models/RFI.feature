Feature: RFI
  A construction request for information is checked for completeness, drafted and approved when complete, or returned to the requester for clarification.

  Scenario: Complete RFI answered
    Given @stub service:construction.checkRfi with
      """javascript
      return {"complete":true};
      """
    Given @stub service:construction.publishRfi with
      """javascript
      return {};
      """
    Given @stub service:construction.requestRfiClarification with
      """javascript
      return {};
      """
    When @start process:"RFI" as :c
    And @invoke element:Draft in :c
    And @invoke element:Approve in :c
    Then @check :c passed element:Answered
      And @check :c status is "end"

  Scenario: Incomplete RFI
    Given @stub service:construction.checkRfi with
      """javascript
      return {"complete":false};
      """
    Given @stub service:construction.publishRfi with
      """javascript
      return {};
      """
    Given @stub service:construction.requestRfiClarification with
      """javascript
      return {};
      """
    When @start process:"RFI" as :c
    Then @check :c passed element:Waiting
      And @check :c status is "end"
