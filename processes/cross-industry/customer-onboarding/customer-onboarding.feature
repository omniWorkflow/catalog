Feature: Customer Onboarding
  A signed customer gets an account, a welcome, and a kickoff call; an enterprise customer also gets single sign-on set up and a success manager, side by side, before training; onboarding closes when the customer confirms they are live, with a nudge after 14 days.

  Scenario: Enterprise: SSO, a success manager and training, nudged once
    Given @stub service:saas.createAccount with
      """javascript
      return {"accountId":"A-1"};
      """
      And @stub service:notify.welcome with
      """javascript
      return {};
      """
      And @stub service:crm.assignCsm with
      """javascript
      return {"csm":"kim"};
      """
      And @stub service:notify.nudge with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-onboarding as :c
      | customer | "Big" |
      | plan | "enterprise" |
      And user:tester @login with role of "Onboarding"
      And @invoke element:Kickoff in :c
        | goals | "Roll out to 500" |
      And user:tester @login with role of "SolutionsEngineer"
      And @invoke element:Sso in :c
      And user:tester @login with role of "Onboarding"
      And @invoke element:Training in :c
      And @invoke element:Nudge in :c
      And user:tester @login with role of "Customer"
      And @invoke element:Live in :c
    Then @check :c passed element:Sso
      And @check :c passed element:Csm
      And @check :c passed element:SendNudge
      And @check :c passed element:Nudged
      And @check :c passed element:Done
      And @check :c data.csm is "kim"
      And @check :c status is "end"

  Scenario: Team plan: straight to training
    Given @stub service:saas.createAccount with
      """javascript
      return {"accountId":"A-2"};
      """
      And @stub service:notify.welcome with
      """javascript
      return {};
      """
      And @stub service:crm.assignCsm with
      """javascript
      return {};
      """
      And @stub service:notify.nudge with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-onboarding as :c
      | customer | "Small" |
      | plan | "team" |
      And user:tester @login with role of "Onboarding"
      And @invoke element:Kickoff in :c
        | goals | "Ten users" |
      And @invoke element:Training in :c
      And user:tester @login with role of "Customer"
      And @invoke element:Live in :c
    Then @check :c passed element:Done
      And @check :c passed element:Sso 0 times
      And @check :c passed element:Csm 0 times
      And @check :c passed element:SendNudge 0 times
      And @check :c status is "end"
