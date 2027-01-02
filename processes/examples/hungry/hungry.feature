Feature: hungry
  A recipe is chosen and a salad prepared, then the pasta or the steak cooked, and the meal eaten.

  Scenario: Pasta
    Given user:tester @login
    When @start process:hungry as :h
      And @invoke element:UserTask_1a8i191 in :h
        | meal | "pasta" |
      And @invoke element:UserTask_1llznb6 in :h
      And @invoke element:UserTask_07iqy0c in :h
      And @invoke element:UserTask_0imlyu7 in :h
    Then @check :h passed element:UserTask_1i66bqg 0 times
      And @check :h passed element:sid-283C754D-1AA2-4EC9-982F-382C51F2C9B9
      And @check :h status is "end"

  Scenario: Steak
    Given user:tester @login
    When @start process:hungry as :h
      And @invoke element:UserTask_1a8i191 in :h
        | meal | "steak" |
      And @invoke element:UserTask_1llznb6 in :h
      And @invoke element:UserTask_1i66bqg in :h
      And @invoke element:UserTask_0imlyu7 in :h
    Then @check :h passed element:UserTask_07iqy0c 0 times
      And @check :h status is "end"

  Scenario: A dish not on the menu: nothing is cooked
    Given user:tester @login
    When @start process:hungry as :h
      And @invoke element:UserTask_1a8i191 in :h
        | meal | "pizza" |
      And @invoke element:UserTask_1llznb6 in :h
    Then @check :h passed element:UserTask_07iqy0c 0 times
      And @check :h passed element:UserTask_1i66bqg 0 times
      And @check :h passed element:NotOnMenu
      And @check :h status is "end"
