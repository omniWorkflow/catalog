Feature: Bug Triage
  A reported bug is checked for duplicates, reproduced, given a severity (a critical one pages the on-call engineer at once), fixed, and verified by the reporter before it is closed as fixed (a fix the reporter does not confirm within 14 days is closed unconfirmed); one that cannot be reproduced goes back to the reporter for detail.

  Scenario: A duplicate
    Given @stub service:tracker.findDuplicate with
      """javascript
      return {"duplicateOf":"BUG-12"};
      """
      And @stub service:tracker.link with
      """javascript
      return {};
      """
      And @stub service:pager.page with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:bug-triage as :c
      | summary | "Login button dead" |
      | reporter | "ann" |
    Then @check :c passed element:Linked
      And @check :c passed element:Reproduce 0 times
      And @check :c status is "end"

  Scenario: Critical: paged, fixed on the second try
    Given @stub service:tracker.findDuplicate with
      """javascript
      return {"duplicateOf":""};
      """
      And @stub service:tracker.link with
      """javascript
      return {};
      """
      And @stub service:pager.page with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:bug-triage as :c
      | summary | "Orders lost" |
      | reporter | "bob" |
      And user:tester @login with role of "QA"
      And @invoke element:Reproduce in :c
        | reproduced | true |
        | severity | "critical" |
      And user:tester @login with role of "Developer"
      And @invoke element:Fix in :c
      And user:tester @login with role of "Reporter"
      And @invoke element:Verify in :c
        | fixed | false |
      And user:tester @login with role of "Developer"
      And @invoke element:Fix in :c
      And user:tester @login with role of "Reporter"
      And @invoke element:Verify in :c
        | fixed | true |
    Then @check :c passed element:Page
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Cannot reproduce; the detail helps; a minor fix
    Given @stub service:tracker.findDuplicate with
      """javascript
      return {"duplicateOf":""};
      """
      And @stub service:tracker.link with
      """javascript
      return {};
      """
      And @stub service:pager.page with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:bug-triage as :c
      | summary | "Odd colour" |
      | reporter | "cy" |
      And user:tester @login with role of "QA"
      And @invoke element:Reproduce in :c
        | reproduced | false |
      And user:tester @login with role of "Reporter"
      And @invoke element:MoreInfo in :c
        | summary | "Odd colour in dark mode" |
      And user:tester @login with role of "QA"
      And @invoke element:Reproduce in :c
        | reproduced | true |
        | severity | "minor" |
      And user:tester @login with role of "Developer"
      And @invoke element:Fix in :c
      And user:tester @login with role of "Reporter"
      And @invoke element:Verify in :c
        | fixed | true |
    Then @check :c passed element:MoreInfo
      And @check :c passed element:Closed
      And @check :c passed element:Page 0 times
      And @check :c status is "end"

  Scenario: The reporter never replies
    Given @stub service:tracker.findDuplicate with
      """javascript
      return {"duplicateOf":""};
      """
      And @stub service:tracker.link with
      """javascript
      return {};
      """
      And @stub service:pager.page with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:bug-triage as :c
      | summary | "Slow sometimes" |
      | reporter | "di" |
      And user:tester @login with role of "QA"
      And @invoke element:Reproduce in :c
        | reproduced | false |
      And @invoke element:NoReply in :c
    Then @check :c passed element:Stale
      And @check :c status is "end"

  Scenario: The duplicate search returns nothing, so the bug is triaged, not closed as a duplicate
    Given @stub service:tracker.findDuplicate with
      """javascript
      return {};
      """
      And @stub service:tracker.link with
      """javascript
      return {};
      """
      And @stub service:pager.page with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:bug-triage as :c
      | summary | "Crash on save" |
      | reporter | "ed" |
      And user:tester @login with role of "QA"
      And @invoke element:Reproduce in :c
        | reproduced | true |
        | severity | "major" |
      And user:tester @login with role of "Developer"
      And @invoke element:Fix in :c
      And user:tester @login with role of "Reporter"
      And @invoke element:Verify in :c
        | fixed | true |
    Then @check :c passed element:Linked 0 times
      And @check :c passed element:Link 0 times
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: The reporter never confirms the fix
    Given @stub service:tracker.findDuplicate with
      """javascript
      return {"duplicateOf":""};
      """
      And @stub service:tracker.link with
      """javascript
      return {};
      """
      And @stub service:pager.page with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:bug-triage as :c
      | summary | "Wrong total" |
      | reporter | "fi" |
      And user:tester @login with role of "QA"
      And @invoke element:Reproduce in :c
        | reproduced | true |
        | severity | "minor" |
      And user:tester @login with role of "Developer"
      And @invoke element:Fix in :c
      And @invoke element:VerifyLapsed in :c
    Then @check :c passed element:Unconfirmed
      And @check :c passed element:Closed 0 times
      And @check :c status is "end"
