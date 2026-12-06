Feature: Refund Request
  A customer asks for money back: a risky request is reviewed for fraud, a large one needs a supervisor, and the refund goes back to the card or as store credit before the customer is told.

  Scenario: Low risk, small: back to the card
    Given @stub service:risk.scoreRefund with
      """javascript
      return {"riskScore":10};
      """
      And @stub service:payments.refundCard with
      """javascript
      return {"refundId":"RF-1"};
      """
      And @stub service:billing.storeCredit with
      """javascript
      return {};
      """
      And @stub service:crm.notifyCustomer with
      """javascript
      return {};
      """
    When @start process:"Refund Request" as :c
      | orderNumber | "SO-1" |
      | amount | 60 |
      | method | "card" |
    Then @check :c passed element:ToCard
      And @check :c passed element:Refunded
      And @check :c passed element:FraudReview 0 times
      And @check :c passed element:Supervisor 0 times
      And @check :c status is "end"

  Scenario: Risky but legitimate, large and approved: store credit
    Given @stub service:risk.scoreRefund with
      """javascript
      return {"riskScore":85};
      """
      And @stub service:payments.refundCard with
      """javascript
      return {};
      """
      And @stub service:billing.storeCredit with
      """javascript
      return {"refundId":"SC-2"};
      """
      And @stub service:crm.notifyCustomer with
      """javascript
      return {};
      """
    When @start process:"Refund Request" as :c
      | orderNumber | "SO-2" |
      | amount | 800 |
      | method | "store-credit" |
      And @invoke element:FraudReview in :c
        | legitimate | true |
      And @invoke element:Supervisor in :c
        | decision | "approve" |
    Then @check :c passed element:FraudReview
      And @check :c passed element:Supervisor
      And @check :c passed element:ToCredit
      And @check :c passed element:Refunded
      And @check :c status is "end"

  Scenario: Fraudulent: refused
    Given @stub service:risk.scoreRefund with
      """javascript
      return {"riskScore":95};
      """
      And @stub service:payments.refundCard with
      """javascript
      return {};
      """
      And @stub service:billing.storeCredit with
      """javascript
      return {};
      """
      And @stub service:crm.notifyCustomer with
      """javascript
      return {};
      """
    When @start process:"Refund Request" as :c
      | orderNumber | "SO-3" |
      | amount | 300 |
      | method | "card" |
      And @invoke element:FraudReview in :c
        | legitimate | false |
    Then @check :c passed element:Rejected
      And @check :c passed element:Tell 0 times
      And @check :c status is "end"

  Scenario: Large, the supervisor refuses
    Given @stub service:risk.scoreRefund with
      """javascript
      return {"riskScore":5};
      """
      And @stub service:payments.refundCard with
      """javascript
      return {};
      """
      And @stub service:billing.storeCredit with
      """javascript
      return {};
      """
      And @stub service:crm.notifyCustomer with
      """javascript
      return {};
      """
    When @start process:"Refund Request" as :c
      | orderNumber | "SO-4" |
      | amount | 2000 |
      | method | "card" |
      And @invoke element:Supervisor in :c
        | decision | "reject" |
    Then @check :c passed element:Rejected
      And @check :c status is "end"
