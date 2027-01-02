Feature: Supplier Payment Run
  A payment run, started for its run date, that pays approved supplier invoices: what is due is selected, the cash is checked, treasury releases the run, the bank file is sent, and a file the bank rejects is corrected and sent again, or the run is held when accounts payable cannot correct it.

  Scenario: Covered, released, accepted: paid
    Given @stub service:ap.selectDue with
      """javascript
      return {"count":12,"total":40000};
      """
      And @stub service:treasury.cashPosition with
      """javascript
      return {"cash":100000};
      """
      And @stub service:bank.sendPaymentFile with
      """javascript
      return {"accepted":true,"reference":"BK-1"};
      """
      And @stub service:ap.sendRemittances with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-payment-run as :c
      | runDate | "2026-12-11" |
      And user:tester @login with role of "Treasury"
      And @invoke element:Release in :c
        | released | true |
    Then @check :c passed element:Remit
      And @check :c passed element:PaidOut
      And @check :c passed element:Prioritise 0 times
      And @check :c status is "end"

  Scenario: Nothing due
    Given @stub service:ap.selectDue with
      """javascript
      return {"count":0,"total":0};
      """
      And @stub service:treasury.cashPosition with
      """javascript
      return {};
      """
      And @stub service:bank.sendPaymentFile with
      """javascript
      return {};
      """
      And @stub service:ap.sendRemittances with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-payment-run as :c
      | runDate | "2026-12-11" |
    Then @check :c passed element:NothingDue
      And @check :c status is "end"

  Scenario: Short of cash: treasury trims the run, then holds it
    Given @stub service:ap.selectDue with
      """javascript
      return {"count":30,"total":90000};
      """
      And @stub service:treasury.cashPosition with
      """javascript
      return {"cash":60000};
      """
      And @stub service:bank.sendPaymentFile with
      """javascript
      return {};
      """
      And @stub service:ap.sendRemittances with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-payment-run as :c
      | runDate | "2026-12-18" |
      And user:tester @login with role of "Treasury"
      And @invoke element:Prioritise in :c
        | total | 50000 |
      And @invoke element:Release in :c
        | released | false |
    Then @check :c passed element:Prioritise
      And @check :c passed element:Held
      And @check :c data.total is 50000
      And @check :c status is "end"

  Scenario: The bank rejects the file; corrected, it is accepted
    Given @stub service:ap.selectDue with
      """javascript
      return {"count":3,"total":9000};
      """
      And @stub service:treasury.cashPosition with
      """javascript
      return {"cash":100000};
      """
      And @stub service:bank.sendPaymentFile with
      """javascript
      return data.corrected ? { accepted: true, reference: 'BK-2' } : { accepted: false };
      """
      And @stub service:ap.sendRemittances with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-payment-run as :c
      | runDate | "2026-12-24" |
      And user:tester @login with role of "Treasury"
      And @invoke element:Release in :c
        | released | true |
      And user:tester @login with role of "AccountsPayable"
      And @invoke element:FixFile in :c
        | corrected | true |
    Then @check :c passed element:FixFile
      And @check :c passed element:PaidOut
      And @check :c data.reference is "BK-2"
      And @check :c status is "end"

  Scenario: The bank rejects the file and it cannot be corrected: held
    Given @stub service:ap.selectDue with
      """javascript
      return {"count":2,"total":4000};
      """
      And @stub service:treasury.cashPosition with
      """javascript
      return {"cash":100000};
      """
      And @stub service:bank.sendPaymentFile with
      """javascript
      return { accepted: false };
      """
      And @stub service:ap.sendRemittances with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-payment-run as :c
      | runDate | "2026-12-31" |
      And user:tester @login with role of "Treasury"
      And @invoke element:Release in :c
        | released | true |
      And user:tester @login with role of "AccountsPayable"
      And @invoke element:FixFile in :c
        | corrected | false |
    Then @check :c passed element:SendFile 1 times
      And @check :c passed element:Held
      And @check :c passed element:Remit 0 times
      And @check :c status is "end"
