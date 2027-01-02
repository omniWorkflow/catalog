Feature: employee-expenses
  A claim is submitted, approved by the manager, reviewed by Finance and paid; rejected, it goes back to the employee to
  resubmit or cancel.

  Scenario: Approved and reviewed: paid
    Given user:tester @login
    When @start process:employee-expenses as :e
      And @invoke element:UserTask_15cxksq in :e
        | amount | 120 |
      And @invoke element:UserTask_1ol4fws in :e
        | approved | true |
      And @invoke element:UserTask_07xphjx in :e
        | reviewed | true |
    Then @check :e passed element:ServiceTask_0z0gmra
      And @check :e passed element:EndEvent_0pw68e9
      And @check :e status is "end"

  Scenario: Rejected by the manager, resubmitted, then paid
    Given user:tester @login
    When @start process:employee-expenses as :e
      And @invoke element:UserTask_15cxksq in :e
        | amount | 900 |
      And @invoke element:UserTask_1ol4fws in :e
        | approved | false |
      And @invoke element:UserTask_19lc7mm in :e
        | resubmit | true |
      And @invoke element:UserTask_15cxksq in :e
        | amount | 600 |
      And @invoke element:UserTask_1ol4fws in :e
        | approved | true |
      And @invoke element:UserTask_07xphjx in :e
        | reviewed | true |
    Then @check :e passed element:UserTask_1a7g1n4 0 times
      And @check :e passed element:EndEvent_0pw68e9
      And @check :e status is "end"

  Scenario: Rejected by Finance and cancelled
    Given user:tester @login
    When @start process:employee-expenses as :e
      And @invoke element:UserTask_15cxksq in :e
        | amount | 5000 |
      And @invoke element:UserTask_1ol4fws in :e
        | approved | true |
      And @invoke element:UserTask_07xphjx in :e
        | reviewed | false |
      And @invoke element:UserTask_19lc7mm in :e
        | resubmit | false |
      And @invoke element:UserTask_1a7g1n4 in :e
    Then @check :e passed element:EndEvent_1jb22yc
      And @check :e passed element:ServiceTask_0z0gmra 0 times
      And @check :e status is "end"

  Scenario: Finance gives no answer: not paid, back to the employee
    Given user:tester @login
    When @start process:employee-expenses as :e
      And @invoke element:UserTask_15cxksq in :e
        | amount | 300 |
      And @invoke element:UserTask_1ol4fws in :e
        | approved | true |
      And @invoke element:UserTask_07xphjx in :e
    Then @check :e passed element:ServiceTask_0z0gmra 0 times
      And @check :e element:UserTask_19lc7mm status is "wait"
