Feature: Dual Control Approval
  A sensitive change (a supplier's bank details, a payment limit) is entered by one person and must be checked by a different one; the checker's name is compared with the maker's; the checker approves, returns it for correction, or rejects it; only then is it applied and logged.

  Scenario: The maker tries to check it; a colleague approves
    Given @stub service:erp.applyChange with
      """javascript
      return {};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
    When @start process:"Dual Control Approval" as :c
      | maker | "ann" |
      | change | "IBAN GB01" |
      And @invoke element:Check in :c
        | checker | "Ann" |
        | decision | "approve" |
      And @invoke element:Check in :c
        | checker | "bob" |
        | decision | "approve" |
    Then @check :c passed element:Apply
      And @check :c passed element:Log
      And @check :c passed element:Applied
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
    When @start process:"Dual Control Approval" as :c
      | maker | "cy" |
      | change | "Limit 5,000" |
      And @invoke element:Check in :c
        | checker | "di" |
        | decision | "return" |
      And @invoke element:Correct in :c
        | change | "Limit 2,000" |
      And @invoke element:Check in :c
        | checker | "di" |
        | decision | "approve" |
    Then @check :c passed element:Correct
      And @check :c passed element:Applied
      And @check :c data.change is "Limit 2,000"
      And @check :c status is "end"

  Scenario: Rejected
    Given @stub service:erp.applyChange with
      """javascript
      return {};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
    When @start process:"Dual Control Approval" as :c
      | maker | "ed" |
      | change | "IBAN XX99" |
      And @invoke element:Check in :c
        | checker | "fay" |
        | decision | "reject" |
    Then @check :c passed element:Rejected
      And @check :c passed element:Apply 0 times
      And @check :c status is "end"
