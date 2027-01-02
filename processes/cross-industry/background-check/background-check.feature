Feature: Background Check
  A reusable check of a person, called by other processes: Security checks their identity and references.

  Scenario: Cleared
    Given user:tester @login with role of "System"
    When @start process:background-check as :b
      | person | "dana" |
      And user:tester @login with role of "Security"
      And @invoke element:Check in :b
        | cleared | true |
    Then @check :b passed element:Clear
      And @check :b status is "end"

  Scenario: Not cleared
    Given user:tester @login with role of "System"
    When @start process:background-check as :b
      | person | "eli" |
      And user:tester @login with role of "Security"
      And @invoke element:Check in :b
        | cleared | false |
    Then @check :b passed element:NotClear
      And @check :b status is "end"
