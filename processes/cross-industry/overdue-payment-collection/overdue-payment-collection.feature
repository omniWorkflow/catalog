Feature: Overdue Payment Collection
  An unpaid invoice past its due date gets a friendly reminder, then after ten days a firmer one with a late fee, then a call from a collector; a promise to pay is given 14 days; a dispute is passed to the account manager, who settles it with a credit note or, when it is not upheld, has the customer reminded again and the collection goes on; a customer who cannot be reached or breaks the promise goes to the collection agency.

  Scenario: Paid after the first reminder
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:overdue-payment-collection as :c
      | invoice | "I-1" |
      | customer | "Acme" |
      | amount | 500 |
      And user:tester @login with role of "CreditControl"
      And @invoke element:Wait in :c
        | paid | true |
    Then @check :c passed element:Settled
      And @check :c passed element:Call 0 times
      And @check :c data.stage is 1
      And @check :c data.amount is 500
      And @check :c status is "end"

  Scenario: Two reminders, a promise kept
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:overdue-payment-collection as :c
      | invoice | "I-2" |
      | customer | "Beta" |
      | amount | 500 |
      And @invoke element:TenDays in :c
      And @invoke element:TenDays in :c
      And user:tester @login with role of "Collector"
      And @invoke element:Call in :c
        | outcome | "promise" |
      And user:tester @login with role of "CreditControl"
      And @invoke element:Promise in :c
    Then @check :c passed element:Call
      And @check :c passed element:Promise
      And @check :c passed element:Settled
      And @check :c data.stage is 2
      And @check :c data.amount is 540
      And @check :c status is "end"

  Scenario: A promise broken: to the agency
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:overdue-payment-collection as :c
      | invoice | "I-3" |
      | customer | "Gamma" |
      | amount | 900 |
      And user:tester @login with role of "CreditControl"
      And @invoke element:Wait in :c
        | paid | false |
      And @invoke element:TenDays in :c
      And user:tester @login with role of "Collector"
      And @invoke element:Call in :c
        | outcome | "promise" |
      And @invoke element:Broken in :c
    Then @check :c passed element:Broken
      And @check :c passed element:Referred
      And @check :c status is "end"

  Scenario: Disputed and credited
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:overdue-payment-collection as :c
      | invoice | "I-4" |
      | customer | "Delta" |
      | amount | 300 |
      And @invoke element:TenDays in :c
      And @invoke element:TenDays in :c
      And user:tester @login with role of "Collector"
      And @invoke element:Call in :c
        | outcome | "dispute" |
      And user:tester @login with role of "AccountManager"
      And @invoke element:Dispute in :c
        | creditNote | true |
    Then @check :c passed element:Credited
      And @check :c status is "end"

  Scenario: Cannot be reached
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:overdue-payment-collection as :c
      | invoice | "I-5" |
      | customer | "Eps" |
      | amount | 300 |
      And @invoke element:TenDays in :c
      And @invoke element:TenDays in :c
      And user:tester @login with role of "Collector"
      And @invoke element:Call in :c
        | outcome | "no-contact" |
    Then @check :c passed element:Referred
      And @check :c passed element:Promise 0 times
      And @check :c status is "end"

  Scenario: Dispute not upheld: the customer is reminded again and the collection goes on
    Given @stub service:notify.paymentReminder with
      """javascript
      return {};
      """
      And @stub service:collections.refer with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:overdue-payment-collection as :c
      | invoice | "I-6" |
      | customer | "Zeta" |
      | amount | 300 |
      And @invoke element:TenDays in :c
      And @invoke element:TenDays in :c
      And user:tester @login with role of "Collector"
      And @invoke element:Call in :c
        | outcome | "dispute" |
      And user:tester @login with role of "AccountManager"
      And @invoke element:Dispute in :c
        | creditNote | false |
    Then @check :c passed element:Credited 0 times
      And @check :c passed element:Remind 3 times
    When @invoke element:TenDays in :c
      And user:tester @login with role of "Collector"
      And @invoke element:Call in :c
        | outcome | "no-contact" |
    Then @check :c passed element:Referred
      And @check :c passed element:Credited 0 times
      And @check :c data.amount is 340
      And @check :c status is "end"
