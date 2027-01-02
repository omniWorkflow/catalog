Feature: Change Request
  A change to a live system is classed by risk: a standard change goes straight to the schedule, a normal one to the change board, an emergency one to the on-call manager; the requester is told when it is refused; it is deployed, verified and, when verification fails, rolled back; the change record is closed as done, not deployed or rolled back.

  Scenario: A standard change, no board
    Given @stub service:itsm.bookWindow with
      """javascript
      return {"window":"Sat 02:00"};
      """
      And @stub service:monitoring.verify with
      """javascript
      return {"healthy":true};
      """
      And @stub service:itsm.close with
      """javascript
      return {};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:change-request as :c
      | title | "Patch" |
      | kind | "standard" |
      | system | "mail" |
      And user:tester @login with role of "Engineer"
      And @invoke element:Deploy in :c
        | deployed | true |
    Then @check :c passed element:Done
      And @check :c passed element:Board 0 times
      And @check :c passed element:OnCall 0 times
      And @check :c status is "end"

  Scenario: A normal change refused by the board
    Given @stub service:itsm.bookWindow with
      """javascript
      return {};
      """
      And @stub service:monitoring.verify with
      """javascript
      return {};
      """
      And @stub service:itsm.close with
      """javascript
      return {};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:change-request as :c
      | title | "New schema" |
      | kind | "normal" |
      | system | "erp" |
      And user:tester @login with role of "ChangeBoard"
      And @invoke element:Board in :c
        | decision | "reject" |
    Then @check :c passed element:NotifyRefused
      And @check :c passed element:Refused
      And @check :c passed element:Deploy 0 times
      And @check :c status is "end"

  Scenario: An emergency change fails its checks and is rolled back
    Given @stub service:itsm.bookWindow with
      """javascript
      return {"window":"now"};
      """
      And @stub service:monitoring.verify with
      """javascript
      return {"healthy":false};
      """
      And @stub service:itsm.close with
      """javascript
      return {};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:change-request as :c
      | title | "Hotfix" |
      | kind | "emergency" |
      | system | "web" |
      And user:tester @login with role of "OnCallManager"
      And @invoke element:OnCall in :c
        | decision | "approve" |
      And user:tester @login with role of "Engineer"
      And @invoke element:Deploy in :c
        | deployed | true |
      And @invoke element:Rollback in :c
    Then @check :c passed element:OnCall
      And @check :c passed element:CloseRolledBack
      And @check :c passed element:RolledBack
      And @check :c passed element:Close 0 times
      And @check :c status is "end"

  Scenario: The engineer could not make the change, so it is closed as not deployed and not checked
    Given @stub service:itsm.bookWindow with
      """javascript
      return {"window":"Sat 02:00"};
      """
      And @stub service:monitoring.verify with
      """javascript
      return {"healthy":true};
      """
      And @stub service:itsm.close with
      """javascript
      return {};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:change-request as :c
      | title | "Patch" |
      | kind | "standard" |
      | system | "mail" |
      And user:tester @login with role of "Engineer"
      And @invoke element:Deploy in :c
        | deployed | false |
    Then @check :c passed element:CloseNotDeployed
      And @check :c passed element:NotDeployed
      And @check :c passed element:Verify 0 times
      And @check :c passed element:Done 0 times
      And @check :c status is "end"
