Feature: Stock Replenishment
  A product whose stock is below its reorder point is reordered (one case per product, started by the stock check): the quantity tops it up to the maximum, rounded to the supplier's pack size; an order worth over 10,000 is checked by the planner, whose quantity is rounded to whole packs and valued again; a supplier who does not confirm in two days is chased.

  Scenario: Enough
    Given @stub service:inventory.levels with
      """javascript
      return {"onHand":500,"reorderPoint":100,"max":800,"packSize":50,"unitCost":1};
      """
      And @stub service:erp.replenish with
      """javascript
      return {};
      """
      And @stub service:notify.supplierChase with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:stock-replenishment as :c
      | sku | "BOLT" |
    Then @check :c passed element:Fine
      And @check :c passed element:Order 0 times
      And @check :c status is "end"

  Scenario: Low: topped up in whole packs
    Given @stub service:inventory.levels with
      """javascript
      return {"onHand":30,"reorderPoint":100,"max":800,"packSize":50,"unitCost":2};
      """
      And @stub service:erp.replenish with
      """javascript
      return {"poNumber":"R-1"};
      """
      And @stub service:notify.supplierChase with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:stock-replenishment as :c
      | sku | "NUT" |
      And user:tester @login with role of "Supplier"
      And @invoke element:Confirm in :c
        | eta | "2026-12-10" |
    Then @check :c passed element:Ordered
      And @check :c passed element:Planner 0 times
      And @check :c data.quantity is 800
      And @check :c data.value is 1600
      And @check :c status is "end"

  Scenario: Costly: the planner trims it; the supplier is chased
    Given @stub service:inventory.levels with
      """javascript
      return {"onHand":2,"reorderPoint":10,"max":40,"packSize":1,"unitCost":900};
      """
      And @stub service:erp.replenish with
      """javascript
      return {"poNumber":"R-2"};
      """
      And @stub service:notify.supplierChase with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:stock-replenishment as :c
      | sku | "MOTOR" |
      And user:tester @login with role of "Planner"
      And @invoke element:Planner in :c
        | quantity | 20 |
      And @invoke element:Chase in :c
      And user:tester @login with role of "Supplier"
      And @invoke element:Confirm in :c
        | eta | "2026-12-20" |
    Then @check :c passed element:Planner
      And @check :c passed element:SendChase
      And @check :c passed element:Chased
      And @check :c passed element:Ordered
      And @check :c data.quantity is 20
      And @check :c status is "end"

  Scenario: The planner's quantity is ordered in whole packs and valued again
    Given @stub service:inventory.levels with
      """javascript
      return {"onHand":2,"reorderPoint":10,"max":40,"packSize":4,"unitCost":900};
      """
      And @stub service:erp.replenish with
      """javascript
      return {"poNumber":"R-3"};
      """
      And @stub service:notify.supplierChase with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:stock-replenishment as :c
      | sku | "PUMP" |
      And user:tester @login with role of "Planner"
      And @invoke element:Planner in :c
        | quantity | 10 |
      And user:tester @login with role of "Supplier"
      And @invoke element:Confirm in :c
        | eta | "2026-12-22" |
    Then @check :c passed element:Planner
      And @check :c passed element:Ordered
      And @check :c data.quantity is 12
      And @check :c data.value is 10800
      And @check :c status is "end"
