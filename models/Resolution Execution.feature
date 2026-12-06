Feature: Resolution Execution
  A governance resolution is checked for execution authority, implemented when authorized, and published in the official record.

  Scenario: Authorized resolution executed
    Given @stub service:governance.verifyAuthority with
      """javascript
      return {"authorized":true};
      """
    Given @stub service:governance.publishResolution with
      """javascript
      return {};
      """
    When @start process:"Resolution Execution" as :c
    And @invoke element:Execute in :c
    Then @check :c passed element:Executed
      And @check :c status is "end"

  Scenario: Unauthorized resolution blocked
    Given @stub service:governance.verifyAuthority with
      """javascript
      return {"authorized":false};
      """
    Given @stub service:governance.publishResolution with
      """javascript
      return {};
      """
    When @start process:"Resolution Execution" as :c
    Then @check :c passed element:Blocked
      And @check :c status is "end"
