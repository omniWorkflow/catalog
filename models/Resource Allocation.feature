Feature: Resource Allocation
  Project resource allocation checks capacity, confirms available assignments, or escalates a shortage for resolution.

  Scenario: Capacity available
    Given @stub service:project.findResources with
      """javascript
      return {"available":true};
      """
    Given @stub service:project.reserveResources with
      """javascript
      return {};
      """
    When @start process:"Resource Allocation" as :c
    And @invoke element:Confirm in :c
    Then @check :c passed element:Allocated
      And @check :c status is "end"

  Scenario: Capacity unavailable
    Given @stub service:project.findResources with
      """javascript
      return {"available":false};
      """
    Given @stub service:project.reserveResources with
      """javascript
      return {};
      """
    When @start process:"Resource Allocation" as :c
    And @invoke element:Escalate in :c
    Then @check :c passed element:Shortage
      And @check :c status is "end"
