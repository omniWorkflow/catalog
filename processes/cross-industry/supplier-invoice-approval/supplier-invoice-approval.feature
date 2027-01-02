Feature: Supplier Invoice Approval
  A supplier invoice checked before it is paid: duplicates are stopped, invoices within 2% of their order and no more than 10,000 are approved automatically, the rest go to the budget holder (the finance manager when the holder has not decided in five days), and those over 10,000 to the finance director as well.

  Scenario: Matches its order: scheduled without anyone
    Given @stub service:ap.findInvoice with
      """javascript
      return {"duplicate":false};
      """
      And @stub service:ap.notifySupplier with
      """javascript
      return {};
      """
      And @stub service:procurement.orderAmount with
      """javascript
      return {"orderAmount":1000};
      """
      And @stub service:ap.schedulePayment with
      """javascript
      return {"payDate":"2026-12-31"};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-invoice-approval as :c
      | supplier | "Acme" |
      | invoiceNumber | "A-1" |
      | amount | 1010 |
      | orderNumber | "PO-7" |
    Then @check :c passed element:Scheduled
      And @check :c passed element:HolderApproves 0 times
      And @check :c data.withinTolerance is true
      And @check :c data.payDate is "2026-12-31"
      And @check :c status is "end"

  Scenario: A duplicate is rejected
    Given @stub service:ap.findInvoice with
      """javascript
      return {"duplicate":true};
      """
      And @stub service:ap.notifySupplier with
      """javascript
      return {};
      """
      And @stub service:procurement.orderAmount with
      """javascript
      return {};
      """
      And @stub service:ap.schedulePayment with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-invoice-approval as :c
      | supplier | "Acme" |
      | invoiceNumber | "A-1" |
      | amount | 1010 |
      | orderNumber | "PO-7" |
    Then @check :c passed element:RejectDuplicate
      And @check :c passed element:Duplicate
      And @check :c passed element:OrderAmount 0 times
      And @check :c status is "end"

  Scenario: Off its order, large: holder and director approve
    Given @stub service:ap.findInvoice with
      """javascript
      return {"duplicate":false};
      """
      And @stub service:ap.notifySupplier with
      """javascript
      return {};
      """
      And @stub service:procurement.orderAmount with
      """javascript
      return {"orderAmount":20000};
      """
      And @stub service:ap.schedulePayment with
      """javascript
      return {"payDate":"2027-01-15"};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-invoice-approval as :c
      | supplier | "Build Co" |
      | invoiceNumber | "B-9" |
      | amount | 25000 |
      | orderNumber | "PO-8" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:HolderApproves in :c
        | holderDecision | "approve" |
      And user:tester @login with role of "FinanceDirector"
      And @invoke element:DirectorApproves in :c
        | directorDecision | "approve" |
    Then @check :c passed element:DirectorApproves
      And @check :c passed element:Scheduled
      And @check :c status is "end"

  Scenario: The holder does not answer: the finance manager disputes it
    Given @stub service:ap.findInvoice with
      """javascript
      return {"duplicate":false};
      """
      And @stub service:ap.notifySupplier with
      """javascript
      return {};
      """
      And @stub service:procurement.orderAmount with
      """javascript
      return {"orderAmount":2000};
      """
      And @stub service:ap.schedulePayment with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-invoice-approval as :c
      | supplier | "Build Co" |
      | invoiceNumber | "B-10" |
      | amount | 3000 |
      | orderNumber | "PO-9" |
      And @invoke element:Escalate in :c
      And user:tester @login with role of "FinanceManager"
      And @invoke element:ManagerApproves in :c
        | holderDecision | "dispute" |
    Then @check :c passed element:ManagerApproves
      And @check :c passed element:Dispute
      And @check :c passed element:Disputed
      And @check :c status is "end"

  Scenario: Approved by the holder, small: scheduled; the director disputes a large one
    Given @stub service:ap.findInvoice with
      """javascript
      return {"duplicate":false};
      """
      And @stub service:ap.notifySupplier with
      """javascript
      return {};
      """
      And @stub service:procurement.orderAmount with
      """javascript
      return {"orderAmount":9000};
      """
      And @stub service:ap.schedulePayment with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-invoice-approval as :c
      | supplier | "Paper Ltd" |
      | invoiceNumber | "P-3" |
      | amount | 12000 |
      | orderNumber | "PO-10" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:HolderApproves in :c
        | holderDecision | "approve" |
      And user:tester @login with role of "FinanceDirector"
      And @invoke element:DirectorApproves in :c
        | directorDecision | "dispute" |
    Then @check :c passed element:Disputed
      And @check :c passed element:Schedule 0 times
      And @check :c status is "end"

  Scenario: Off its order but small: the holder approves, scheduled
    Given @stub service:ap.findInvoice with
      """javascript
      return {"duplicate":false};
      """
      And @stub service:ap.notifySupplier with
      """javascript
      return {};
      """
      And @stub service:procurement.orderAmount with
      """javascript
      return {"orderAmount":500};
      """
      And @stub service:ap.schedulePayment with
      """javascript
      return {"payDate":"2027-01-02"};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-invoice-approval as :c
      | supplier | "Paper Ltd" |
      | invoiceNumber | "P-4" |
      | amount | 600 |
      | orderNumber | "PO-11" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:HolderApproves in :c
        | holderDecision | "approve" |
    Then @check :c passed element:Scheduled
      And @check :c passed element:DirectorApproves 0 times
      And @check :c status is "end"

  Scenario: Matches its order but over 10,000: the holder and the director approve
    Given @stub service:ap.findInvoice with
      """javascript
      return {"duplicate":false};
      """
      And @stub service:ap.notifySupplier with
      """javascript
      return {};
      """
      And @stub service:procurement.orderAmount with
      """javascript
      return {"orderAmount":20000};
      """
      And @stub service:ap.schedulePayment with
      """javascript
      return {"payDate":"2027-01-20"};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-invoice-approval as :c
      | supplier | "Build Co" |
      | invoiceNumber | "B-12" |
      | amount | 20100 |
      | orderNumber | "PO-9" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:HolderApproves in :c
        | holderDecision | "approve" |
      And user:tester @login with role of "FinanceDirector"
      And @invoke element:DirectorApproves in :c
        | directorDecision | "approve" |
    Then @check :c data.withinTolerance is true
      And @check :c passed element:HolderApproves
      And @check :c passed element:DirectorApproves
      And @check :c passed element:Scheduled
      And @check :c status is "end"
