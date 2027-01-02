Feature: Access Request
  Someone asks for access to an application: their manager approves, the application owner approves privileged access, it is granted by the identity system (by hand when that fails), and it lapses after 90 days unless renewed.

  Scenario: Read access, granted, renewed once, then let go
    Given @stub service:iam.grant with
      """javascript
      return {"grantId":"G-1"};
      """
      And @stub service:iam.revoke with
      """javascript
      return {};
      """
      And @stub service:notify.accessDenied with
      """javascript
      return {};
      """
    And user:tester @login with role of "Manager"
    When @start process:access-request as :c
      | accessFor | "ann" |
      | application | "crm" |
      | level | "read" |
      And @invoke element:Manager in :c
        | decision | "approve" |
      And @invoke element:Use in :c
        | renew | true |
      And @invoke element:Use in :c
        | renew | false |
    Then @check :c passed element:Grant
      And @check :c passed element:Revoke
      And @check :c passed element:Ended
      And @check :c passed element:Owner 0 times
      And @check :c passed element:Manual 0 times
      And @check :c data.grantId is "G-1"
      And @check :c status is "end"

  Scenario: Admin access: the owner approves, the identity system fails, granted by hand, lapses
    Given @stub service:iam.grant with
      """javascript
      return {"bpmnError":"IAM_FAILED"};
      """
      And @stub service:iam.revoke with
      """javascript
      return {};
      """
      And @stub service:notify.accessDenied with
      """javascript
      return {};
      """
    And user:tester @login with role of "Manager"
    When @start process:access-request as :c
      | accessFor | "bob" |
      | application | "erp" |
      | level | "admin" |
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "AppOwner"
      And @invoke element:Owner in :c
        | decision | "approve" |
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:Manual in :c
        | grantId | "M-7" |
      And @invoke element:Lapse in :c
    Then @check :c passed element:Owner
      And @check :c passed element:GrantFailed
      And @check :c passed element:Manual
      And @check :c passed element:Ended
      And @check :c data.grantId is "M-7"
      And @check :c status is "end"

  Scenario: The manager says no, and the requester is told
    Given @stub service:iam.grant with
      """javascript
      return {};
      """
      And @stub service:iam.revoke with
      """javascript
      return {};
      """
      And @stub service:notify.accessDenied with
      """javascript
      return {};
      """
    And user:tester @login with role of "Manager"
    When @start process:access-request as :c
      | accessFor | "cy" |
      | application | "hr" |
      | level | "write" |
      And @invoke element:Manager in :c
        | decision | "reject" |
    Then @check :c passed element:NotifyDenied
      And @check :c passed element:Denied
      And @check :c passed element:Grant 0 times
      And @check :c status is "end"

  Scenario: The owner says no to admin, and the requester is told
    Given @stub service:iam.grant with
      """javascript
      return {};
      """
      And @stub service:iam.revoke with
      """javascript
      return {};
      """
      And @stub service:notify.accessDenied with
      """javascript
      return {};
      """
    And user:tester @login with role of "Manager"
    When @start process:access-request as :c
      | accessFor | "di" |
      | application | "erp" |
      | level | "admin" |
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "AppOwner"
      And @invoke element:Owner in :c
        | decision | "reject" |
    Then @check :c passed element:NotifyDenied
      And @check :c passed element:Denied
      And @check :c passed element:Grant 0 times
      And @check :c status is "end"

  Scenario: A request with no level named is not granted without the application owner
    Given @stub service:iam.grant with
      """javascript
      return {"grantId":"G-9"};
      """
      And @stub service:iam.revoke with
      """javascript
      return {};
      """
      And @stub service:notify.accessDenied with
      """javascript
      return {};
      """
    And user:tester @login with role of "Manager"
    When @start process:access-request as :c
      | accessFor | "ed" |
      | application | "erp" |
      And @invoke element:Manager in :c
        | decision | "approve" |
    Then @check :c element:Owner status is "wait"
      And @check :c passed element:Grant 0 times
