Feature: Production Order
  A production order is released when its materials are available (else the planner reschedules it), run through setup and production, its output counted against the plan (a yield under 95% is investigated), and closed into finished stock.

  Scenario: Materials ready, a good run
    Given @stub service:mrp.materialsAvailable with
      """javascript
      return {"available":true};
      """
      And @stub service:erp.closeProductionOrder with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:production-order as :c
      | product | "Widget" |
      | planned | 1000 |
      And user:tester @login with role of "Operator"
      And @invoke element:Setup in :c
      And @invoke element:Run in :c
        | good | 990 |
    Then @check :c passed element:Closed
      And @check :c passed element:Reschedule 0 times
      And @check :c passed element:Investigate 0 times
      And @check :c data.yieldPct is 99
      And @check :c status is "end"

  Scenario: Short of materials, rescheduled; a poor yield investigated
    Given @stub service:mrp.materialsAvailable with
      """javascript
      return { available: data.cancel === false };
      """
      And @stub service:erp.closeProductionOrder with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:production-order as :c
      | product | "Gadget" |
      | planned | 200 |
      And user:tester @login with role of "Planner"
      And @invoke element:Reschedule in :c
        | cancel | false |
      And user:tester @login with role of "Operator"
      And @invoke element:Setup in :c
      And @invoke element:Run in :c
        | good | 170 |
      And user:tester @login with role of "ProcessEngineer"
      And @invoke element:Investigate in :c
        | cause | "Mould wear" |
    Then @check :c passed element:Reschedule
      And @check :c passed element:Investigate
      And @check :c passed element:Closed
      And @check :c data.yieldPct is 85
      And @check :c status is "end"

  Scenario: Short, cancelled
    Given @stub service:mrp.materialsAvailable with
      """javascript
      return {"available":false};
      """
      And @stub service:erp.closeProductionOrder with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:production-order as :c
      | product | "Old" |
      | planned | 50 |
      And user:tester @login with role of "Planner"
      And @invoke element:Reschedule in :c
        | cancel | true |
    Then @check :c passed element:Cancelled
      And @check :c status is "end"

  Scenario: No good output recorded: the run is investigated, not closed as a good yield
    Given @stub service:mrp.materialsAvailable with
      """javascript
      return {"available":true};
      """
      And @stub service:erp.closeProductionOrder with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:production-order as :c
      | product | "Widget" |
      | planned | 400 |
      And user:tester @login with role of "Operator"
      And @invoke element:Setup in :c
      And @invoke element:Run in :c
    Then @check :c passed element:Investigate
      And @check :c passed element:Closed 0 times
    And user:tester @login with role of "ProcessEngineer"
    When @invoke element:Investigate in :c
        | cause | "Output not recorded" |
    Then @check :c passed element:Closed
      And @check :c status is "end"
