Feature: Online Checkout Payment
  A web checkout authorises the card, reserves the stock, then captures the money; each later failure undoes what went before: no stock voids the authorisation, a failed capture releases the stock and voids it, and the customer is told why.

  Scenario: Paid
    Given @stub service:psp.authorise with
      """javascript
      return {"authId":"A-1"};
      """
      And @stub service:notify.cardDeclined with
      """javascript
      return {};
      """
      And @stub service:inventory.reserveCart with
      """javascript
      return {"reservationId":"R-1"};
      """
      And @stub service:psp.capture with
      """javascript
      return {"paymentId":"P-1"};
      """
      And @stub service:inventory.release with
      """javascript
      return {};
      """
      And @stub service:psp.void with
      """javascript
      return {};
      """
      And @stub service:notify.checkoutFailed with
      """javascript
      return {};
      """
      And @stub service:notify.orderConfirmed with
      """javascript
      return {};
      """
    And user:tester @login
    When @start process:online-checkout-payment as :c
      | cart | "C-1" |
      | amount | 60 |
    Then @check :c passed element:Done
      And @check :c passed element:Void 0 times
      And @check :c data.paymentId is "P-1"
      And @check :c status is "end"

  Scenario: Card declined: nothing to undo
    Given @stub service:psp.authorise with
      """javascript
      return {"bpmnError":"CARD_DECLINED"};
      """
      And @stub service:notify.cardDeclined with
      """javascript
      return {};
      """
      And @stub service:inventory.reserveCart with
      """javascript
      return {};
      """
      And @stub service:psp.capture with
      """javascript
      return {};
      """
      And @stub service:inventory.release with
      """javascript
      return {};
      """
      And @stub service:psp.void with
      """javascript
      return {};
      """
      And @stub service:notify.checkoutFailed with
      """javascript
      return {};
      """
      And @stub service:notify.orderConfirmed with
      """javascript
      return {};
      """
    And user:tester @login
    When @start process:online-checkout-payment as :c
      | cart | "C-2" |
      | amount | 60 |
    Then @check :c passed element:Declined
      And @check :c passed element:NotPaid
      And @check :c passed element:Reserve 0 times
      And @check :c passed element:Void 0 times
      And @check :c status is "end"

  Scenario: Out of stock: the authorisation is voided
    Given @stub service:psp.authorise with
      """javascript
      return {"authId":"A-3"};
      """
      And @stub service:notify.cardDeclined with
      """javascript
      return {};
      """
      And @stub service:inventory.reserveCart with
      """javascript
      return {"bpmnError":"OUT_OF_STOCK"};
      """
      And @stub service:psp.capture with
      """javascript
      return {};
      """
      And @stub service:inventory.release with
      """javascript
      return {};
      """
      And @stub service:psp.void with
      """javascript
      return {};
      """
      And @stub service:notify.checkoutFailed with
      """javascript
      return {};
      """
      And @stub service:notify.orderConfirmed with
      """javascript
      return {};
      """
    And user:tester @login
    When @start process:online-checkout-payment as :c
      | cart | "C-3" |
      | amount | 60 |
    Then @check :c passed element:NoStock
      And @check :c passed element:Void
      And @check :c passed element:Undone
      And @check :c passed element:Release 0 times
      And @check :c passed element:Capture 0 times
      And @check :c status is "end"

  Scenario: Capture fails: stock released, authorisation voided
    Given @stub service:psp.authorise with
      """javascript
      return {"authId":"A-4"};
      """
      And @stub service:notify.cardDeclined with
      """javascript
      return {};
      """
      And @stub service:inventory.reserveCart with
      """javascript
      return {"reservationId":"R-4"};
      """
      And @stub service:psp.capture with
      """javascript
      return {"bpmnError":"CAPTURE_FAILED"};
      """
      And @stub service:inventory.release with
      """javascript
      return {};
      """
      And @stub service:psp.void with
      """javascript
      return {};
      """
      And @stub service:notify.checkoutFailed with
      """javascript
      return {};
      """
      And @stub service:notify.orderConfirmed with
      """javascript
      return {};
      """
    And user:tester @login
    When @start process:online-checkout-payment as :c
      | cart | "C-4" |
      | amount | 60 |
    Then @check :c passed element:CaptureFailed
      And @check :c passed element:Release
      And @check :c passed element:Void
      And @check :c passed element:Undone
      And @check :c passed element:Confirm 0 times
      And @check :c status is "end"
