Feature: Support Ticket
  A ticket must get a first response within four hours (the support lead is told when it does not); the agent solves it, waits on the customer (closed after seven days without a reply), or passes it to second-tier support; the customer confirms (a ticket they say is not solved goes back to the agent; one they do not answer for seven days is closed), and is sent a short survey.

  Scenario: Solved at once
    Given @stub service:notify.slaBreach with
      """javascript
      return {};
      """
      And @stub service:survey.send with
      """javascript
      return {};
      """
    And user:tester @login with role of "Agent"
    When @start process:support-ticket as :c
      | customer | "ann" |
      | subject | "Password" |
      And user:tester @login with role of "Support Lead"
      And @invoke element:Respond in :c
        | status | "solved" |
      And user:tester @login with role of "Customer"
      And @invoke element:Solved in :c
        | confirmed | true |
    Then @check :c passed element:Survey
      And @check :c passed element:Closed
      And @check :c passed element:TellLead 0 times
      And @check :c passed element:Tier2 0 times
      And @check :c status is "end"

  Scenario: Late first response; waits on the customer; second tier
    Given @stub service:notify.slaBreach with
      """javascript
      return {};
      """
      And @stub service:survey.send with
      """javascript
      return {};
      """
    And user:tester @login with role of "Agent"
    When @start process:support-ticket as :c
      | customer | "bob" |
      | subject | "Sync fails" |
      And @invoke element:Breach in :c
      And user:tester @login with role of "Support Lead"
      And @invoke element:Respond in :c
        | status | "waiting" |
      And user:tester @login with role of "Customer"
      And @invoke element:Customer in :c
      And user:tester @login with role of "Support Lead"
      And @invoke element:Work in :c
        | status | "escalate" |
      And user:tester @login with role of "Tier2"
      And @invoke element:Tier2 in :c
      And user:tester @login with role of "Customer"
      And @invoke element:Solved in :c
        | confirmed | true |
    Then @check :c passed element:TellLead
      And @check :c passed element:Breached
      And @check :c passed element:Customer
      And @check :c passed element:Tier2
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Not solved for the customer; then the customer goes quiet
    Given @stub service:notify.slaBreach with
      """javascript
      return {};
      """
      And @stub service:survey.send with
      """javascript
      return {};
      """
    And user:tester @login with role of "Agent"
    When @start process:support-ticket as :c
      | customer | "cy" |
      | subject | "Slow" |
      And user:tester @login with role of "Support Lead"
      And @invoke element:Respond in :c
        | status | "solved" |
      And user:tester @login with role of "Customer"
      And @invoke element:Solved in :c
        | confirmed | false |
      And user:tester @login with role of "Support Lead"
      And @invoke element:Work in :c
        | status | "waiting" |
      And @invoke element:Silent in :c
    Then @check :c passed element:AutoClosed
      And @check :c passed element:Survey 0 times
      And @check :c status is "end"

  Scenario: Solved, and the customer never confirms: closed after seven days
    Given @stub service:notify.slaBreach with
      """javascript
      return {};
      """
      And @stub service:survey.send with
      """javascript
      return {};
      """
    And user:tester @login with role of "Agent"
    When @start process:support-ticket as :c
      | customer | "dee" |
      | subject | "Invoice copy" |
      And user:tester @login with role of "Support Lead"
      And @invoke element:Respond in :c
        | status | "solved" |
      And @invoke element:ConfirmSilent in :c
    Then @check :c passed element:AutoClosed
      And @check :c passed element:Survey 0 times
      And @check :c passed element:Closed 0 times
      And @check :c status is "end"
