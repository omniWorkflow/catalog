Feature: Resource Allocation
  Project resource allocation checks capacity, confirms available assignments, or escalates a shortage for resolution.

  Scenario: Capacity available
    Given @stub service:project.findResources with
      """javascript
      return {"available":true};
      """
    And @stub service:project.reserveResources with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:resource-allocation as :c
    And user:tester @login with role of "ProjectManager"
    And @invoke element:Confirm in :c
    Then @check :c passed element:Allocated
      And @check :c status is "end"

  Scenario: Capacity unavailable
    Given @stub service:project.findResources with
      """javascript
      return {"available":false};
      """
    And @stub service:project.reserveResources with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:resource-allocation as :c
    And user:tester @login with role of "PortfolioManager"
    And @invoke element:Escalate in :c
    Then @check :c passed element:Shortage
      And @check :c passed element:Reserve 0 times
      And @check :c status is "end"
