Feature: Sales Order
  An order is checked against the customer's credit (an order beyond the limit is held for credit control or prepayment), stock is reserved (a shortfall is backordered with the customer's consent), then invoiced and released to the warehouse.

  Scenario: Within credit, in stock
    Given @stub service:finance.creditAvailable with
      """javascript
      return {"available":5000};
      """
      And @stub service:inventory.reserve with
      """javascript
      return {"shortfall":0};
      """
      And @stub service:finance.invoice with
      """javascript
      return {"invoiceNumber":"I-1"};
      """
      And @stub service:warehouse.release with
      """javascript
      return {};
      """
    When @start process:"Sales Order" as :c
      | customer | "Acme" |
      | amount | 500 |
    Then @check :c passed element:Released
      And @check :c passed element:Control 0 times
      And @check :c passed element:Consent 0 times
      And @check :c status is "end"

  Scenario: Over the limit, prepaid; short, backordered
    Given @stub service:finance.creditAvailable with
      """javascript
      return {"available":1000};
      """
      And @stub service:inventory.reserve with
      """javascript
      return {"shortfall":3};
      """
      And @stub service:finance.invoice with
      """javascript
      return {"invoiceNumber":"I-2"};
      """
      And @stub service:warehouse.release with
      """javascript
      return {};
      """
    When @start process:"Sales Order" as :c
      | customer | "Beta" |
      | amount | 9000 |
      And @invoke element:Control in :c
        | decision | "prepay" |
      And @invoke element:Prepay in :c
        | paid | true |
      And @invoke element:Consent in :c
        | agree | true |
    Then @check :c passed element:Prepay
      And @check :c passed element:Consent
      And @check :c passed element:Released
      And @check :c status is "end"

  Scenario: Over the limit, released by credit control; short, the customer cancels
    Given @stub service:finance.creditAvailable with
      """javascript
      return {"available":8000};
      """
      And @stub service:inventory.reserve with
      """javascript
      return {"shortfall":2};
      """
      And @stub service:finance.invoice with
      """javascript
      return {};
      """
      And @stub service:warehouse.release with
      """javascript
      return {};
      """
    When @start process:"Sales Order" as :c
      | customer | "Gamma" |
      | amount | 9000 |
      And @invoke element:Control in :c
        | decision | "release" |
      And @invoke element:Consent in :c
        | agree | false |
    Then @check :c passed element:Cancelled
      And @check :c passed element:Invoice 0 times
      And @check :c status is "end"

  Scenario: Prepayment never comes
    Given @stub service:finance.creditAvailable with
      """javascript
      return {"available":0};
      """
      And @stub service:inventory.reserve with
      """javascript
      return {};
      """
      And @stub service:finance.invoice with
      """javascript
      return {};
      """
      And @stub service:warehouse.release with
      """javascript
      return {};
      """
    When @start process:"Sales Order" as :c
      | customer | "Delta" |
      | amount | 9000 |
      And @invoke element:Control in :c
        | decision | "prepay" |
      And @invoke element:Unpaid in :c
    Then @check :c passed element:Cancelled
      And @check :c status is "end"

  Scenario: Credit control cancels
    Given @stub service:finance.creditAvailable with
      """javascript
      return {"available":0};
      """
      And @stub service:inventory.reserve with
      """javascript
      return {};
      """
      And @stub service:finance.invoice with
      """javascript
      return {};
      """
      And @stub service:warehouse.release with
      """javascript
      return {};
      """
    When @start process:"Sales Order" as :c
      | customer | "Eps" |
      | amount | 9000 |
      And @invoke element:Control in :c
        | decision | "cancel" |
    Then @check :c passed element:Cancelled
      And @check :c passed element:Reserve 0 times
      And @check :c status is "end"
