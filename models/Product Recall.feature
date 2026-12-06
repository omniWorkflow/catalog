Feature: Product Recall
  Quality investigates a reported defect while the warehouse ships; a recall is broadcast as a signal, which stops the
  shipping and holds the batch.

  Background:
    Given @stub service:warehouse.holdShipments with
      """javascript
      return { held: true };
      """

  Scenario: No recall: the orders are shipped
    When @start process:"Product Recall" as :r
      | product | "Kettle K2" |
      | batch | "B-118" |
      And @invoke element:Investigate in :r
        | recall | false |
      And @invoke element:Ship in :r
    Then @check :r passed element:Cleared
      And @check :r passed element:Shipped
      And @check :r passed element:Hold 0 times
      And @check :r status is "end"

  Scenario: A recall: the signal stops the shipping and the batch is held
    When @start process:"Product Recall" as :r
      | product | "Kettle K2" |
      | batch | "B-119" |
      And @invoke element:Investigate in :r
        | recall | true |
    Then @check :r passed element:Announce
      And @check :r passed element:Stop
      And @check :r passed element:Hold
      And @check :r passed element:Held
      And @check :r passed element:Shipped 0 times
      And @check :r status is "end"
