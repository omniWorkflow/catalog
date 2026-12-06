Feature: hungry
  A recipe is chosen and a salad prepared, then the pasta or the steak cooked, and the meal eaten.

  Scenario: Pasta
    When @start process:hungry as :h
      And @invoke element:UserTask_1a8i191 in :h
        | meal | "pasta" |
      And @invoke element:UserTask_1llznb6 in :h
      And @invoke element:UserTask_07iqy0c in :h
      And @invoke element:UserTask_0imlyu7 in :h
    Then @check :h passed element:UserTask_1i66bqg 0 times
      And @check :h status is "end"

  Scenario: Steak
    When @start process:hungry as :h
      And @invoke element:UserTask_1a8i191 in :h
        | meal | "steak" |
      And @invoke element:UserTask_1llznb6 in :h
      And @invoke element:UserTask_1i66bqg in :h
      And @invoke element:UserTask_0imlyu7 in :h
    Then @check :h passed element:UserTask_07iqy0c 0 times
      And @check :h status is "end"
