Feature: Training Course Request
  Someone asks to attend a course: mandatory training is booked directly, other courses need the manager and, over 2,000, HR as well, and the employee is told when either declines; after the course attendance is confirmed and the completion recorded, or a no-show noted.

  Scenario: Mandatory training, attended
    Given @stub service:learning.book with
      """javascript
      return {"bookingRef":"BK-1"};
      """
      And @stub service:learning.recordCompletion with
      """javascript
      return {};
      """
      And @stub service:learning.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:training-course-request as :c
      | employee | "ana.ruiz" |
      | course | "Fire safety" |
      | cost | 0 |
      | mandatory | true |
      And user:tester @login with role of "Employee"
      And @invoke element:Attend in :c
        | attended | true |
    Then @check :c passed element:RecordCompletion
      And @check :c passed element:Completed
      And @check :c passed element:ManagerApproves 0 times
      And @check :c status is "end"

  Scenario: An expensive course: manager and HR approve, then a no-show
    Given @stub service:learning.book with
      """javascript
      return {"bookingRef":"BK-2"};
      """
      And @stub service:learning.recordCompletion with
      """javascript
      return {};
      """
      And @stub service:learning.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:training-course-request as :c
      | employee | "tom.lee" |
      | course | "Cloud architecture" |
      | cost | 3500 |
      | mandatory | false |
      And user:tester @login with role of "Manager"
      And @invoke element:ManagerApproves in :c
        | decision | "approve" |
      And user:tester @login with role of "HR"
      And @invoke element:HRApproves in :c
        | hrDecision | "approve" |
      And user:tester @login with role of "Employee"
      And @invoke element:Attend in :c
        | attended | false |
    Then @check :c passed element:HRApproves
      And @check :c passed element:NoShow
      And @check :c status is "end"

  Scenario: The manager declines
    Given @stub service:learning.book with
      """javascript
      return {};
      """
      And @stub service:learning.recordCompletion with
      """javascript
      return {};
      """
      And @stub service:learning.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:training-course-request as :c
      | employee | "tom.lee" |
      | course | "Golf" |
      | cost | 900 |
      | mandatory | false |
      And user:tester @login with role of "Manager"
      And @invoke element:ManagerApproves in :c
        | decision | "reject" |
    Then @check :c passed element:TellDeclined
      And @check :c passed element:Declined
      And @check :c passed element:Book 0 times
      And @check :c status is "end"

  Scenario: An expensive course: the manager approves, HR declines
    Given @stub service:learning.book with
      """javascript
      return {};
      """
      And @stub service:learning.recordCompletion with
      """javascript
      return {};
      """
      And @stub service:learning.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:training-course-request as :c
      | employee | "ana.ruiz" |
      | course | "MBA module" |
      | cost | 8000 |
      | mandatory | false |
      And user:tester @login with role of "Manager"
      And @invoke element:ManagerApproves in :c
        | decision | "approve" |
      And user:tester @login with role of "HR"
      And @invoke element:HRApproves in :c
        | hrDecision | "reject" |
    Then @check :c passed element:TellDeclined
      And @check :c passed element:Declined
      And @check :c passed element:Book 0 times
      And @check :c status is "end"

  Scenario: A course under 2,000: the manager approves, booked
    Given @stub service:learning.book with
      """javascript
      return {"bookingRef":"BK-3"};
      """
      And @stub service:learning.recordCompletion with
      """javascript
      return {};
      """
      And @stub service:learning.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:training-course-request as :c
      | employee | "ana.ruiz" |
      | course | "Excel" |
      | cost | 400 |
      | mandatory | false |
      And user:tester @login with role of "Manager"
      And @invoke element:ManagerApproves in :c
        | decision | "approve" |
      And user:tester @login with role of "Employee"
      And @invoke element:Attend in :c
        | attended | true |
    Then @check :c passed element:Completed
      And @check :c passed element:HRApproves 0 times
      And @check :c status is "end"
