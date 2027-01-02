Feature: Service Outage
  An outage is logged with a priority; a P1 pages the on-call engineer and opens a status page at once; first-line support has 30 minutes before it moves to second line; second line taking over two hours alerts the service manager; once restored the users confirm, and every P1 gets a post-incident review.

  Scenario: P3 fixed by first line
    Given @stub service:pager.majorIncident with
      """javascript
      return {};
      """
      And @stub service:notify.serviceManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:service-outage as :c
      | service | "Printing" |
      | priority | "P3" |
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:FirstLine in :c
        | restored | true |
      And @invoke element:Confirm in :c
        | confirmed | true |
    Then @check :c passed element:Closed
      And @check :c passed element:Page 0 times
      And @check :c passed element:SecondLine 0 times
      And @check :c passed element:Review 0 times
      And @check :c status is "end"

  Scenario: P1: paged, first line runs out of time, second line slow, reviewed
    Given @stub service:pager.majorIncident with
      """javascript
      return {};
      """
      And @stub service:notify.serviceManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:service-outage as :c
      | service | "Payments" |
      | priority | "P1" |
      And @invoke element:ThirtyMin in :c
      And @invoke element:TwoHours in :c
      And user:tester @login with role of "Engineering"
      And @invoke element:SecondLine in :c
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:Confirm in :c
        | confirmed | true |
      And user:tester @login with role of "Engineering"
      And @invoke element:Review in :c
        | actions | "Add failover" |
    Then @check :c passed element:Page
      And @check :c passed element:AlertManager
      And @check :c passed element:Alerted
      And @check :c passed element:Review
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: P2: first line cannot fix it; the users say it is still broken once
    Given @stub service:pager.majorIncident with
      """javascript
      return {};
      """
      And @stub service:notify.serviceManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:service-outage as :c
      | service | "Email" |
      | priority | "P2" |
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:FirstLine in :c
        | restored | false |
      And user:tester @login with role of "Engineering"
      And @invoke element:SecondLine in :c
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:Confirm in :c
        | confirmed | false |
      And user:tester @login with role of "Engineering"
      And @invoke element:SecondLine in :c
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:Confirm in :c
        | confirmed | true |
    Then @check :c passed element:SecondLine
      And @check :c passed element:Closed
      And @check :c passed element:Review 0 times
      And @check :c status is "end"
