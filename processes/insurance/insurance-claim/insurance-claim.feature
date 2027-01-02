Feature: Insurance Claim
  A claim is checked against the policy (cover and excess); a small clean claim is paid at once; a larger one is assessed by an adjuster, a fraud flag goes to investigation first; the payment is the loss less the excess, and the customer may appeal a refusal once.

  Scenario: Small and clean: paid at once
    Given @stub service:policy.cover with
      """javascript
      return {"covered":true,"excess":100,"fraudFlag":false};
      """
      And @stub service:notify.claimRefused with
      """javascript
      return {};
      """
      And @stub service:payments.payClaim with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:insurance-claim as :c
      | policy | "P-1" |
      | loss | 800 |
    Then @check :c passed element:Paid
      And @check :c passed element:Adjust 0 times
      And @check :c data.payment is 700
      And @check :c status is "end"

  Scenario: Large, flagged but genuine, adjusted down
    Given @stub service:policy.cover with
      """javascript
      return {"covered":true,"excess":250,"fraudFlag":true};
      """
      And @stub service:notify.claimRefused with
      """javascript
      return {};
      """
      And @stub service:payments.payClaim with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:insurance-claim as :c
      | policy | "P-2" |
      | loss | 9000 |
      And user:tester @login with role of "FraudInvestigator"
      And @invoke element:Investigate in :c
        | genuine | true |
      And user:tester @login with role of "Adjuster"
      And @invoke element:Adjust in :c
        | loss | 7000 |
    Then @check :c passed element:Investigate
      And @check :c passed element:Adjust
      And @check :c passed element:Paid
      And @check :c data.payment is 6750
      And @check :c status is "end"

  Scenario: Not covered; the appeal succeeds
    Given @stub service:policy.cover with
      """javascript
      return {"covered":false,"excess":50,"fraudFlag":false};
      """
      And @stub service:notify.claimRefused with
      """javascript
      return {};
      """
      And @stub service:payments.payClaim with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:insurance-claim as :c
      | policy | "P-3" |
      | loss | 500 |
      And user:tester @login with role of "Customer"
      And @invoke element:Appeal in :c
        | appeal | true |
      And user:tester @login with role of "ClaimsManager"
      And @invoke element:Review in :c
        | covered | true |
    Then @check :c passed element:Review
      And @check :c passed element:Paid
      And @check :c data.payment is 450
      And @check :c status is "end"

  Scenario: Fraud found; appeal refused; a second appeal is not heard
    Given @stub service:policy.cover with
      """javascript
      return {"covered":true,"excess":0,"fraudFlag":true};
      """
      And @stub service:notify.claimRefused with
      """javascript
      return {};
      """
      And @stub service:payments.payClaim with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:insurance-claim as :c
      | policy | "P-4" |
      | loss | 3000 |
      And user:tester @login with role of "FraudInvestigator"
      And @invoke element:Investigate in :c
        | genuine | false |
      And user:tester @login with role of "Customer"
      And @invoke element:Appeal in :c
        | appeal | true |
      And user:tester @login with role of "ClaimsManager"
      And @invoke element:Review in :c
        | covered | false |
      And user:tester @login with role of "Customer"
      And @invoke element:Appeal in :c
        | appeal | true |
    Then @check :c passed element:Closed
      And @check :c passed element:Pay 0 times
      And @check :c data.appeals is 1
      And @check :c status is "end"

  Scenario: Refused as fraud; the appeal is upheld and the claim is paid without a second investigation
    Given @stub service:policy.cover with
      """javascript
      return {"covered":true,"excess":100,"fraudFlag":true};
      """
      And @stub service:notify.claimRefused with
      """javascript
      return {};
      """
      And @stub service:payments.payClaim with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:insurance-claim as :c
      | policy | "P-5" |
      | loss | 1500 |
      And user:tester @login with role of "FraudInvestigator"
      And @invoke element:Investigate in :c
        | genuine | false |
      And user:tester @login with role of "Customer"
      And @invoke element:Appeal in :c
        | appeal | true |
      And user:tester @login with role of "ClaimsManager"
      And @invoke element:Review in :c
        | covered | true |
    Then @check :c passed element:Investigate 1 times
      And @check :c passed element:Paid
      And @check :c data.fraudFlag is false
      And @check :c data.payment is 1400
      And @check :c status is "end"

  Scenario: No appeal within the appeal window: closed unpaid
    Given @stub service:policy.cover with
      """javascript
      return {"covered":false,"excess":0,"fraudFlag":false};
      """
      And @stub service:notify.claimRefused with
      """javascript
      return {};
      """
      And @stub service:payments.payClaim with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:insurance-claim as :c
      | policy | "P-6" |
      | loss | 900 |
      And @invoke element:AppealWindow in :c
    Then @check :c passed element:Closed
      And @check :c passed element:Review 0 times
      And @check :c passed element:Pay 0 times
      And @check :c status is "end"
