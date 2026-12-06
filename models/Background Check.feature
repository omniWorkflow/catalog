Feature: Background Check
  A reusable check of a person, called by other processes: Security checks their identity and references.

  Scenario: Cleared
    When @start process:"Background Check" as :b
      | person | "dana" |
      And @invoke element:Check in :b
        | cleared | true |
    Then @check :b passed element:Clear
      And @check :b status is "end"

  Scenario: Not cleared
    When @start process:"Background Check" as :b
      | person | "eli" |
      And @invoke element:Check in :b
        | cleared | false |
    Then @check :b passed element:NotClear
      And @check :b status is "end"
