Feature: Month-End Close
  Closing the books for a period: payables, receivables and accruals are closed in parallel, the trial balance is checked, a material variance is investigated and adjusted and the trial balance run again until no material variance is left, the controller signs off or reopens, and the period is locked.

  Scenario: A clean close
    Given @stub service:gl.postAccruals with
      """javascript
      return {"accrualsPosted":true};
      """
      And @stub service:gl.trialBalance with
      """javascript
      return {"variance":200};
      """
      And @stub service:gl.postAdjustment with
      """javascript
      return {};
      """
      And @stub service:notify.cfo with
      """javascript
      return {};
      """
      And @stub service:gl.lockPeriod with
      """javascript
      return {};
      """
    And user:tester @login with role of "AccountsPayable"
    When @start process:month-end-close as :c
      | period | "2026-11" |
      And @invoke element:CloseAP in :c
        | apClosed | true |
      And user:tester @login with role of "AccountsReceivable"
      And @invoke element:CloseAR in :c
        | arClosed | true |
      And user:tester @login with role of "Controller"
      And @invoke element:Review in :c
        | signOff | "sign-off" |
    Then @check :c passed element:LockPeriod
      And @check :c passed element:Closed
      And @check :c passed element:Investigate 0 times
      And @check :c data.material is false
      And @check :c status is "end"

  Scenario: A material variance, reopened once, late: the CFO is told
    Given @stub service:gl.postAccruals with
      """javascript
      return {"accrualsPosted":true};
      """
      And @stub service:gl.trialBalance with
      """javascript
      return {"variance": data.adjustment == 5400 ? 0 : -5400};
      """
      And @stub service:gl.postAdjustment with
      """javascript
      return {};
      """
      And @stub service:notify.cfo with
      """javascript
      return {};
      """
      And @stub service:gl.lockPeriod with
      """javascript
      return {};
      """
    And user:tester @login with role of "AccountsPayable"
    When @start process:month-end-close as :c
      | period | "2026-12" |
      And @invoke element:CloseAP in :c
        | apClosed | true |
      And user:tester @login with role of "AccountsReceivable"
      And @invoke element:CloseAR in :c
        | arClosed | true |
      And user:tester @login with role of "Accountant"
      And @invoke element:Investigate in :c
        | explanation | "FX revaluation" |
        | adjustment | 5400 |
      And @invoke element:Late in :c
      And user:tester @login with role of "Controller"
      And @invoke element:Review in :c
        | signOff | "reopen" |
      And user:tester @login with role of "Accountant"
      And @invoke element:Investigate in :c
        | explanation | "Corrected rate" |
        | adjustment | 5400 |
      And user:tester @login with role of "Controller"
      And @invoke element:Review in :c
        | signOff | "sign-off" |
    Then @check :c passed element:PostAdjustment 2 times
      And @check :c passed element:TrialBalance 3 times
      And @check :c data.material is false
      And @check :c passed element:TellCFO
      And @check :c passed element:LateNoticed
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Payables not yet closed: the task comes back and the trial balance waits
    Given @stub service:gl.postAccruals with
      """javascript
      return {"accrualsPosted":true};
      """
      And @stub service:gl.trialBalance with
      """javascript
      return {"variance":200};
      """
      And @stub service:gl.postAdjustment with
      """javascript
      return {};
      """
      And @stub service:notify.cfo with
      """javascript
      return {};
      """
      And @stub service:gl.lockPeriod with
      """javascript
      return {};
      """
    And user:tester @login with role of "AccountsPayable"
    When @start process:month-end-close as :c
      | period | "2027-01" |
      And @invoke element:CloseAP in :c
        | apClosed | false |
      And user:tester @login with role of "AccountsReceivable"
      And @invoke element:CloseAR in :c
        | arClosed | true |
    Then @check :c passed element:TrialBalance 0 times
    And user:tester @login with role of "AccountsPayable"
    When @invoke element:CloseAP in :c
        | apClosed | true |
      And user:tester @login with role of "Controller"
      And @invoke element:Review in :c
        | signOff | "sign-off" |
    Then @check :c passed element:CloseAP 2 times
      And @check :c passed element:TrialBalance
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Receivables not yet closed: the task comes back and the trial balance waits
    Given @stub service:gl.postAccruals with
      """javascript
      return {"accrualsPosted":true};
      """
      And @stub service:gl.trialBalance with
      """javascript
      return {"variance":200};
      """
      And @stub service:gl.postAdjustment with
      """javascript
      return {};
      """
      And @stub service:notify.cfo with
      """javascript
      return {};
      """
      And @stub service:gl.lockPeriod with
      """javascript
      return {};
      """
    And user:tester @login with role of "AccountsPayable"
    When @start process:month-end-close as :c
      | period | "2027-02" |
      And @invoke element:CloseAP in :c
        | apClosed | true |
      And user:tester @login with role of "AccountsReceivable"
      And @invoke element:CloseAR in :c
        | arClosed | false |
    Then @check :c passed element:TrialBalance 0 times
    When @invoke element:CloseAR in :c
        | arClosed | true |
      And user:tester @login with role of "Controller"
      And @invoke element:Review in :c
        | signOff | "sign-off" |
    Then @check :c passed element:CloseAR 2 times
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: An adjustment that does not clear the variance is investigated again
    Given @stub service:gl.postAccruals with
      """javascript
      return {"accrualsPosted":true};
      """
      And @stub service:gl.trialBalance with
      """javascript
      return {"variance": data.adjustment == 5400 ? 0 : -5400};
      """
      And @stub service:gl.postAdjustment with
      """javascript
      return {};
      """
      And @stub service:notify.cfo with
      """javascript
      return {};
      """
      And @stub service:gl.lockPeriod with
      """javascript
      return {};
      """
    And user:tester @login with role of "AccountsPayable"
    When @start process:month-end-close as :c
      | period | "2027-03" |
      And @invoke element:CloseAP in :c
        | apClosed | true |
      And user:tester @login with role of "AccountsReceivable"
      And @invoke element:CloseAR in :c
        | arClosed | true |
      And user:tester @login with role of "Accountant"
      And @invoke element:Investigate in :c
        | explanation | "Partial accrual" |
        | adjustment | 400 |
      And @invoke element:Investigate in :c
        | explanation | "Full FX revaluation" |
        | adjustment | 5400 |
      And user:tester @login with role of "Controller"
      And @invoke element:Review in :c
        | signOff | "sign-off" |
    Then @check :c passed element:Investigate 2 times
      And @check :c passed element:TrialBalance 3 times
      And @check :c passed element:Closed
      And @check :c status is "end"
