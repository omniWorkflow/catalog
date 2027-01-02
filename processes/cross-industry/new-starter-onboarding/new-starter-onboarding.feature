Feature: New Starter Onboarding
  When an offer is accepted the starter's accounts, equipment and payroll record are set up side by side (an office starter also gets a desk and a pass, a remote one has the laptop posted); on day one the manager runs the induction and names a buddy; 30 days after the induction a check-in closes it.

  Scenario: Office starter, settles in
    Given @stub service:iam.createUser with
      """javascript
      return {"username":"ann"};
      """
      And @stub service:payroll.addEmployee with
      """javascript
      return {"employeeNumber":"E-1"};
      """
    And user:tester @login with role of "System"
    When @start process:new-starter-onboarding as :c
      | starter | "Ann" |
      | startDate | "2027-01-04" |
      | remote | false |
      And user:tester @login with role of "Facilities"
      And @invoke element:Desk in :c
      And user:tester @login with role of "Manager"
      And @invoke element:Induction in :c
        | buddy | "Bob" |
    Then @check :c passed element:CheckIn 0 times
    When @invoke element:ThirtyDays in :c
      And @invoke element:CheckIn in :c
        | settledIn | true |
    Then @check :c passed element:Desk
      And @check :c passed element:Onboarded
      And @check :c passed element:Post 0 times
      And @check :c passed element:HrFollowUp 0 times
      And @check :c data.username is "ann"
      And @check :c status is "end"

  Scenario: Remote starter, HR follows up
    Given @stub service:iam.createUser with
      """javascript
      return {"username":"cy"};
      """
      And @stub service:payroll.addEmployee with
      """javascript
      return {"employeeNumber":"E-2"};
      """
    And user:tester @login with role of "System"
    When @start process:new-starter-onboarding as :c
      | starter | "Cy" |
      | startDate | "2027-01-11" |
      | remote | true |
      And user:tester @login with role of "ITSupport"
      And @invoke element:Post in :c
        | tracking | "TRK9" |
      And user:tester @login with role of "Manager"
      And @invoke element:Induction in :c
        | buddy | "Di" |
    Then @check :c passed element:CheckIn 0 times
    When @invoke element:ThirtyDays in :c
      And @invoke element:CheckIn in :c
        | settledIn | false |
      And user:tester @login with role of "HR"
      And @invoke element:HrFollowUp in :c
    Then @check :c passed element:Post
      And @check :c passed element:HrFollowUp
      And @check :c passed element:Onboarded
      And @check :c passed element:Desk 0 times
      And @check :c status is "end"
