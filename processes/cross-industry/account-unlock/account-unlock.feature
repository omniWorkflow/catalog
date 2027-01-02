Feature: Account Unlock
  Someone locked out of their account proves who they are with a one-time code; three failed codes send them to the service desk to verify by a call, and a code not entered within 15 minutes expires and ends the attempt; the password is reset and they must change it at the next sign-in.

  Scenario: The second code is right
    Given @stub service:iam.sendCode with
      """javascript
      return {};
      """
      And @stub service:iam.checkCode with
      """javascript
      return { valid: input.code == '4711' };
      """
      And @stub service:security.report with
      """javascript
      return {};
      """
      And @stub service:iam.resetPassword with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:account-unlock as :c
      | user | "ann" |
      And user:tester @login with role of "Requester"
      And @invoke element:EnterCode in :c
        | code | "1111" |
      And @invoke element:EnterCode in :c
        | code | "4711" |
    Then @check :c passed element:Unlocked
      And @check :c passed element:Desk 0 times
      And @check :c data.attempts is 2
      And @check :c status is "end"

  Scenario: Three wrong codes, verified by the desk
    Given @stub service:iam.sendCode with
      """javascript
      return {};
      """
      And @stub service:iam.checkCode with
      """javascript
      return {"valid":false};
      """
      And @stub service:security.report with
      """javascript
      return {};
      """
      And @stub service:iam.resetPassword with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:account-unlock as :c
      | user | "bob" |
      And user:tester @login with role of "Requester"
      And @invoke element:EnterCode in :c
        | code | "1" |
      And @invoke element:EnterCode in :c
        | code | "2" |
      And @invoke element:EnterCode in :c
        | code | "3" |
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:Desk in :c
        | verified | true |
    Then @check :c passed element:Desk
      And @check :c passed element:Unlocked
      And @check :c data.attempts is 3
      And @check :c status is "end"

  Scenario: Not who they say they are
    Given @stub service:iam.sendCode with
      """javascript
      return {};
      """
      And @stub service:iam.checkCode with
      """javascript
      return {"valid":false};
      """
      And @stub service:security.report with
      """javascript
      return {};
      """
      And @stub service:iam.resetPassword with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:account-unlock as :c
      | user | "cy" |
      And user:tester @login with role of "Requester"
      And @invoke element:EnterCode in :c
        | code | "1" |
      And @invoke element:EnterCode in :c
        | code | "2" |
      And @invoke element:EnterCode in :c
        | code | "3" |
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:Desk in :c
        | verified | false |
    Then @check :c passed element:Reported
      And @check :c passed element:Reset 0 times
      And @check :c status is "end"

  Scenario: The code is never entered and expires
    Given @stub service:iam.sendCode with
      """javascript
      return {};
      """
      And @stub service:iam.checkCode with
      """javascript
      return {"valid":true};
      """
      And @stub service:security.report with
      """javascript
      return {};
      """
      And @stub service:iam.resetPassword with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:account-unlock as :c
      | user | "dee" |
      And @invoke element:CodeTimeout in :c
    Then @check :c passed element:CodeExpired
      And @check :c passed element:Reset 0 times
      And @check :c status is "end"
