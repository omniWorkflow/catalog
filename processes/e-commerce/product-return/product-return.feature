Feature: Product Return
  A customer returns a product: faulty or wrong items are always taken back, a change of mind within 30 days; a label is sent, the parcel is expected within 21 days (or the return expires and the customer is told), inspected, restocked or written off, and the customer refunded.

  Scenario: Changed mind in time: restocked and refunded
    Given @stub service:crm.declineReturn with
      """javascript
      return {};
      """
      And @stub service:logistics.returnLabel with
      """javascript
      return {"labelId":"L-1"};
      """
      And @stub service:inventory.restock with
      """javascript
      return {};
      """
      And @stub service:inventory.writeOff with
      """javascript
      return {};
      """
      And @stub service:payments.refund with
      """javascript
      return {"refundId":"R-1"};
      """
      And @stub service:crm.tellReturnExpired with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:product-return as :c
      | orderNumber | "SO-1" |
      | reason | "changed-mind" |
      | daysSincePurchase | 10 |
      | price | 80 |
      And user:tester @login with role of "Warehouse"
      And @invoke element:AwaitParcel in :c
      And @invoke element:Inspect in :c
        | condition | "resellable" |
    Then @check :c passed element:Restock
      And @check :c passed element:Refunded
      And @check :c passed element:WriteOff 0 times
      And @check :c data.refundId is "R-1"
      And @check :c status is "end"

  Scenario: Faulty after 90 days: still taken back, written off
    Given @stub service:crm.declineReturn with
      """javascript
      return {};
      """
      And @stub service:logistics.returnLabel with
      """javascript
      return {"labelId":"L-2"};
      """
      And @stub service:inventory.restock with
      """javascript
      return {};
      """
      And @stub service:inventory.writeOff with
      """javascript
      return {};
      """
      And @stub service:payments.refund with
      """javascript
      return {"refundId":"R-2"};
      """
      And @stub service:crm.tellReturnExpired with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:product-return as :c
      | orderNumber | "SO-2" |
      | reason | "faulty" |
      | daysSincePurchase | 90 |
      | price | 120 |
      And user:tester @login with role of "Warehouse"
      And @invoke element:AwaitParcel in :c
      And @invoke element:Inspect in :c
        | condition | "damaged" |
    Then @check :c passed element:WriteOff
      And @check :c passed element:Refunded
      And @check :c status is "end"

  Scenario: Changed mind too late: declined
    Given @stub service:crm.declineReturn with
      """javascript
      return {};
      """
      And @stub service:logistics.returnLabel with
      """javascript
      return {};
      """
      And @stub service:inventory.restock with
      """javascript
      return {};
      """
      And @stub service:inventory.writeOff with
      """javascript
      return {};
      """
      And @stub service:payments.refund with
      """javascript
      return {};
      """
      And @stub service:crm.tellReturnExpired with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:product-return as :c
      | orderNumber | "SO-3" |
      | reason | "changed-mind" |
      | daysSincePurchase | 45 |
      | price | 30 |
    Then @check :c passed element:Declined
      And @check :c passed element:Label 0 times
      And @check :c status is "end"

  Scenario: The parcel never comes: the return expires and the customer is told
    Given @stub service:crm.declineReturn with
      """javascript
      return {};
      """
      And @stub service:logistics.returnLabel with
      """javascript
      return {"labelId":"L-4"};
      """
      And @stub service:inventory.restock with
      """javascript
      return {};
      """
      And @stub service:inventory.writeOff with
      """javascript
      return {};
      """
      And @stub service:payments.refund with
      """javascript
      return {};
      """
      And @stub service:crm.tellReturnExpired with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:product-return as :c
      | orderNumber | "SO-4" |
      | reason | "wrong-item" |
      | daysSincePurchase | 3 |
      | price | 60 |
      And @invoke element:Expired in :c
    Then @check :c passed element:TellExpired
      And @check :c passed element:ReturnExpired
      And @check :c passed element:Refund 0 times
      And @check :c status is "end"
