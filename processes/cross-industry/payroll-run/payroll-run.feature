Feature: Payroll Run
  Paying staff for a period: missing timesheets are chased, pay is calculated, exceptions are reviewed and pay recalculated, finance approves (the CFO if the cut-off passes), net pay is paid and payslips issued.

  Scenario: Everything in: calculated, approved, paid
    Given @stub service:payroll.collectTimesheets with
      """javascript
      return {"missing":0};
      """
      And @stub service:payroll.calculate with
      """javascript
      return {"gross":100000,"net":72000,"exceptions":0};
      """
      And @stub service:payroll.payNet with
      """javascript
      return {"bankReference":"PR-11"};
      """
      And @stub service:payroll.issuePayslips with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:payroll-run as :c
      | period | "2026-11" |
      And user:tester @login with role of "FinanceManager"
      And @invoke element:Approve in :c
        | approved | true |
    Then @check :c passed element:Pay
      And @check :c passed element:Payslips
      And @check :c passed element:Paid
      And @check :c passed element:ChaseManagers 0 times
      And @check :c passed element:ReviewExceptions 0 times
      And @check :c data.bankReference is "PR-11"
      And @check :c status is "end"

  Scenario: Missing timesheets and exceptions; sent back once, then approved
    Given @stub service:payroll.collectTimesheets with
      """javascript
      return { missing: data.chased ? 0 : 2 };
      """
      And @stub service:payroll.calculate with
      """javascript
      return { gross: 101000, net: 73000, exceptions: data.reviewed ? 0 : 3 };
      """
      And @stub service:payroll.payNet with
      """javascript
      return {"bankReference":"PR-12"};
      """
      And @stub service:payroll.issuePayslips with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:payroll-run as :c
      | period | "2026-12" |
      And user:tester @login with role of "PayrollAdmin"
      And @invoke element:ChaseManagers in :c
        | chased | true |
      And @invoke element:ReviewExceptions in :c
        | reviewed | true |
      And user:tester @login with role of "FinanceManager"
      And @invoke element:Approve in :c
        | approved | false |
      And user:tester @login with role of "PayrollAdmin"
      And @invoke element:ReviewExceptions in :c
        | reviewed | true |
      And user:tester @login with role of "FinanceManager"
      And @invoke element:Approve in :c
        | approved | true |
    Then @check :c passed element:ChaseManagers
      And @check :c passed element:ReviewExceptions
      And @check :c passed element:Paid
      And @check :c status is "end"

  Scenario: The cut-off passes: the CFO approves
    Given @stub service:payroll.collectTimesheets with
      """javascript
      return {"missing":0};
      """
      And @stub service:payroll.calculate with
      """javascript
      return {"gross":99000,"net":71000,"exceptions":0};
      """
      And @stub service:payroll.payNet with
      """javascript
      return {"bankReference":"PR-01"};
      """
      And @stub service:payroll.issuePayslips with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:payroll-run as :c
      | period | "2027-01" |
      And @invoke element:Cutoff in :c
      And user:tester @login with role of "CFO"
      And @invoke element:CfoApproves in :c
        | approved | true |
    Then @check :c passed element:CfoApproves
      And @check :c passed element:Paid
      And @check :c status is "end"
