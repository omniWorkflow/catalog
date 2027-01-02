Feature: Weekly Timesheet Approval
  A weekly timesheet: hours that do not add up go back to be corrected, up to 40 hours is approved automatically, overtime needs the manager (a deputy after two days), and approved hours are posted to payroll.

  Scenario: A normal week: posted
    Given @stub service:timesheets.post with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:weekly-timesheet-approval as :c
      | employee | "david.kim" |
      | hours | 38 |
    Then @check :c passed element:Posted
      And @check :c passed element:ManagerApproves 0 times
      And @check :c status is "end"

  Scenario: Impossible hours corrected; overtime rejected, cut back, posted
    Given @stub service:timesheets.post with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:weekly-timesheet-approval as :c
      | employee | "david.kim" |
      | hours | 90 |
      And user:tester @login with role of "Employee"
      And @invoke element:Correct in :c
        | hours | 46 |
      And user:tester @login with role of "Manager"
      And @invoke element:ManagerApproves in :c
        | decision | "reject" |
      And user:tester @login with role of "Employee"
      And @invoke element:Correct in :c
        | hours | 40 |
    Then @check :c passed element:Correct
      And @check :c passed element:ManagerApproves
      And @check :c passed element:Posted
      And @check :c data.hours is 40
      And @check :c status is "end"

  Scenario: Overtime: the manager is away, the deputy approves
    Given @stub service:timesheets.post with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:weekly-timesheet-approval as :c
      | employee | "lisa.wang" |
      | hours | 45 |
      And @invoke element:Escalate in :c
      And user:tester @login with role of "DeputyManager"
      And @invoke element:DeputyApproves in :c
        | decision | "approve" |
    Then @check :c passed element:DeputyApproves
      And @check :c passed element:Posted
      And @check :c status is "end"
