Feature: Purchase Order Approval
  A purchase order is approved by spend band: under 1,000 automatically, up to 25,000 by the budget holder, above that by the budget holder and then the CFO; any approver can send it back for changes; an approved order goes to the supplier; the requester is told of a rejection.

  Scenario: Small: approved automatically
    Given @stub service:erp.sendPo with
      """javascript
      return {"poNumber":"PO-1"};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-order-approval as :c
      | supplier | "Paperco" |
      | amount | 300 |
      | costCentre | "CC1" |
    Then @check :c passed element:Sent
      And @check :c passed element:Holder 0 times
      And @check :c data.band is "auto"
      And @check :c status is "end"

  Scenario: Mid: the holder approves
    Given @stub service:erp.sendPo with
      """javascript
      return {"poNumber":"PO-2"};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-order-approval as :c
      | supplier | "Deskco" |
      | amount | 8000 |
      | costCentre | "CC2" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:Holder in :c
        | decision | "approve" |
    Then @check :c passed element:Holder
      And @check :c passed element:Sent
      And @check :c passed element:Cfo 0 times
      And @check :c status is "end"

  Scenario: Large: the CFO asks for a smaller order, which the holder then approves alone
    Given @stub service:erp.sendPo with
      """javascript
      return {"poNumber":"PO-3"};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-order-approval as :c
      | supplier | "Servo" |
      | amount | 60000 |
      | costCentre | "CC3" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:Holder in :c
        | decision | "approve" |
      And user:tester @login with role of "CFO"
      And @invoke element:Cfo in :c
        | decision | "change" |
      And user:tester @login with role of "Requester"
      And @invoke element:Change in :c
        | amount | 20000 |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:Holder in :c
        | decision | "approve" |
    Then @check :c passed element:Cfo
      And @check :c passed element:Change
      And @check :c passed element:Sent
      And @check :c data.band is "holder"
      And @check :c status is "end"

  Scenario: Large: the CFO approves
    Given @stub service:erp.sendPo with
      """javascript
      return {"poNumber":"PO-6"};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-order-approval as :c
      | supplier | "Servo" |
      | amount | 40000 |
      | costCentre | "CC6" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:Holder in :c
        | decision | "approve" |
      And user:tester @login with role of "CFO"
      And @invoke element:Cfo in :c
        | decision | "approve" |
    Then @check :c passed element:Cfo
      And @check :c passed element:Sent
      And @check :c status is "end"

  Scenario: The holder sends it back, then rejects it
    Given @stub service:erp.sendPo with
      """javascript
      return {};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-order-approval as :c
      | supplier | "X" |
      | amount | 5000 |
      | costCentre | "CC4" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:Holder in :c
        | decision | "change" |
      And user:tester @login with role of "Requester"
      And @invoke element:Change in :c
        | amount | 4000 |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:Holder in :c
        | decision | "reject" |
    Then @check :c passed element:TellRequester
      And @check :c passed element:Rejected
      And @check :c passed element:Send 0 times
      And @check :c status is "end"

  Scenario: Large: the CFO rejects
    Given @stub service:erp.sendPo with
      """javascript
      return {};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-order-approval as :c
      | supplier | "Y" |
      | amount | 90000 |
      | costCentre | "CC5" |
      And user:tester @login with role of "BudgetHolder"
      And @invoke element:Holder in :c
        | decision | "approve" |
      And user:tester @login with role of "CFO"
      And @invoke element:Cfo in :c
        | decision | "reject" |
    Then @check :c passed element:TellRequester
      And @check :c passed element:Rejected
      And @check :c status is "end"
