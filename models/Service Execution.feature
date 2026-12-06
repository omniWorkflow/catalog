Feature: Service Execution
  A technician checks in, authorization is verified, the service is performed and captured, and the work order is closed; unauthorized work is stopped.

  Scenario: Authorized work completed
    Given @stub service:field.authorizeWork with
      """javascript
      return {"authorized":true};
      """
    Given @stub service:field.closeWorkOrder with
      """javascript
      return {};
      """
    When @start process:"Service Execution" as :c
    And @invoke element:CheckIn in :c
    And @invoke element:Perform in :c
    And @invoke element:Capture in :c
    Then @check :c passed element:Completed
      And @check :c status is "end"

  Scenario: Unauthorized work stopped
    Given @stub service:field.authorizeWork with
      """javascript
      return {"authorized":false};
      """
    Given @stub service:field.closeWorkOrder with
      """javascript
      return {};
      """
    When @start process:"Service Execution" as :c
    And @invoke element:CheckIn in :c
    Then @check :c passed element:Stopped
      And @check :c status is "end"
