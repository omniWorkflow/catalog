Feature: Monthly Report Distribution
  At month end the figures are collected from each source; sources still missing are waited for one day, then the report is built marked partial; a partial report needs the controller's approval before it is sent to the distribution list.

  Scenario: Everything in: sent
    Given @stub service:bi.collect with
      """javascript
      return {"missingSources":0};
      """
      And @stub service:bi.buildReport with
      """javascript
      return {"reportUrl":"r/11"};
      """
      And @stub service:mail.distribute with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:monthly-report-distribution as :c
      | month | "2026-11" |
    Then @check :c passed element:Sent
      And @check :c passed element:Chase 0 times
      And @check :c passed element:Controller 0 times
      And @check :c data.partial is false
      And @check :c status is "end"

  Scenario: Chased successfully
    Given @stub service:bi.collect with
      """javascript
      return {"missingSources":2};
      """
      And @stub service:bi.buildReport with
      """javascript
      return {"reportUrl":"r/10"};
      """
      And @stub service:mail.distribute with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:monthly-report-distribution as :c
      | month | "2026-10" |
      And user:tester @login with role of "ReportingAnalyst"
      And @invoke element:Chase in :c
        | missingSources | 0 |
    Then @check :c passed element:Chase
      And @check :c passed element:Sent
      And @check :c passed element:Controller 0 times
      And @check :c status is "end"

  Scenario: Still missing after a day: sent partial with approval
    Given @stub service:bi.collect with
      """javascript
      return {"missingSources":1};
      """
      And @stub service:bi.buildReport with
      """javascript
      return {"reportUrl":"r/9"};
      """
      And @stub service:mail.distribute with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:monthly-report-distribution as :c
      | month | "2026-09" |
      And @invoke element:OneDay in :c
      And user:tester @login with role of "Controller"
      And @invoke element:Controller in :c
        | decision | "approve" |
    Then @check :c passed element:Controller
      And @check :c passed element:Sent
      And @check :c data.partial is true
      And @check :c status is "end"

  Scenario: Partial and held back
    Given @stub service:bi.collect with
      """javascript
      return {"missingSources":3};
      """
      And @stub service:bi.buildReport with
      """javascript
      return {"reportUrl":"r/8"};
      """
      And @stub service:mail.distribute with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:monthly-report-distribution as :c
      | month | "2026-08" |
      And user:tester @login with role of "ReportingAnalyst"
      And @invoke element:Chase in :c
        | missingSources | 1 |
      And user:tester @login with role of "Controller"
      And @invoke element:Controller in :c
        | decision | "reject" |
    Then @check :c passed element:Held
      And @check :c passed element:Distribute 0 times
      And @check :c status is "end"
