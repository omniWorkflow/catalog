Feature: Dispatch
  A field service request is matched to a technician, confirmed, and sent to the customer, or queued when no technician is available.

  Scenario: Technician assigned
    Given @stub service:field.findTechnician with
      """javascript
      return {"available":true};
      """
    Given @stub service:field.notifyCustomer with
      """javascript
      return {};
      """
    Given @stub service:field.queueRequest with
      """javascript
      return {};
      """
    When @start process:"Dispatch" as :c
    And @invoke element:Confirm in :c
    Then @check :c passed element:Dispatched
      And @check :c status is "end"

  Scenario: No technician available
    Given @stub service:field.findTechnician with
      """javascript
      return {"available":false};
      """
    Given @stub service:field.notifyCustomer with
      """javascript
      return {};
      """
    Given @stub service:field.queueRequest with
      """javascript
      return {};
      """
    When @start process:"Dispatch" as :c
    Then @check :c passed element:Queued
      And @check :c status is "end"
