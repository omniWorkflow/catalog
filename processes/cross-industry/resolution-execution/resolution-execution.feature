Feature: Resolution Execution
  A governance resolution is checked for execution authority, implemented when authorized, and published in the official record.

  Scenario: Authorized resolution executed
    Given @stub service:governance.verifyAuthority with
      """javascript
      return {"authorized":true};
      """
    And @stub service:governance.publishResolution with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:resolution-execution as :c
    And user:tester @login with role of "ResolutionOwner"
    And @invoke element:Execute in :c
    Then @check :c passed element:Publish
      And @check :c passed element:Executed
      And @check :c status is "end"

  Scenario: Unauthorized resolution blocked
    Given @stub service:governance.verifyAuthority with
      """javascript
      return {"authorized":false};
      """
    And @stub service:governance.publishResolution with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:resolution-execution as :c
    Then @check :c passed element:Blocked
      And @check :c passed element:Execute 0 times
      And @check :c passed element:Publish 0 times
      And @check :c status is "end"
