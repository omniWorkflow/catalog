Feature: Supplier Performance Review
  Each quarter a supplier is scored from its delivery, quality and invoice records and the buyer's rating; a good score keeps it preferred, a middling one gets an improvement plan checked after 90 days, a poor one goes to the category manager to keep or exit.

  Scenario: A strong supplier stays preferred
    Given @stub service:erp.supplierMetrics with
      """javascript
      return {"onTime":98,"defectRate":0.5,"invoiceErrors":1};
      """
      And @stub service:erp.setStatus with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-performance-review as :c
      | supplier | "Boxco" |
      And user:tester @login with role of "Buyer"
      And @invoke element:Rate in :c
        | buyerRating | 5 |
    Then @check :c passed element:Preferred
      And @check :c passed element:Kept
      And @check :c passed element:Plan 0 times
      And @check :c data.score is 97
      And @check :c status is "end"

  Scenario: Middling, improves under a plan
    Given @stub service:erp.supplierMetrics with
      """javascript
      return {"onTime":85,"defectRate":3,"invoiceErrors":4};
      """
      And @stub service:erp.setStatus with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-performance-review as :c
      | supplier | "Deskco" |
      And user:tester @login with role of "Buyer"
      And @invoke element:Rate in :c
        | buyerRating | 3 |
      And @invoke element:Plan in :c
        | plan | "Weekly delivery call" |
      And @invoke element:PlanRuns in :c
      And @invoke element:Wait in :c
        | improved | true |
    Then @check :c passed element:Plan
      And @check :c passed element:PlanRuns
      And @check :c passed element:Kept
      And @check :c passed element:Preferred 0 times
      And @check :c data.score is 75
      And @check :c status is "end"

  Scenario: Middling, no better: kept under watch
    Given @stub service:erp.supplierMetrics with
      """javascript
      return {"onTime":85,"defectRate":3,"invoiceErrors":4};
      """
      And @stub service:erp.setStatus with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-performance-review as :c
      | supplier | "Servo" |
      And user:tester @login with role of "Buyer"
      And @invoke element:Rate in :c
        | buyerRating | 3 |
      And @invoke element:Plan in :c
        | plan | "Quality audit" |
      And @invoke element:PlanRuns in :c
      And @invoke element:Wait in :c
        | improved | false |
      And user:tester @login with role of "CategoryManager"
      And @invoke element:Category in :c
        | decision | "keep" |
    Then @check :c passed element:Watch
      And @check :c status is "end"

  Scenario: Poor: exited
    Given @stub service:erp.supplierMetrics with
      """javascript
      return {"onTime":50,"defectRate":8,"invoiceErrors":10};
      """
      And @stub service:erp.setStatus with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-performance-review as :c
      | supplier | "Slowco" |
      And user:tester @login with role of "Buyer"
      And @invoke element:Rate in :c
        | buyerRating | 1 |
      And user:tester @login with role of "CategoryManager"
      And @invoke element:Category in :c
        | decision | "exit" |
    Then @check :c passed element:Exited
      And @check :c passed element:Plan 0 times
      And @check :c status is "end"
