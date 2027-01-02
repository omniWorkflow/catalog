Feature: Proposal Response
  A request for proposal is assessed for go or no-go; on go, the solution, the pricing and the legal review are written
  in parallel, the bid manager assembles them, an executive signs off within 3 days of the first draft (reworks
  included), and the outcome is recorded when the buyer decides.

  Scenario: Go; signed off on the second draft; won
    Given @stub service:crm.declineRfp with
      """javascript
      return {};
      """
      And @stub service:crm.submitProposal with
      """javascript
      return {};
      """
      And @stub service:contracts.start with
      """javascript
      return {};
      """
    And user:tester @login with role of "BidManager"
    When @start process:proposal-response as :c
      | buyer | "City" |
      | value | 400000 |
      And @invoke element:GoNoGo in :c
        | go | true |
        | winChance | 40 |
      And user:tester @login with role of "SolutionsEngineer"
      And @invoke element:Solution in :c
      And user:tester @login with role of "Finance"
      And @invoke element:Pricing in :c
        | price | 380000 |
      And user:tester @login with role of "Legal"
      And @invoke element:Terms in :c
        | exceptions | "none" |
      And user:tester @login with role of "BidManager"
      And @invoke element:Assemble in :c
      And user:tester @login with role of "Executive"
      And @invoke element:SignOff in :c
        | decision | "reject" |
      And user:tester @login with role of "BidManager"
      And @invoke element:Rework in :c
      And user:tester @login with role of "Executive"
      And @invoke element:SignOff in :c
        | decision | "approve" |
      And user:tester @login with role of "BidManager"
      And @invoke element:Outcome in :c
        | won | true |
    Then @check :c passed element:SignOff 2 times
      And @check :c passed element:StartClock 1 times
      And @check :c passed element:Submit
      And @check :c passed element:Contract
      And @check :c passed element:WonEnd
      And @check :c status is "end"

  Scenario: Go; submitted; lost
    Given @stub service:crm.declineRfp with
      """javascript
      return {};
      """
      And @stub service:crm.submitProposal with
      """javascript
      return {};
      """
      And @stub service:contracts.start with
      """javascript
      return {};
      """
    And user:tester @login with role of "BidManager"
    When @start process:proposal-response as :c
      | buyer | "Port" |
      | value | 90000 |
      And @invoke element:GoNoGo in :c
        | go | true |
        | winChance | 20 |
      And user:tester @login with role of "SolutionsEngineer"
      And @invoke element:Solution in :c
      And user:tester @login with role of "Finance"
      And @invoke element:Pricing in :c
        | price | 85000 |
      And user:tester @login with role of "Legal"
      And @invoke element:Terms in :c
        | exceptions | "liability cap" |
      And user:tester @login with role of "BidManager"
      And @invoke element:Assemble in :c
      And user:tester @login with role of "Executive"
      And @invoke element:SignOff in :c
        | decision | "approve" |
      And user:tester @login with role of "BidManager"
      And @invoke element:Outcome in :c
        | won | false |
    Then @check :c passed element:LostEnd
      And @check :c passed element:Contract 0 times
      And @check :c status is "end"

  Scenario: No-go
    Given @stub service:crm.declineRfp with
      """javascript
      return {};
      """
      And @stub service:crm.submitProposal with
      """javascript
      return {};
      """
      And @stub service:contracts.start with
      """javascript
      return {};
      """
    And user:tester @login with role of "BidManager"
    When @start process:proposal-response as :c
      | buyer | "Far" |
      | value | 10000 |
      And @invoke element:GoNoGo in :c
        | go | false |
    Then @check :c passed element:Declined
      And @check :c status is "end"

  Scenario: The deadline passes before sign-off
    Given @stub service:crm.declineRfp with
      """javascript
      return {};
      """
      And @stub service:crm.submitProposal with
      """javascript
      return {};
      """
      And @stub service:contracts.start with
      """javascript
      return {};
      """
    And user:tester @login with role of "BidManager"
    When @start process:proposal-response as :c
      | buyer | "Late" |
      | value | 50000 |
      And @invoke element:GoNoGo in :c
        | go | true |
        | winChance | 50 |
      And user:tester @login with role of "SolutionsEngineer"
      And @invoke element:Solution in :c
      And user:tester @login with role of "Finance"
      And @invoke element:Pricing in :c
        | price | 48000 |
      And user:tester @login with role of "Legal"
      And @invoke element:Terms in :c
        | exceptions | "" |
      And user:tester @login with role of "BidManager"
      And @invoke element:Assemble in :c
      And @invoke element:Deadline in :c
    Then @check :c passed element:Missed
      And @check :c passed element:Submit 0 times
      And @check :c passed element:StartClock 1 times
      And @check :c status is "end"

  Scenario: The deadline passes while a rejected draft is reworked
    Given @stub service:crm.declineRfp with
      """javascript
      return {};
      """
      And @stub service:crm.submitProposal with
      """javascript
      return {};
      """
      And @stub service:contracts.start with
      """javascript
      return {};
      """
    And user:tester @login with role of "BidManager"
    When @start process:proposal-response as :c
      | buyer | "Slow" |
      | value | 70000 |
      And @invoke element:GoNoGo in :c
        | go | true |
        | winChance | 30 |
      And user:tester @login with role of "SolutionsEngineer"
      And @invoke element:Solution in :c
      And user:tester @login with role of "Finance"
      And @invoke element:Pricing in :c
        | price | 65000 |
      And user:tester @login with role of "Legal"
      And @invoke element:Terms in :c
        | exceptions | "" |
      And user:tester @login with role of "BidManager"
      And @invoke element:Assemble in :c
      And user:tester @login with role of "Executive"
      And @invoke element:SignOff in :c
        | decision | "reject" |
      And @invoke element:ReworkDeadline in :c
    Then @check :c passed element:Missed
      And @check :c passed element:Submit 0 times
      And @check :c passed element:StartClock 1 times
      And @check :c status is "end"
