Feature: Security Alert Handling
  A security alert is enriched with the asset's importance and threat intelligence and given a severity; low alerts are closed automatically, high ones isolate the machine at once; an analyst decides whether it is real; a real one goes to incident response until it is contained; a false positive is closed, and a machine that was isolated is released.

  Scenario: Low: closed automatically
    Given @stub service:soc.enrich with
      """javascript
      return {"assetCriticality":1,"threatScore":3};
      """
      And @stub service:soc.close with
      """javascript
      return {};
      """
      And @stub service:edr.isolate with
      """javascript
      return {};
      """
      And @stub service:edr.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:security-alert-handling as :c
      | host | "kiosk-3" |
      | rule | "port scan" |
    Then @check :c passed element:Noise
      And @check :c passed element:Analyst 0 times
      And @check :c data.severity is 3
      And @check :c status is "end"

  Scenario: High: isolated, real, handled
    Given @stub service:soc.enrich with
      """javascript
      return {"assetCriticality":10,"threatScore":9};
      """
      And @stub service:soc.close with
      """javascript
      return {};
      """
      And @stub service:edr.isolate with
      """javascript
      return {};
      """
      And @stub service:edr.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:security-alert-handling as :c
      | host | "db-1" |
      | rule | "ransomware" |
      And user:tester @login with role of "SocAnalyst"
      And @invoke element:Analyst in :c
        | real | true |
      And user:tester @login with role of "IncidentResponse"
      And @invoke element:Respond in :c
        | contained | true |
    Then @check :c passed element:Isolate
      And @check :c passed element:Handled
      And @check :c passed element:Unisolate 0 times
      And @check :c data.severity is 90
      And @check :c status is "end"

  Scenario: Medium: a false positive
    Given @stub service:soc.enrich with
      """javascript
      return {"assetCriticality":4,"threatScore":5};
      """
      And @stub service:soc.close with
      """javascript
      return {};
      """
      And @stub service:edr.isolate with
      """javascript
      return {};
      """
      And @stub service:edr.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:security-alert-handling as :c
      | host | "laptop-7" |
      | rule | "odd login" |
      And user:tester @login with role of "SocAnalyst"
      And @invoke element:Analyst in :c
        | real | false |
    Then @check :c passed element:Unisolate 0 times
      And @check :c passed element:FalsePositive
      And @check :c passed element:Isolate 0 times
      And @check :c passed element:Respond 0 times
      And @check :c status is "end"

  Scenario: High, but a false positive: the isolated machine is released
    Given @stub service:soc.enrich with
      """javascript
      return {"assetCriticality":10,"threatScore":9};
      """
      And @stub service:soc.close with
      """javascript
      return {};
      """
      And @stub service:edr.isolate with
      """javascript
      return {};
      """
      And @stub service:edr.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:security-alert-handling as :c
      | host | "web-2" |
      | rule | "beaconing" |
      And user:tester @login with role of "SocAnalyst"
      And @invoke element:Analyst in :c
        | real | false |
    Then @check :c passed element:Isolate
      And @check :c passed element:Unisolate
      And @check :c passed element:FalsePositive
      And @check :c passed element:Respond 0 times
      And @check :c status is "end"

  Scenario: Real, not contained at first: incident response carries on until it is
    Given @stub service:soc.enrich with
      """javascript
      return {"assetCriticality":10,"threatScore":9};
      """
      And @stub service:soc.close with
      """javascript
      return {};
      """
      And @stub service:edr.isolate with
      """javascript
      return {};
      """
      And @stub service:edr.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:security-alert-handling as :c
      | host | "db-2" |
      | rule | "lateral movement" |
      And user:tester @login with role of "SocAnalyst"
      And @invoke element:Analyst in :c
        | real | true |
      And user:tester @login with role of "IncidentResponse"
      And @invoke element:Respond in :c
        | contained | false |
    Then @check :c passed element:Handled 0 times
    When @invoke element:Respond in :c
        | contained | true |
    Then @check :c passed element:Respond 2 times
      And @check :c passed element:Handled
      And @check :c status is "end"
