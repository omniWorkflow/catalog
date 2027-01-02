Feature: Maintenance Request
  A fault on equipment is reported and prioritised: a safety fault takes the machine out of service at once; a technician is assigned and diagnoses it, parts are ordered when needed and Stores confirms they are in, the technician repairs it until the requester confirms it works, and it is returned to service; a safety or urgent fault not diagnosed within four hours is escalated to the maintenance supervisor while the work carries on.

  Scenario: Routine, no parts, fixed
    Given @stub service:eam.lockout with
      """javascript
      return {};
      """
      And @stub service:eam.assign with
      """javascript
      return {"technician":"ann"};
      """
      And @stub service:notify.maintenanceSupervisor with
      """javascript
      return {};
      """
      And @stub service:erp.orderParts with
      """javascript
      return {};
      """
      And @stub service:eam.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:maintenance-request as :c
      | asset | "Press 2" |
      | priority | "routine" |
      And user:tester @login with role of "Technician"
      And @invoke element:Diagnose in :c
        | needsParts | false |
      And @invoke element:Repair in :c
      And user:tester @login with role of "Requester"
      And @invoke element:Confirm in :c
        | working | true |
    Then @check :c passed element:Fixed
      And @check :c passed element:Lockout 0 times
      And @check :c passed element:OrderParts 0 times
      And @check :c status is "end"

  Scenario: Safety: locked out, escalated while waiting, parts ordered, fixed on the second go
    Given @stub service:eam.lockout with
      """javascript
      return {};
      """
      And @stub service:eam.assign with
      """javascript
      return {"technician":"bob"};
      """
      And @stub service:notify.maintenanceSupervisor with
      """javascript
      return {};
      """
      And @stub service:erp.orderParts with
      """javascript
      return {"partsOrder":"PT-1"};
      """
      And @stub service:eam.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:maintenance-request as :c
      | asset | "Saw 1" |
      | priority | "safety" |
      And @invoke element:Slow in :c
      And user:tester @login with role of "Technician"
      And @invoke element:Diagnose in :c
        | needsParts | true |
      And user:tester @login with role of "Stores"
      And @invoke element:PartsIn in :c
      And user:tester @login with role of "Technician"
      And @invoke element:Repair in :c
      And user:tester @login with role of "Requester"
      And @invoke element:Confirm in :c
        | working | false |
      And user:tester @login with role of "Technician"
      And @invoke element:Repair in :c
      And user:tester @login with role of "Requester"
      And @invoke element:Confirm in :c
        | working | true |
    Then @check :c passed element:Lockout
      And @check :c passed element:Escalate
      And @check :c passed element:Escalated
      And @check :c passed element:OrderParts
      And @check :c passed element:Fixed
      And @check :c status is "end"

  Scenario: Routine and slow: not escalated
    Given @stub service:eam.lockout with
      """javascript
      return {};
      """
      And @stub service:eam.assign with
      """javascript
      return {"technician":"cy"};
      """
      And @stub service:notify.maintenanceSupervisor with
      """javascript
      return {};
      """
      And @stub service:erp.orderParts with
      """javascript
      return {};
      """
      And @stub service:eam.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:maintenance-request as :c
      | asset | "Fan 4" |
      | priority | "routine" |
      And @invoke element:Slow in :c
      And user:tester @login with role of "Technician"
      And @invoke element:Diagnose in :c
        | needsParts | false |
      And @invoke element:Repair in :c
      And user:tester @login with role of "Requester"
      And @invoke element:Confirm in :c
        | working | true |
    Then @check :c passed element:Routine
      And @check :c passed element:Fixed
      And @check :c passed element:Escalate 0 times
      And @check :c status is "end"

  Scenario: Urgent and slow: the supervisor alerted, the work carries on
    Given @stub service:eam.lockout with
      """javascript
      return {};
      """
      And @stub service:eam.assign with
      """javascript
      return {"technician":"di"};
      """
      And @stub service:notify.maintenanceSupervisor with
      """javascript
      return {};
      """
      And @stub service:erp.orderParts with
      """javascript
      return {};
      """
      And @stub service:eam.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:maintenance-request as :c
      | asset | "Lift 2" |
      | priority | "urgent" |
      And @invoke element:Slow in :c
    Then @check :c passed element:Escalate
      And @check :c passed element:Escalated
    And user:tester @login with role of "Technician"
    When @invoke element:Diagnose in :c
        | needsParts | false |
      And @invoke element:Repair in :c
      And user:tester @login with role of "Requester"
      And @invoke element:Confirm in :c
        | working | true |
    Then @check :c passed element:Lockout 0 times
      And @check :c passed element:Fixed
      And @check :c status is "end"
