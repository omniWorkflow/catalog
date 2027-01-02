Feature: Equipment Request
  An employee asks for a laptop, monitor or phone: one in stock is issued from stock, otherwise bought (a manager approves anything over 1,500); it is set up, delivered, and recorded against the employee.

  Scenario: From stock
    Given @stub service:assets.checkStock with
      """javascript
      return {"inStock":true,"price":250};
      """
      And @stub service:procurement.order with
      """javascript
      return {};
      """
      And @stub service:assets.assign with
      """javascript
      return {};
      """
      And @stub service:assets.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:equipment-request as :c
      | employee | "ann" |
      | item | "monitor" |
      And user:tester @login with role of "ITSupport"
      And @invoke element:Setup in :c
        | assetTag | "A-100" |
    Then @check :c passed element:Delivered
      And @check :c passed element:Buy 0 times
      And @check :c status is "end"

  Scenario: A cheap phone, bought without approval
    Given @stub service:assets.checkStock with
      """javascript
      return {"inStock":false,"price":600};
      """
      And @stub service:procurement.order with
      """javascript
      return {"orderNumber":"PO-1"};
      """
      And @stub service:assets.assign with
      """javascript
      return {};
      """
      And @stub service:assets.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:equipment-request as :c
      | employee | "bob" |
      | item | "phone" |
      And user:tester @login with role of "ITSupport"
      And @invoke element:Arrive in :c
      And @invoke element:Setup in :c
        | assetTag | "P-7" |
    Then @check :c passed element:Buy
      And @check :c passed element:Delivered
      And @check :c passed element:Manager 0 times
      And @check :c status is "end"

  Scenario: An expensive laptop, approved
    Given @stub service:assets.checkStock with
      """javascript
      return {"inStock":false,"price":2400};
      """
      And @stub service:procurement.order with
      """javascript
      return {"orderNumber":"PO-2"};
      """
      And @stub service:assets.assign with
      """javascript
      return {};
      """
      And @stub service:assets.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:equipment-request as :c
      | employee | "cy" |
      | item | "laptop" |
      And user:tester @login with role of "Manager"
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "ITSupport"
      And @invoke element:Arrive in :c
      And @invoke element:Setup in :c
        | assetTag | "L-9" |
    Then @check :c passed element:Manager
      And @check :c passed element:Delivered
      And @check :c status is "end"

  Scenario: An expensive laptop, declined
    Given @stub service:assets.checkStock with
      """javascript
      return {"inStock":false,"price":2400};
      """
      And @stub service:procurement.order with
      """javascript
      return {};
      """
      And @stub service:assets.assign with
      """javascript
      return {};
      """
      And @stub service:assets.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:equipment-request as :c
      | employee | "di" |
      | item | "laptop" |
      And user:tester @login with role of "Manager"
      And @invoke element:Manager in :c
        | decision | "reject" |
    Then @check :c passed element:TellDeclined
      And @check :c passed element:Declined
      And @check :c passed element:Buy 0 times
      And @check :c status is "end"

  Scenario: Stock check returns no price: the manager approves before anything is bought
    Given @stub service:assets.checkStock with
      """javascript
      return {"inStock":false};
      """
      And @stub service:procurement.order with
      """javascript
      return {"orderNumber":"PO-3"};
      """
      And @stub service:assets.assign with
      """javascript
      return {};
      """
      And @stub service:assets.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:equipment-request as :c
      | employee | "ed" |
      | item | "laptop" |
    Then @check :c passed element:Buy 0 times
    And user:tester @login with role of "Manager"
    When @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "ITSupport"
      And @invoke element:Arrive in :c
      And @invoke element:Setup in :c
        | assetTag | "L-10" |
    Then @check :c passed element:Manager
      And @check :c passed element:Buy
      And @check :c passed element:Delivered
      And @check :c status is "end"
