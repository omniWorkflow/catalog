Feature: Maintenance Request
  A fault on equipment is reported and prioritised: a safety fault takes the machine out of service at once; a technician is assigned, orders parts when needed, repairs it, and the requester confirms; an urgent one not started in four hours is escalated.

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
    When @start process:"Maintenance Request" as :c
      | asset | "Press 2" |
      | priority | "routine" |
      And @invoke element:Diagnose in :c
        | needsParts | false |
      And @invoke element:Repair in :c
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
    When @start process:"Maintenance Request" as :c
      | asset | "Saw 1" |
      | priority | "safety" |
      And @invoke element:Slow in :c
      And @invoke element:Diagnose in :c
        | needsParts | true |
      And @invoke element:PartsIn in :c
      And @invoke element:Repair in :c
      And @invoke element:Confirm in :c
        | working | false |
      And @invoke element:Repair in :c
      And @invoke element:Confirm in :c
        | working | true |
    Then @check :c passed element:Lockout
      And @check :c passed element:Escalate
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
    When @start process:"Maintenance Request" as :c
      | asset | "Fan 4" |
      | priority | "routine" |
      And @invoke element:Slow in :c
      And @invoke element:Diagnose in :c
        | needsParts | false |
      And @invoke element:Repair in :c
      And @invoke element:Confirm in :c
        | working | true |
    Then @check :c passed element:Routine
      And @check :c passed element:Fixed
      And @check :c passed element:Escalate 0 times
      And @check :c status is "end"
