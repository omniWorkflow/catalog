Feature: Employee Exit
  Someone leaves: their equipment comes back (or a standard charge of 500 is deducted), their access is revoked and their work handed over in parallel, the final pay is settled once the manager confirms the handover, an exit interview is held when they want one, and the record is archived.

  Scenario: Everything returned, an exit interview held
    Given @stub service:it.revokeAccess with
      """javascript
      return {"revoked":true};
      """
      And @stub service:payroll.finalSettlement with
      """javascript
      return {"finalPay":4200};
      """
      And @stub service:hr.archiveEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "IT"
    When @start process:employee-exit as :c
      | employee | "ana.ruiz" |
      | lastDay | "2026-12-31" |
      | wantsInterview | true |
      And @invoke element:ReturnEquipment in :c
        | returned | true |
      And user:tester @login with role of "Manager"
      And @invoke element:Handover in :c
        | handedOver | true |
      And user:tester @login with role of "HR"
      And @invoke element:ExitInterview in :c
        | feedback | "Good team" |
    Then @check :c passed element:ExitInterview
      And @check :c passed element:Exited
      And @check :c passed element:Deduct 0 times
      And @check :c data.finalPay is 4200
      And @check :c status is "end"

  Scenario: A laptop is missing; no interview
    Given @stub service:it.revokeAccess with
      """javascript
      return {"revoked":true};
      """
      And @stub service:payroll.finalSettlement with
      """javascript
      return {"finalPay":3100};
      """
      And @stub service:hr.archiveEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "IT"
    When @start process:employee-exit as :c
      | employee | "tom.lee" |
      | lastDay | "2027-01-15" |
      | wantsInterview | false |
      And @invoke element:ReturnEquipment in :c
        | returned | false |
      And user:tester @login with role of "Manager"
      And @invoke element:Handover in :c
        | handedOver | true |
    Then @check :c passed element:Deduct
      And @check :c passed element:Exited
      And @check :c passed element:ExitInterview 0 times
      And @check :c data.deduction is 500
      And @check :c status is "end"

  Scenario: The work is not handed over yet; the manager confirms it later and only then is the final pay settled
    Given @stub service:it.revokeAccess with
      """javascript
      return {"revoked":true};
      """
      And @stub service:payroll.finalSettlement with
      """javascript
      return {"finalPay":3900};
      """
      And @stub service:hr.archiveEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "IT"
    When @start process:employee-exit as :c
      | employee | "kim.cho" |
      | lastDay | "2027-02-28" |
      | wantsInterview | false |
      And @invoke element:ReturnEquipment in :c
        | returned | true |
      And user:tester @login with role of "Manager"
      And @invoke element:Handover in :c
        | handedOver | false |
    Then @check :c passed element:FinalPay 0 times
    When @invoke element:Handover in :c
        | handedOver | true |
    Then @check :c passed element:Handover 2 times
      And @check :c passed element:FinalPay
      And @check :c data.finalPay is 3900
      And @check :c status is "end"
