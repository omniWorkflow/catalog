Feature: Subscription Cancellation
  A subscriber cancels: one leaving over price after a year or more is offered a discount first; otherwise the subscription ends, the unused days are refunded, and the cancellation is confirmed.

  Scenario: A long-standing customer over price takes the offer
    Given @stub service:billing.applyDiscount with
      """javascript
      return {};
      """
      And @stub service:billing.cancelSubscription with
      """javascript
      return {};
      """
      And @stub service:payments.refund with
      """javascript
      return {};
      """
      And @stub service:crm.confirmCancellation with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:subscription-cancellation as :c
      | customer | "C-1" |
      | reason | "price" |
      | tenureMonths | 24 |
      | monthlyPrice | 30 |
      | daysLeft | 10 |
      And user:tester @login with role of "RetentionAgent"
      And @invoke element:Retention in :c
        | accepted | true |
    Then @check :c passed element:Discount
      And @check :c passed element:Retained
      And @check :c passed element:Cancel 0 times
      And @check :c status is "end"

  Scenario: Not using it: cancelled with a refund
    Given @stub service:billing.applyDiscount with
      """javascript
      return {};
      """
      And @stub service:billing.cancelSubscription with
      """javascript
      return {};
      """
      And @stub service:payments.refund with
      """javascript
      return {};
      """
      And @stub service:crm.confirmCancellation with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:subscription-cancellation as :c
      | customer | "C-2" |
      | reason | "not-using" |
      | tenureMonths | 3 |
      | monthlyPrice | 30 |
      | daysLeft | 15 |
    Then @check :c passed element:Refund
      And @check :c passed element:Cancelled
      And @check :c passed element:Retention 0 times
      And @check :c data.refund is 15
      And @check :c status is "end"

  Scenario: Offer refused, at the end of the period: nothing to refund
    Given @stub service:billing.applyDiscount with
      """javascript
      return {};
      """
      And @stub service:billing.cancelSubscription with
      """javascript
      return {};
      """
      And @stub service:payments.refund with
      """javascript
      return {};
      """
      And @stub service:crm.confirmCancellation with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:subscription-cancellation as :c
      | customer | "C-3" |
      | reason | "price" |
      | tenureMonths | 18 |
      | monthlyPrice | 30 |
      | daysLeft | 0 |
      And user:tester @login with role of "RetentionAgent"
      And @invoke element:Retention in :c
        | accepted | false |
    Then @check :c passed element:Cancelled
      And @check :c passed element:Refund 0 times
      And @check :c data.refund is 0
      And @check :c status is "end"
