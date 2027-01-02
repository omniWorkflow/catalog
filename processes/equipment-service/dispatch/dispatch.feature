Feature: Dispatch
  A field service request is matched to a technician, confirmed, and sent to the customer, or queued when no technician is available.

  Scenario: Technician assigned
    Given @stub service:field.findTechnician with
      """javascript
      return {"available":true,"technician":"tech.ravi"};
      """
    And @stub service:field.notifyCustomer with
      """javascript
      return {};
      """
    And @stub service:field.queueRequest with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:dispatch as :c
      | requestId | "SR-1" |
      | customer | "Acme Foods" |
      | site | "Leeds depot" |
      | skill | "refrigeration" |
    And user:tester @login with role of "Dispatcher"
    And @invoke element:Confirm in :c
    Then @check :c passed element:Notify
      And @check :c passed element:Dispatched
      And @check :c passed element:Queue 0 times
      And @check :c data.technician is "tech.ravi"
      And @check :c status is "end"

  Scenario: No technician available
    Given @stub service:field.findTechnician with
      """javascript
      return {"available":false};
      """
    And @stub service:field.notifyCustomer with
      """javascript
      return {};
      """
    And @stub service:field.queueRequest with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:dispatch as :c
      | requestId | "SR-2" |
      | customer | "Acme Foods" |
      | site | "Hull depot" |
      | skill | "refrigeration" |
    Then @check :c passed element:Queued
      And @check :c passed element:Confirm 0 times
      And @check :c status is "end"
