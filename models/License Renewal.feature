Feature: License Renewal
  A license renewal checks eligibility, routes eligible renewals for review, and issues an approved renewal; ineligible or rejected renewals are closed.

  Scenario: Eligible renewal approved
    Given @stub service:government.validateRenewal with
      """javascript
      return {"eligible":true};
      """
    And @stub service:government.issueRenewal with
      """javascript
      return {};
      """
    When @start process:"License Renewal" as :c
    And @invoke element:Review in :c
      | approved | true |
    Then @check :c passed element:Renewed
      And @check :c status is "end"

  Scenario: Eligible renewal rejected
    And @stub service:government.validateRenewal with
      """javascript
      return {"eligible":true};
      """
    And @stub service:government.issueRenewal with
      """javascript
      return {};
      """
    When @start process:"License Renewal" as :c
    And @invoke element:Review in :c
      | approved | false |
    Then @check :c passed element:Rejected
      And @check :c status is "end"

  Scenario: Holder ineligible
    And @stub service:government.validateRenewal with
      """javascript
      return {"eligible":false};
      """
    And @stub service:government.issueRenewal with
      """javascript
      return {};
      """
    When @start process:"License Renewal" as :c
    Then @check :c passed element:Ineligible
      And @check :c status is "end"
