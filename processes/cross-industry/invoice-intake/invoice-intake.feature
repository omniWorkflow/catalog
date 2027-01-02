Feature: Invoice Intake
  A supplier invoice arrives by email; its fields are read automatically, and a clerk confirms them when the reading is unsure; an invoice quoting a purchase order is matched to it (a mismatch goes to the buyer), one without is coded by the budget holder; then it is posted for payment.

  Scenario: Read cleanly and matched
    Given @stub service:capture.readInvoice with
      """javascript
      return {"supplier":"Boxco","total":1200,"poNumber":"PO-1","confidence":0.98};
      """
      And @stub service:erp.matchInvoice with
      """javascript
      return {"matched":true};
      """
      And @stub service:notify.supplierDispute with
      """javascript
      return {};
      """
      And @stub service:erp.postInvoice with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:invoice-intake as :c
      | file | "inv1.pdf" |
    Then @check :c passed element:Posted
      And @check :c passed element:Confirm 0 times
      And @check :c passed element:Buyer 0 times
      And @check :c passed element:Code 0 times
      And @check :c status is "end"

  Scenario: Unsure reading confirmed; no PO, coded
    Given @stub service:capture.readInvoice with
      """javascript
      return {"supplier":"Cafe","total":80,"poNumber":"","confidence":0.6};
      """
      And @stub service:erp.matchInvoice with
      """javascript
      return {};
      """
      And @stub service:notify.supplierDispute with
      """javascript
      return {};
      """
      And @stub service:erp.postInvoice with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:invoice-intake as :c
      | file | "inv2.pdf" |
      And user:tester @login with role of "PayablesClerk"
      And @invoke element:Confirm in :c
        | total | 85 |
        | poNumber | "" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:Code in :c
        | costCentre | "CC9" |
    Then @check :c passed element:Confirm
      And @check :c passed element:Code
      And @check :c passed element:Posted
      And @check :c data.total is 85
      And @check :c status is "end"

  Scenario: Mismatch accepted by the buyer
    Given @stub service:capture.readInvoice with
      """javascript
      return {"supplier":"Servo","total":1010,"poNumber":"PO-3","confidence":0.95};
      """
      And @stub service:erp.matchInvoice with
      """javascript
      return {"matched":false};
      """
      And @stub service:notify.supplierDispute with
      """javascript
      return {};
      """
      And @stub service:erp.postInvoice with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:invoice-intake as :c
      | file | "inv3.pdf" |
      And user:tester @login with role of "Buyer"
      And @invoke element:Buyer in :c
        | resolution | "accept" |
    Then @check :c passed element:Buyer
      And @check :c passed element:Posted
      And @check :c status is "end"

  Scenario: Mismatch disputed
    Given @stub service:capture.readInvoice with
      """javascript
      return {"supplier":"Shady","total":9000,"poNumber":"PO-4","confidence":0.95};
      """
      And @stub service:erp.matchInvoice with
      """javascript
      return {"matched":false};
      """
      And @stub service:notify.supplierDispute with
      """javascript
      return {};
      """
      And @stub service:erp.postInvoice with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:invoice-intake as :c
      | file | "inv4.pdf" |
      And user:tester @login with role of "Buyer"
      And @invoke element:Buyer in :c
        | resolution | "dispute" |
    Then @check :c passed element:Disputed
      And @check :c passed element:Post 0 times
      And @check :c status is "end"

  Scenario: The reading returns no PO at all: the budget holder codes it
    Given @stub service:capture.readInvoice with
      """javascript
      return {"supplier":"Print Ltd","total":240,"confidence":0.96};
      """
      And @stub service:erp.matchInvoice with
      """javascript
      return {"matched":true};
      """
      And @stub service:notify.supplierDispute with
      """javascript
      return {};
      """
      And @stub service:erp.postInvoice with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:invoice-intake as :c
      | file | "inv5.pdf" |
    Then @check :c passed element:Match 0 times
    And user:tester @login with role of "BudgetHolder"
    When @invoke element:Code in :c
        | costCentre | "CC2" |
    Then @check :c passed element:Code
      And @check :c passed element:Posted
      And @check :c status is "end"
