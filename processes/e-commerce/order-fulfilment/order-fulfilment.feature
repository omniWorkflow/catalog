Feature: Order Fulfilment
  A paid order is allocated to the nearest warehouse with stock (split into one shipment per warehouse when none has it all), picked, packed and handed to the carrier; a pick that finds an item missing or damaged goes back to allocation, and after the third failed pick the order is referred to customer service.

  Scenario: One warehouse, picked first time
    Given @stub service:wms.allocate with
      """javascript
      return {"warehouses":"MAN"};
      """
      And @stub service:wms.release with
      """javascript
      return {};
      """
      And @stub service:carrier.book with
      """javascript
      return {"trackingNumber":"TRK-1"};
      """
      And @stub service:notify.tracking with
      """javascript
      return {};
      """
      And @stub service:notify.customerService with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:order-fulfilment as :c
      | orderNumber | "SO-1" |
      | postcode | "M1" |
      And user:tester @login with role of "Picker"
      And @invoke element:Pick in :c
        | pickOk | true |
      And user:tester @login with role of "Packer"
      And @invoke element:Pack in :c
        | weightKg | 2 |
    Then @check :c passed element:Shipped
      And @check :c passed element:SplitShip 0 times
      And @check :c passed element:Release 0 times
      And @check :c data.trackingNumber is "TRK-1"
      And @check :c status is "end"

  Scenario: Split across two; a damaged item sends it back to allocation
    Given @stub service:wms.allocate with
      """javascript
      return {"warehouses":"BHM,LDS"};
      """
      And @stub service:wms.release with
      """javascript
      return {};
      """
      And @stub service:carrier.book with
      """javascript
      return {"trackingNumber":"TRK-2"};
      """
      And @stub service:notify.tracking with
      """javascript
      return {};
      """
      And @stub service:notify.customerService with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:order-fulfilment as :c
      | orderNumber | "SO-2" |
      | postcode | "B2" |
      And user:tester @login with role of "Picker"
      And @invoke element:Pick in :c
        | pickOk | false |
      And @invoke element:Pick in :c
        | pickOk | true |
      And user:tester @login with role of "Packer"
      And @invoke element:Pack in :c
        | weightKg | 9 |
    Then @check :c passed element:SplitShip
      And @check :c passed element:Release
      And @check :c passed element:Shipped
      And @check :c data.shipments is 2
      And @check :c status is "end"

  Scenario: Three failed picks: referred to customer service
    Given @stub service:wms.allocate with
      """javascript
      return {"warehouses":"MAN"};
      """
      And @stub service:wms.release with
      """javascript
      return {};
      """
      And @stub service:carrier.book with
      """javascript
      return {"trackingNumber":"TRK-3"};
      """
      And @stub service:notify.tracking with
      """javascript
      return {};
      """
      And @stub service:notify.customerService with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:order-fulfilment as :c
      | orderNumber | "SO-3" |
      | postcode | "M4" |
      And user:tester @login with role of "Picker"
      And @invoke element:Pick in :c
        | pickOk | false |
      And @invoke element:Pick in :c
        | pickOk | false |
      And @invoke element:Pick in :c
        | pickOk | false |
    Then @check :c passed element:Release 3 times
      And @check :c passed element:Allocate 3 times
      And @check :c passed element:Refer
      And @check :c passed element:Unfulfilled
      And @check :c passed element:Pack 0 times
      And @check :c status is "end"
