Feature: Subscription Renewal
  Sixty days before a subscription renews, its health is scored from usage and support history; a healthy one renews automatically with notice, an at-risk one goes to its account manager for a renewal call, which renews (maybe at a new price) or records the churn.

  Scenario: Healthy: renews automatically
    Given @stub service:saas.health with
      """javascript
      return {"activeUsersPct":85,"openTickets":1};
      """
      And @stub service:notify.renewalNotice with
      """javascript
      return {};
      """
      And @stub service:billing.renew with
      """javascript
      return {};
      """
      And @stub service:crm.recordChurn with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:subscription-renewal as :c
      | account | "A-1" |
      | price | 1200 |
    Then @check :c passed element:Notice
      And @check :c passed element:Renewed
      And @check :c passed element:Call 0 times
      And @check :c data.health is 75
      And @check :c status is "end"

  Scenario: At risk: renewed at a lower price
    Given @stub service:saas.health with
      """javascript
      return {"activeUsersPct":40,"openTickets":3};
      """
      And @stub service:notify.renewalNotice with
      """javascript
      return {};
      """
      And @stub service:billing.renew with
      """javascript
      return {};
      """
      And @stub service:crm.recordChurn with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:subscription-renewal as :c
      | account | "A-2" |
      | price | 1200 |
      And user:tester @login with role of "AccountManager"
      And @invoke element:Call in :c
        | outcome | "renew" |
        | price | 1000 |
    Then @check :c passed element:Call
      And @check :c passed element:Renewed
      And @check :c passed element:Notice 0 times
      And @check :c data.price is 1000
      And @check :c status is "end"

  Scenario: At risk: churns
    Given @stub service:saas.health with
      """javascript
      return {"activeUsersPct":10,"openTickets":0};
      """
      And @stub service:notify.renewalNotice with
      """javascript
      return {};
      """
      And @stub service:billing.renew with
      """javascript
      return {};
      """
      And @stub service:crm.recordChurn with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:subscription-renewal as :c
      | account | "A-3" |
      | price | 600 |
      And user:tester @login with role of "AccountManager"
      And @invoke element:Call in :c
        | outcome | "churn" |
    Then @check :c passed element:Churned
      And @check :c status is "end"
