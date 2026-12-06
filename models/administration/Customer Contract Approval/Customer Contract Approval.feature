Feature: Customer Contract Approval
  A customer contract on standard terms under 250,000 is approved by the deal desk alone; non-standard terms go to legal and a large value to the sales director as well; the approved contract is sent for signature.

  Scenario: Standard and small: the desk alone
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-1"};
      """
    When @start process:"Customer Contract Approval" as :c
      | customer | "Acme" |
      | value | 40000 |
      | standardTerms | true |
      And @invoke element:Desk in :c
        | decision | "approve" |
    Then @check :c passed element:Out
      And @check :c passed element:Legal 0 times
      And @check :c passed element:Director 0 times
      And @check :c status is "end"

  Scenario: Non-standard and large: legal and the director
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-2"};
      """
    When @start process:"Customer Contract Approval" as :c
      | customer | "Beta" |
      | value | 900000 |
      | standardTerms | false |
      And @invoke element:Desk in :c
        | decision | "approve" |
      And @invoke element:Legal in :c
        | decision | "approve" |
      And @invoke element:Director in :c
        | decision | "approve" |
    Then @check :c passed element:Legal
      And @check :c passed element:Director
      And @check :c passed element:Out
      And @check :c status is "end"

  Scenario: Legal refuses the terms; reworked onto standard terms
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-3"};
      """
    When @start process:"Customer Contract Approval" as :c
      | customer | "Gamma" |
      | value | 100000 |
      | standardTerms | false |
      And @invoke element:Desk in :c
        | decision | "approve" |
      And @invoke element:Legal in :c
        | decision | "reject" |
      And @invoke element:Rework in :c
        | standardTerms | true |
        | value | 100000 |
      And @invoke element:Desk in :c
        | decision | "approve" |
    Then @check :c passed element:Rework
      And @check :c passed element:Out
      And @check :c status is "end"

  Scenario: The desk and the director each send it back
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-4"};
      """
    When @start process:"Customer Contract Approval" as :c
      | customer | "Delta" |
      | value | 400000 |
      | standardTerms | true |
      And @invoke element:Desk in :c
        | decision | "reject" |
      And @invoke element:Rework in :c
        | standardTerms | true |
        | value | 400000 |
      And @invoke element:Desk in :c
        | decision | "approve" |
      And @invoke element:Director in :c
        | decision | "reject" |
      And @invoke element:Rework in :c
        | standardTerms | true |
        | value | 240000 |
      And @invoke element:Desk in :c
        | decision | "approve" |
    Then @check :c passed element:Director
      And @check :c passed element:Out
      And @check :c data.value is 240000
      And @check :c status is "end"
