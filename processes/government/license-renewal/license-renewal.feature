Feature: License Renewal
  A license renewal checks eligibility, routes eligible renewals for review, and issues an approved renewal; an ineligible or rejected renewal is closed and the holder told.

  Scenario: Eligible renewal approved
    Given @stub service:government.validateRenewal with
      """javascript
      return {"eligible":true};
      """
    And @stub service:government.notifyHolder with
      """javascript
      return {};
      """
    And @stub service:government.issueRenewal with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:license-renewal as :c
    And user:tester @login with role of "LicensingOfficer"
    And @invoke element:Review in :c
      | approved | true |
    Then @check :c passed element:Renewed
      And @check :c status is "end"

  Scenario: Eligible renewal rejected
    Given @stub service:government.validateRenewal with
      """javascript
      return {"eligible":true};
      """
    And @stub service:government.notifyHolder with
      """javascript
      return {};
      """
    And @stub service:government.issueRenewal with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:license-renewal as :c
    And user:tester @login with role of "LicensingOfficer"
    And @invoke element:Review in :c
      | approved | false |
    Then @check :c passed element:TellRejected
      And @check :c passed element:Rejected
      And @check :c status is "end"

  Scenario: Holder ineligible
    Given @stub service:government.validateRenewal with
      """javascript
      return {"eligible":false};
      """
    And @stub service:government.notifyHolder with
      """javascript
      return {};
      """
    And @stub service:government.issueRenewal with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:license-renewal as :c
    Then @check :c passed element:TellIneligible
      And @check :c passed element:Review 0 times
      And @check :c passed element:Ineligible
      And @check :c status is "end"
