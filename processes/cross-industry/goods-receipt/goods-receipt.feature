Feature: Goods Receipt
  A delivery is matched to its purchase order; quantities within 2% are accepted, larger differences go to the buyer; items needing inspection are sampled by quality before they are put away; a rejected lot is returned to the supplier.

  Scenario: Exact, no inspection
    Given @stub service:erp.poLine with
      """javascript
      return {"ordered":100,"inspect":false};
      """
      And @stub service:erp.returnToVendor with
      """javascript
      return {};
      """
      And @stub service:wms.putAway with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:goods-receipt as :c
      | poNumber | "PO-1" |
      | received | 100 |
    Then @check :c passed element:Stocked
      And @check :c passed element:Buyer 0 times
      And @check :c passed element:Sample 0 times
      And @check :c status is "end"

  Scenario: 1% short, inspected and fine
    Given @stub service:erp.poLine with
      """javascript
      return {"ordered":100,"inspect":true};
      """
      And @stub service:erp.returnToVendor with
      """javascript
      return {};
      """
      And @stub service:wms.putAway with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:goods-receipt as :c
      | poNumber | "PO-2" |
      | received | 99 |
      And user:tester @login with role of "Quality"
      And @invoke element:Sample in :c
        | lotOk | true |
    Then @check :c passed element:Sample
      And @check :c passed element:Stocked
      And @check :c data.diffPct is 1
      And @check :c status is "end"

  Scenario: 10% over, the buyer accepts; the lot fails
    Given @stub service:erp.poLine with
      """javascript
      return {"ordered":100,"inspect":true};
      """
      And @stub service:erp.returnToVendor with
      """javascript
      return {};
      """
      And @stub service:wms.putAway with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:goods-receipt as :c
      | poNumber | "PO-3" |
      | received | 110 |
      And user:tester @login with role of "Buyer"
      And @invoke element:Buyer in :c
        | acceptDiff | true |
      And user:tester @login with role of "Quality"
      And @invoke element:Sample in :c
        | lotOk | false |
    Then @check :c passed element:Buyer
      And @check :c passed element:Returned
      And @check :c passed element:PutAway 0 times
      And @check :c status is "end"

  Scenario: Half short: the buyer refuses
    Given @stub service:erp.poLine with
      """javascript
      return {"ordered":100,"inspect":false};
      """
      And @stub service:erp.returnToVendor with
      """javascript
      return {};
      """
      And @stub service:wms.putAway with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:goods-receipt as :c
      | poNumber | "PO-4" |
      | received | 50 |
      And user:tester @login with role of "Buyer"
      And @invoke element:Buyer in :c
        | acceptDiff | false |
    Then @check :c passed element:Returned
      And @check :c status is "end"
