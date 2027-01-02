Feature: RFI
  A construction request for information is checked for completeness, drafted and approved when complete, or returned to the requester for clarification.

  Scenario: Complete RFI answered
    Given @stub service:construction.checkRfi with
      """javascript
      return {"complete":true};
      """
    And @stub service:construction.publishRfi with
      """javascript
      return {};
      """
    And @stub service:construction.requestRfiClarification with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:rfi as :c
    And user:tester @login with role of "ProjectEngineer"
    And @invoke element:Draft in :c
    And user:tester @login with role of "ProjectManager"
    And @invoke element:Approve in :c
    Then @check :c passed element:Answered
      And @check :c status is "end"

  Scenario: Incomplete RFI
    Given @stub service:construction.checkRfi with
      """javascript
      return {"complete":false};
      """
    And @stub service:construction.publishRfi with
      """javascript
      return {};
      """
    And @stub service:construction.requestRfiClarification with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:rfi as :c
    Then @check :c passed element:Waiting
      And @check :c status is "end"
