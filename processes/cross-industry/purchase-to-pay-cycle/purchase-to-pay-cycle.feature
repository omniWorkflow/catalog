Feature: Purchase-to-Pay Cycle
  From a request to buy, through budget, ordering and receipt, to paying the supplier: spend within budget goes straight to an order, the rest needs its budget owner; goods received are matched to what was ordered before anyone is paid, and never for more than was ordered; a declined requester is told, and a cancelled order is cancelled with the supplier.

  Scenario: Within budget, all of it arrives: paid
    Given @stub service:finance.checkBudget with
      """javascript
      return {"available":5000};
      """
      And @stub service:procurement.raiseOrder with
      """javascript
      return {"orderNumber":"PO-1"};
      """
      And @stub service:procurement.chaseSupplier with
      """javascript
      return {};
      """
      And @stub service:finance.paySupplier with
      """javascript
      return {"paymentId":"PAY-1"};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
      And @stub service:procurement.cancelOrder with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-to-pay-cycle as :c
      | item | "Laptop" |
      | quantity | 2 |
      | unitPrice | 900 |
      | costCentre | "IT" |
      And user:tester @login with role of "Warehouse"
      And @invoke element:ReceiveGoods in :c
        | receivedQuantity | 2 |
    Then @check :c passed element:Paid
      And @check :c passed element:ApproveSpend 0 times
      And @check :c data.total is 1800
      And @check :c data.paymentId is "PAY-1"
      And @check :c status is "end"

  Scenario: Over budget, approved; part arrives and is paid for
    Given @stub service:finance.checkBudget with
      """javascript
      return {"available":1000};
      """
      And @stub service:procurement.raiseOrder with
      """javascript
      return {"orderNumber":"PO-2"};
      """
      And @stub service:procurement.chaseSupplier with
      """javascript
      return {};
      """
      And @stub service:finance.paySupplier with
      """javascript
      return {"paymentId":"PAY-2"};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
      And @stub service:procurement.cancelOrder with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-to-pay-cycle as :c
      | item | "Chairs" |
      | quantity | 10 |
      | unitPrice | 150 |
      | costCentre | "Ops" |
      And user:tester @login with role of "BudgetOwner"
      And @invoke element:ApproveSpend in :c
        | decision | "approve" |
      And user:tester @login with role of "Warehouse"
      And @invoke element:ReceiveGoods in :c
        | receivedQuantity | 8 |
      And user:tester @login with role of "AccountsPayable"
      And @invoke element:Resolve in :c
        | resolution | "pay-for-received" |
    Then @check :c passed element:ApproveSpend
      And @check :c passed element:Resolve
      And @check :c passed element:Reprice
      And @check :c passed element:Paid
      And @check :c data.total is 1200
      And @check :c status is "end"

  Scenario: Over budget, the owner declines
    Given @stub service:finance.checkBudget with
      """javascript
      return {"available":500};
      """
      And @stub service:procurement.raiseOrder with
      """javascript
      return {};
      """
      And @stub service:procurement.chaseSupplier with
      """javascript
      return {};
      """
      And @stub service:finance.paySupplier with
      """javascript
      return {};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
      And @stub service:procurement.cancelOrder with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-to-pay-cycle as :c
      | item | "Server" |
      | quantity | 1 |
      | unitPrice | 20000 |
      | costCentre | "IT" |
      And user:tester @login with role of "BudgetOwner"
      And @invoke element:ApproveSpend in :c
        | decision | "reject" |
    Then @check :c passed element:TellRequester
      And @check :c passed element:Declined
      And @check :c passed element:RaiseOrder 0 times
      And @check :c status is "end"

  Scenario: Late delivery is chased; a short delivery cancels the order
    Given @stub service:finance.checkBudget with
      """javascript
      return {"available":5000};
      """
      And @stub service:procurement.raiseOrder with
      """javascript
      return {"orderNumber":"PO-3"};
      """
      And @stub service:procurement.chaseSupplier with
      """javascript
      return {};
      """
      And @stub service:finance.paySupplier with
      """javascript
      return {};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
      And @stub service:procurement.cancelOrder with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-to-pay-cycle as :c
      | item | "Paper" |
      | quantity | 50 |
      | unitPrice | 5 |
      | costCentre | "Admin" |
      And @invoke element:Chase in :c
      And user:tester @login with role of "Warehouse"
      And @invoke element:ReceiveGoods in :c
        | receivedQuantity | 20 |
      And user:tester @login with role of "AccountsPayable"
      And @invoke element:Resolve in :c
        | resolution | "cancel-order" |
    Then @check :c passed element:ChaseSupplier
      And @check :c passed element:Chased
      And @check :c passed element:CancelOrder
      And @check :c passed element:Cancelled
      And @check :c passed element:PaySupplier 0 times
      And @check :c status is "end"

  Scenario: More arrives than was ordered: only what was ordered is paid for
    Given @stub service:finance.checkBudget with
      """javascript
      return {"available":5000};
      """
      And @stub service:procurement.raiseOrder with
      """javascript
      return {"orderNumber":"PO-1"};
      """
      And @stub service:procurement.chaseSupplier with
      """javascript
      return {};
      """
      And @stub service:finance.paySupplier with
      """javascript
      return {"paymentId":"PAY-1"};
      """
      And @stub service:notify.requester with
      """javascript
      return {};
      """
      And @stub service:procurement.cancelOrder with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:purchase-to-pay-cycle as :c
      | item | "Chairs" |
      | quantity | 10 |
      | unitPrice | 150 |
      | costCentre | "Ops" |
      And user:tester @login with role of "Warehouse"
      And @invoke element:ReceiveGoods in :c
        | receivedQuantity | 12 |
      And user:tester @login with role of "AccountsPayable"
      And @invoke element:Resolve in :c
        | resolution | "pay-for-received" |
    Then @check :c passed element:Reprice
      And @check :c passed element:Paid
      And @check :c data.total is 1500
      And @check :c status is "end"
