Feature: buy-used-car
  A used car is bought, then repaired, cleaned, both or neither (an inclusive gateway), then driven.

  Scenario: Needs both: repaired and cleaned, then driven
    Given user:tester @login
    When @start process:buy-used-car as :c
      And @invoke element:UserTask_1o1bvub in :c
        | needsRepairs | true |
        | needsCleaning | true |
    Then @check :c element:UserTask_1pik6jk status is "wait"
      And @check :c element:UserTask_1t1hj1l status is "wait"
    When @invoke element:UserTask_1pik6jk in :c
      And @invoke element:UserTask_1t1hj1l in :c
      And @invoke element:UserTask_1e3pqng in :c
    Then @check :c passed element:UserTask_1e3pqng 1 times
      And @check :c passed element:CarDriven 1 times
      And @check :c status is "end"

  Scenario: Needs cleaning only
    Given user:tester @login
    When @start process:buy-used-car as :c
      And @invoke element:UserTask_1o1bvub in :c
        | needsRepairs | false |
        | needsCleaning | true |
      And @invoke element:UserTask_1t1hj1l in :c
      And @invoke element:UserTask_1e3pqng in :c
    Then @check :c passed element:UserTask_1pik6jk 0 times
      And @check :c passed element:CarDriven 1 times
      And @check :c status is "end"

  Scenario: Nothing needed: driven at once
    Given user:tester @login
    When @start process:buy-used-car as :c
      And @invoke element:UserTask_1o1bvub in :c
        | needsRepairs | false |
        | needsCleaning | false |
      And @invoke element:UserTask_1e3pqng in :c
    Then @check :c passed element:UserTask_1pik6jk 0 times
      And @check :c passed element:UserTask_1t1hj1l 0 times
      And @check :c passed element:CarDriven 1 times
      And @check :c status is "end"
