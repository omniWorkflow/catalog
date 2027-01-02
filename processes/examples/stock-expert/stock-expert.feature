Feature: stock-expert
  A recommendation is made, its clients found, and it is sent to each of them (a multi-instance send task).

  Scenario: Sent to each client
    Given user:tester @login
    When @start process:stock-expert as :s
        | clients | ["ann", "bob", "cy"] |
      And @invoke element:UserTask_0939hwm in :s
    Then @check :s passed element:Task_15yv3hk 3 times
      And @check :s passed element:EndEvent_1ndf9b6
      And @check :s status is "end"
