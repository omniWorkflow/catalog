Feature: Site Inspection
  A site inspection records findings and closes a compliant inspection or routes defects through corrective action and reinspection.

  Scenario: Compliant site
    Given @stub service:construction.prepareChecklist with
      """javascript
      return {};
      """
    Given @stub service:construction.scheduleReinspection with
      """javascript
      return {};
      """
    Given @stub service:construction.closeInspection with
      """javascript
      return {};
      """
    When @start process:"Site Inspection" as :c
    And @invoke element:Inspect in :c
      | defects | false |
    Then @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Defects require corrective action
    Given @stub service:construction.prepareChecklist with
      """javascript
      return {};
      """
    Given @stub service:construction.scheduleReinspection with
      """javascript
      return {};
      """
    Given @stub service:construction.closeInspection with
      """javascript
      return {};
      """
    When @start process:"Site Inspection" as :c
    And @invoke element:Inspect in :c
      | defects | true |
    And @invoke element:Corrective in :c
    Then @check :c passed element:Closed
      And @check :c status is "end"
