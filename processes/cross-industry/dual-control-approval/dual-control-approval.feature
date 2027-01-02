Feature: Dual Control Approval
  A sensitive change (a supplier's bank details, a payment limit) is entered by one person and must be checked by a different one; the signed-in checker is compared with whoever signed in to enter or correct the change; the checker approves, returns it for correction, or rejects it, and a rejected change is reported to its maker; only an approved change is applied and logged.

  Scenario: The maker tries to check it; a colleague approves
    Given @stub service:erp.applyChange with
      """javascript
      return {};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.maker with
      """javascript
      return {};
      """
      And user:ann @login with role of "Maker"
    When @start process:dual-control-approval as :c
      | change | "IBAN GB01" |
      And user:ann @login with role of "Checker"
      And @invoke element:Check in :c
        | decision | "approve" |
      And user:bob @login with role of "Checker"
      And @invoke element:Check in :c
        | decision | "approve" |
    Then @check :c passed element:Check 2 times
      And @check :c passed element:Apply
      And @check :c passed element:Log
      And @check :c passed element:Applied
      And @check :c data.maker is "ann"
      And @check :c data.checker is "bob"
      And @check :c data.samePerson is false
      And @check :c status is "end"

  Scenario: Returned, corrected, approved
    Given @stub service:erp.applyChange with
      """javascript
      return {};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.maker with
      """javascript
      return {};
      """
      And user:cy @login with role of "Maker"
    When @start process:dual-control-approval as :c
      | change | "Limit 5,000" |
      And user:di @login with role of "Checker"
      And @invoke element:Check in :c
        | decision | "return" |
      And user:cy @login with role of "Maker"
      And @invoke element:Correct in :c
        | change | "Limit 2,000" |
      And user:di @login with role of "Checker"
      And @invoke element:Check in :c
        | decision | "approve" |
    Then @check :c passed element:Correct
      And @check :c passed element:Applied
      And @check :c data.change is "Limit 2,000"
      And @check :c status is "end"

  Scenario: The checker corrects it themselves: someone else must check it
    Given @stub service:erp.applyChange with
      """javascript
      return {};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.maker with
      """javascript
      return {};
      """
      And user:ivy @login with role of "Maker"
    When @start process:dual-control-approval as :c
      | change | "Limit 9,000" |
      And user:jo @login with role of "Checker"
      And @invoke element:Check in :c
        | decision | "return" |
      And user:jo @login with role of "Maker"
      And @invoke element:Correct in :c
        | change | "Limit 8,000" |
      And user:jo @login with role of "Checker"
      And @invoke element:Check in :c
        | decision | "approve" |
      And user:kim @login with role of "Checker"
      And @invoke element:Check in :c
        | decision | "approve" |
    Then @check :c passed element:Check 3 times
      And @check :c data.checker is "kim"
      And @check :c passed element:Applied
      And @check :c status is "end"

  Scenario: Rejected: the maker is told
    Given @stub service:erp.applyChange with
      """javascript
      return {};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.maker with
      """javascript
      return {};
      """
      And user:ed @login with role of "Maker"
    When @start process:dual-control-approval as :c
      | change | "IBAN XX99" |
      And user:fay @login with role of "Checker"
      And @invoke element:Check in :c
        | decision | "reject" |
    Then @check :c passed element:TellRejected
      And @check :c passed element:Rejected
      And @check :c passed element:Apply 0 times
      And @check :c status is "end"
