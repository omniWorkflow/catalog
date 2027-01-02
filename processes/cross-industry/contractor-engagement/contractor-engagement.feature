Feature: Contractor Engagement
  A contractor is engaged once cleared: the process calls Background Check (a call activity), waits for its result,
  then Procurement signs the contract, or the manager is told.

  Background:
    Given @stub service:hr.declineContractor with
      """javascript
      return {};
      """

  Scenario: Cleared by the called check: the contract signed
    Given user:tester @login with role of "System"
    When @start process:contractor-engagement as :c
      | contractor | "dana" |
      | role | "Data engineer" |
      | dailyRate | 600 |
      And user:tester @login with role of "Security"
      And @find element:Check as :check
        | data.person | "dana" |
        | item.status | "wait" |
      And @invoke :check
        | cleared | true |
    Then @check :c passed element:Vet
      And @check :c element:Sign status is "wait"
    And user:tester @login with role of "Procurement"
    When @invoke element:Sign in :c
        | signed | true |
    Then @check :c passed element:Engaged
      And @check :c status is "end"

  Scenario: Not cleared: the manager is told
    Given user:tester @login with role of "System"
    When @start process:contractor-engagement as :c
      | contractor | "eli" |
      | role | "Analyst" |
      | dailyRate | 450 |
      And user:tester @login with role of "Security"
      And @find element:Check as :check
        | data.person | "eli" |
        | item.status | "wait" |
      And @invoke :check
        | cleared | false |
    Then @check :c passed element:Decline
      And @check :c passed element:Declined
      And @check :c passed element:Sign 0 times
      And @check :c status is "end"

  Scenario: Cleared, but no contract is signed: the manager is told
    Given user:tester @login with role of "System"
    When @start process:contractor-engagement as :c
      | contractor | "fay" |
      | role | "Designer" |
      | dailyRate | 900 |
      And user:tester @login with role of "Security"
      And @find element:Check as :check
        | data.person | "fay" |
        | item.status | "wait" |
      And @invoke :check
        | cleared | true |
      And user:tester @login with role of "Procurement"
      And @invoke element:Sign in :c
        | signed | false |
    Then @check :c passed element:Sign
      And @check :c passed element:Decline
      And @check :c passed element:Declined
      And @check :c passed element:Engaged 0 times
      And @check :c status is "end"
