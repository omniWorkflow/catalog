Feature: AI Refund Assistant
  An AI reads a refund request and proposes what to do and how much; it acts on its own only for small refunds it is sure of; anything over 100 or under 90% confidence waits for a supervisor, who approves, changes the amount, or refuses.

  Scenario: Small and sure: refunded by the AI
    Given @stub service:ai.proposeRefund with
      """javascript
      return {"amount":12,"confidence":0.97,"reason":"damaged"};
      """
      And @stub service:payments.refund with
      """javascript
      return {"refundId":"R-1"};
      """
      And @stub service:notify.customer with
      """javascript
      return {};
      """
      And @stub service:notify.refusal with
      """javascript
      return {};
      """
    When @start process:"AI Refund Assistant" as :c
      | customer | "ann" |
      | request | "Broken mug" |
    Then @check :c passed element:Refunded
      And @check :c passed element:Supervisor 0 times
      And @check :c status is "end"

  Scenario: Large: the supervisor lowers it
    Given @stub service:ai.proposeRefund with
      """javascript
      return {"amount":600,"confidence":0.95,"reason":"damaged"};
      """
      And @stub service:payments.refund with
      """javascript
      return {"refundId":"R-2"};
      """
      And @stub service:notify.customer with
      """javascript
      return {};
      """
      And @stub service:notify.refusal with
      """javascript
      return {};
      """
    When @start process:"AI Refund Assistant" as :c
      | customer | "bob" |
      | request | "Sofa stained" |
      And @invoke element:Supervisor in :c
        | decision | "approve" |
        | amount | 250 |
    Then @check :c passed element:Supervisor
      And @check :c passed element:Refunded
      And @check :c data.amount is 250
      And @check :c status is "end"

  Scenario: Unsure: the supervisor refuses
    Given @stub service:ai.proposeRefund with
      """javascript
      return {"amount":40,"confidence":0.5,"reason":"preference"};
      """
      And @stub service:payments.refund with
      """javascript
      return {};
      """
      And @stub service:notify.customer with
      """javascript
      return {};
      """
      And @stub service:notify.refusal with
      """javascript
      return {};
      """
    When @start process:"AI Refund Assistant" as :c
      | customer | "cy" |
      | request | "Didn't like it" |
      And @invoke element:Supervisor in :c
        | decision | "refuse" |
    Then @check :c passed element:Refused
      And @check :c passed element:Refund 0 times
      And @check :c status is "end"
