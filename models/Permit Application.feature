Feature: Permit Application
  A permit application is checked for completeness, reviewed for approval, and issued when approved; incomplete or denied applications are closed with the appropriate outcome.

  Scenario: Complete application approved
    Given @stub service:government.validatePermit with
      """javascript
      return {"complete":true};
      """
    Given @stub service:government.issuePermit with
      """javascript
      return {};
      """
    When @start process:"Permit Application" as :c
    And @invoke element:Review in :c
      | approved | true |
    Then @check :c passed element:Issued
      And @check :c status is "end"

  Scenario: Complete application denied
    Given @stub service:government.validatePermit with
      """javascript
      return {"complete":true};
      """
    Given @stub service:government.issuePermit with
      """javascript
      return {};
      """
    When @start process:"Permit Application" as :c
    And @invoke element:Review in :c
      | approved | false |
    Then @check :c passed element:Denied
      And @check :c status is "end"

  Scenario: Missing documents
    Given @stub service:government.validatePermit with
      """javascript
      return {"complete":false};
      """
    Given @stub service:government.issuePermit with
      """javascript
      return {};
      """
    When @start process:"Permit Application" as :c
    And @invoke element:Missing in :c
    Then @check :c passed element:Incomplete
      And @check :c status is "end"
