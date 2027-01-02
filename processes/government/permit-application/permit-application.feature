Feature: Permit Application
  A permit application is checked for completeness, reviewed for approval, and issued when approved; missing documents are asked for and checked again when they come; a denied application, or one whose documents never come, is closed and the applicant told.

  Scenario: Complete application approved
    Given @stub service:government.validatePermit with
      """javascript
      return {"complete":true};
      """
    And @stub service:government.notifyApplicant with
      """javascript
      return {};
      """
    And @stub service:government.issuePermit with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:permit-application as :c
    And user:tester @login with role of "PermitOfficer"
    And @invoke element:Review in :c
      | approved | true |
    Then @check :c passed element:Issued
      And @check :c status is "end"

  Scenario: Complete application denied
    Given @stub service:government.validatePermit with
      """javascript
      return {"complete":true};
      """
    And @stub service:government.notifyApplicant with
      """javascript
      return {};
      """
    And @stub service:government.issuePermit with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:permit-application as :c
    And user:tester @login with role of "PermitOfficer"
    And @invoke element:Review in :c
      | approved | false |
    Then @check :c passed element:TellDenied
      And @check :c passed element:Denied
      And @check :c status is "end"

  Scenario: Missing documents not sent: closed as incomplete
    Given @stub service:government.validatePermit with
      """javascript
      return {"complete":false};
      """
    And @stub service:government.notifyApplicant with
      """javascript
      return {};
      """
    And @stub service:government.issuePermit with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:permit-application as :c
    And user:tester @login with role of "Applicant"
    And @invoke element:Missing in :c
      | documentsSent | false |
    Then @check :c passed element:TellIncomplete
      And @check :c passed element:Review 0 times
      And @check :c passed element:Incomplete
      And @check :c status is "end"

  Scenario: Missing documents sent: checked again, then reviewed and issued
    Given @stub service:government.validatePermit with
      """javascript
      return {"complete": data.documentsSent == true};
      """
    And @stub service:government.notifyApplicant with
      """javascript
      return {};
      """
    And @stub service:government.issuePermit with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:permit-application as :c
    And user:tester @login with role of "Applicant"
    And @invoke element:Missing in :c
      | documentsSent | true |
    Then @check :c passed element:Validate 2 times
    And user:tester @login with role of "PermitOfficer"
    When @invoke element:Review in :c
      | approved | true |
    Then @check :c passed element:Issued
      And @check :c passed element:Incomplete 0 times
      And @check :c status is "end"
