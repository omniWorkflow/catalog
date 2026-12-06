Feature: Month-End Close
  Closing the books for a period: payables, receivables and accruals are closed in parallel, the trial balance is checked, a material variance is investigated and adjusted, the controller signs off or reopens, and the period is locked.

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
    When @start process:"Month-End Close" as :c
      | period | "2026-11" |
      And @invoke element:CloseAP in :c
        | apClosed | true |
      And @invoke element:CloseAR in :c
        | arClosed | true |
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
      return {"variance":-5400};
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
    When @start process:"Month-End Close" as :c
      | period | "2026-12" |
      And @invoke element:CloseAP in :c
        | apClosed | true |
      And @invoke element:CloseAR in :c
        | arClosed | true |
      And @invoke element:Investigate in :c
        | explanation | "FX revaluation" |
        | adjustment | 5400 |
      And @invoke element:Late in :c
      And @invoke element:Review in :c
        | signOff | "reopen" |
      And @invoke element:Investigate in :c
        | explanation | "Corrected rate" |
        | adjustment | 5400 |
      And @invoke element:Review in :c
        | signOff | "sign-off" |
    Then @check :c passed element:PostAdjustment
      And @check :c passed element:TellCFO
      And @check :c passed element:LateNoticed
      And @check :c passed element:Closed
      And @check :c status is "end"
