Feature: pizza
  Pizza is ordered, then whichever comes first: the pizza, or 60 minutes. Late, the customer complains and waits again;
  late a second time, the order is cancelled.

  Scenario: The pizza comes in time and is eaten
    Given user:tester @login
    When @start process:pizza as :p
      And @invoke element:UserTask_1mku3j2 in :p
      And @invoke element:IntermediateCatchEvent_1wyy9ax in :p
    Then @check :p element:IntermediateCatchEvent_1m0te3o status is "cancelled"
    When @invoke element:UserTask_1vpwzij in :p
    Then @check :p passed element:EndEvent_1fldsvh
      And @check :p status is "end"

  Scenario: Late: a complaint, then the pizza
    Given user:tester @login
    When @start process:pizza as :p
      And @invoke element:UserTask_1mku3j2 in :p
      And @invoke element:IntermediateCatchEvent_1m0te3o in :p
      And @invoke element:UserTask_0cjk8va in :p
      And @invoke element:IntermediateCatchEvent_1wyy9ax in :p
      And @invoke element:UserTask_1vpwzij in :p
    Then @check :p passed element:EndEvent_1fldsvh
      And @check :p status is "end"

  Scenario: Late twice: the order is cancelled
    Given user:tester @login
    When @start process:pizza as :p
      And @invoke element:UserTask_1mku3j2 in :p
      And @invoke element:IntermediateCatchEvent_1m0te3o in :p
      And @invoke element:UserTask_0cjk8va in :p
      And @invoke element:IntermediateCatchEvent_1m0te3o in :p
      And @invoke element:UserTask_0tbkcy7 in :p
    Then @check :p passed element:EndEvent_1svj9y6
      And @check :p passed element:UserTask_1vpwzij 0 times
      And @check :p status is "end"

  Scenario: Late twice, the complaint made with no answer recorded: still cancelled
    Given user:tester @login
    When @start process:pizza as :p
      And @invoke element:UserTask_1mku3j2 in :p
      And @invoke element:IntermediateCatchEvent_1m0te3o in :p
      And @invoke element:UserTask_0cjk8va in :p
      And @invoke element:IntermediateCatchEvent_1m0te3o in :p
    Then @check :p passed element:UserTask_0cjk8va 1 times
    When @invoke element:UserTask_0tbkcy7 in :p
    Then @check :p passed element:EndEvent_1svj9y6
      And @check :p status is "end"
