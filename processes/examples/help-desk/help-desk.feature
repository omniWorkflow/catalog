Feature: help-desk
  A problem is analysed and resolved by general support, or escalated to advanced support; the customer verifies the
  resolution, or it is analysed again.

  Scenario: Resolved by general support, verified, closed
    Given user:tester @login
    When @start process:help-desk as :h
      And @invoke element:UserTask_0uueqcd in :h
      And @invoke element:UserTask_0h2n8wu in :h
        | escalate | false |
      And @invoke element:UserTask_1z04rjf in :h
      And @invoke element:UserTask_1b732dx in :h
        | resolved | true |
      And @invoke element:UserTask_1mqe5zj in :h
    Then @check :h passed element:ServiceTask_19xgcrf
      And @check :h passed element:UserTask_1onatrv 0 times
      And @check :h passed element:EndEvent_0dd0zas
      And @check :h status is "end"

  Scenario: Escalated, not resolved the first time, then resolved
    Given user:tester @login
    When @start process:help-desk as :h
      And @invoke element:UserTask_0uueqcd in :h
      And @invoke element:UserTask_0h2n8wu in :h
        | escalate | true |
      And @invoke element:UserTask_1onatrv in :h
      And @invoke element:UserTask_1hdv3ao in :h
      And @invoke element:UserTask_1b732dx in :h
        | resolved | false |
      And @invoke element:UserTask_0h2n8wu in :h
        | escalate | false |
      And @invoke element:UserTask_1z04rjf in :h
      And @invoke element:UserTask_1b732dx in :h
        | resolved | true |
      And @invoke element:UserTask_1mqe5zj in :h
    Then @check :h passed element:UserTask_0h2n8wu 2 times
      And @check :h passed element:ServiceTask_19xgcrf 2 times
      And @check :h status is "end"

  Scenario: The customer does not confirm the resolution: the case is not closed
    Given user:tester @login
    When @start process:help-desk as :h
      And @invoke element:UserTask_0uueqcd in :h
      And @invoke element:UserTask_0h2n8wu in :h
        | escalate | false |
      And @invoke element:UserTask_1z04rjf in :h
      And @invoke element:UserTask_1b732dx in :h
    Then @check :h passed element:UserTask_1mqe5zj 0 times
    When @invoke element:UserTask_0h2n8wu in :h
        | escalate | false |
      And @invoke element:UserTask_1z04rjf in :h
      And @invoke element:UserTask_1b732dx in :h
        | resolved | true |
      And @invoke element:UserTask_1mqe5zj in :h
    Then @check :h passed element:UserTask_0h2n8wu 2 times
      And @check :h passed element:EndEvent_0dd0zas
      And @check :h status is "end"
