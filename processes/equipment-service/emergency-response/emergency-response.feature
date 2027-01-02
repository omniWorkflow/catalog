Feature: Emergency Response
  An emergency is classified, critical incidents (and any the classification cannot decide) page the on-call team and coordinate recovery, while noncritical incidents follow standard support routing.

  Scenario: Critical incident resolved
    Given @stub service:field.classifyIncident with
      """javascript
      return {"critical":true};
      """
    And @stub service:field.pageOnCall with
      """javascript
      return {};
      """
    And @stub service:field.closeIncident with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:emergency-response as :c
      | incidentId | "INC-1" |
      | site | "Plant 3" |
      | description | "Boiler pressure alarm" |
    And user:tester @login with role of "IncidentCommander"
    And @invoke element:Coordinate in :c
    And @invoke element:Recover in :c
    Then @check :c passed element:Page
      And @check :c passed element:Close
      And @check :c passed element:Resolved
      And @check :c passed element:Standard 0 times
      And @check :c status is "end"

  Scenario: Noncritical incident routed
    Given @stub service:field.classifyIncident with
      """javascript
      return {"critical":false};
      """
    And @stub service:field.pageOnCall with
      """javascript
      return {};
      """
    And @stub service:field.closeIncident with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:emergency-response as :c
      | incidentId | "INC-2" |
      | site | "Office" |
      | description | "Printer jammed" |
    And user:tester @login with role of "ServiceDesk"
    And @invoke element:Standard in :c
    Then @check :c passed element:Routed
      And @check :c passed element:Page 0 times
      And @check :c status is "end"

  Scenario: The classification gives no answer: handled as critical
    Given @stub service:field.classifyIncident with
      """javascript
      return {};
      """
    And @stub service:field.pageOnCall with
      """javascript
      return {};
      """
    And @stub service:field.closeIncident with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:emergency-response as :c
      | incidentId | "INC-3" |
      | site | "Plant 1" |
      | description | "Smoke from a switchboard" |
    And user:tester @login with role of "IncidentCommander"
    And @invoke element:Coordinate in :c
    And @invoke element:Recover in :c
    Then @check :c passed element:Page
      And @check :c passed element:Resolved
      And @check :c passed element:Standard 0 times
      And @check :c status is "end"
