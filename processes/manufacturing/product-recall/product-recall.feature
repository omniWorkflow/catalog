Feature: Product Recall
  Quality investigates a reported defect while the warehouse ships; a recall is a signal for that batch only, which stops
  its shipping and holds the batch.

  Background:
    Given @stub service:warehouse.holdShipments with
      """javascript
      return { held: true };
      """

  Scenario: No recall: the orders are shipped
    Given user:tester @login with role of "System"
    When @start process:product-recall as :r
      | product | "Kettle K2" |
      | batch | "B-118" |
      And user:tester @login with role of "Quality"
      And @invoke element:Investigate in :r
        | recall | false |
      And user:tester @login with role of "Warehouse"
      And @invoke element:Ship in :r
    Then @check :r passed element:Cleared
      And @check :r passed element:Shipped
      And @check :r passed element:Hold 0 times
      And @check :r status is "end"

  Scenario: A recall: the signal stops the shipping and the batch is held
    Given user:tester @login with role of "System"
    When @start process:product-recall as :r
      | product | "Kettle K2" |
      | batch | "B-119" |
      And user:tester @login with role of "Quality"
      And @invoke element:Investigate in :r
        | recall | true |
    Then @check :r passed element:Announce
      And @check :r passed element:Stop
      And @check :r passed element:Hold
      And @check :r passed element:Held
      And @check :r passed element:Recalled
      And @check :r passed element:Hold 1 times
      And @check :r passed element:Shipped 0 times
      And @check :r status is "end"

  Scenario: Shipping finished before the recall: the batch is still held
    Given user:tester @login with role of "System"
    When @start process:product-recall as :r
      | product | "Kettle K2" |
      | batch | "B-120" |
      And user:tester @login with role of "Warehouse"
      And @invoke element:Ship in :r
      And user:tester @login with role of "Quality"
      And @invoke element:Investigate in :r
        | recall | true |
    Then @check :r passed element:Shipped
      And @check :r passed element:Announce
      And @check :r passed element:Hold
      And @check :r passed element:Held
      And @check :r status is "end"

  Scenario: A recall stops the shipping of its own batch only
    Given user:tester @login with role of "System"
    When @start process:product-recall as :a
      | product | "Kettle K2" |
      | batch | "B-121" |
      And @start process:product-recall as :b
      | product | "Kettle K2" |
      | batch | "B-122" |
      And user:tester @login with role of "Quality"
      And @invoke element:Investigate in :a
        | recall | true |
    Then @check :a passed element:Held
      And @check :b passed element:Hold 0 times
    When @invoke element:Investigate in :b
        | recall | false |
      And user:tester @login with role of "Warehouse"
      And @invoke element:Ship in :b
    Then @check :b passed element:Shipped
      And @check :b passed element:Cleared
      And @check :b status is "end"
