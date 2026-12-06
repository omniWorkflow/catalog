Feature: Emergency Response
  An emergency is classified, critical incidents page the on-call team and coordinate recovery, while noncritical incidents follow standard support routing.

  Scenario: Critical incident resolved
    Given @stub service:field.classifyIncident with
      """javascript
      return {"critical":true};
      """
    Given @stub service:field.pageOnCall with
      """javascript
      return {};
      """
    Given @stub service:field.closeIncident with
      """javascript
      return {};
      """
    When @start process:"Emergency Response" as :c
    And @invoke element:Coordinate in :c
    And @invoke element:Recover in :c
    Then @check :c passed element:Resolved
      And @check :c status is "end"

  Scenario: Noncritical incident routed
    Given @stub service:field.classifyIncident with
      """javascript
      return {"critical":false};
      """
    Given @stub service:field.pageOnCall with
      """javascript
      return {};
      """
    Given @stub service:field.closeIncident with
      """javascript
      return {};
      """
    When @start process:"Emergency Response" as :c
    And @invoke element:Standard in :c
    Then @check :c passed element:Routed
      And @check :c status is "end"
