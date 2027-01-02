Feature: Service Execution
  A technician checks in, authorization is verified, the service is performed and captured, and the work order is closed; unauthorized work is stopped and the technician told.

  Scenario: Authorized work completed
    Given @stub service:field.authorizeWork with
      """javascript
      return {"authorized":true};
      """
    And @stub service:field.closeWorkOrder with
      """javascript
      return {};
      """
    And @stub service:field.notifyTechnician with
      """javascript
      return {};
      """
    And user:tester @login with role of "Technician"
    When @start process:service-execution as :c
      | workOrder | "WO-1" |
      | technician | "tech.ravi" |
    And @invoke element:CheckIn in :c
    And @invoke element:Perform in :c
    And @invoke element:Capture in :c
      | completionNotes | "Replaced the compressor relay" |
    Then @check :c passed element:Close
      And @check :c passed element:Completed
      And @check :c passed element:TellStopped 0 times
      And @check :c status is "end"

  Scenario: Unauthorized work stopped, and the technician told
    Given @stub service:field.authorizeWork with
      """javascript
      return {"authorized":false};
      """
    And @stub service:field.closeWorkOrder with
      """javascript
      return {};
      """
    And @stub service:field.notifyTechnician with
      """javascript
      return {};
      """
    And user:tester @login with role of "Technician"
    When @start process:service-execution as :c
      | workOrder | "WO-2" |
      | technician | "tech.ravi" |
    And @invoke element:CheckIn in :c
    Then @check :c passed element:TellStopped
      And @check :c passed element:Stopped
      And @check :c passed element:Perform 0 times
      And @check :c status is "end"
