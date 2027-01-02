Feature: Customer Contract Approval
  A customer contract on standard terms worth up to 250,000 is approved by the deal desk alone; non-standard terms go to legal, and a value over 250,000 (or none given) to the sales director as well; a rejected contract is reworked by the account executive and approved again from the deal desk; the approved contract is sent for signature.

  Scenario: Standard and small: the desk alone
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-1"};
      """
    And user:tester @login with role of "DealDesk"
    When @start process:customer-contract-approval as :c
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
    And user:tester @login with role of "DealDesk"
    When @start process:customer-contract-approval as :c
      | customer | "Beta" |
      | value | 900000 |
      | standardTerms | false |
      And @invoke element:Desk in :c
        | decision | "approve" |
      And user:tester @login with role of "Legal"
      And @invoke element:Legal in :c
        | decision | "approve" |
      And user:tester @login with role of "SalesDirector"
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
    And user:tester @login with role of "DealDesk"
    When @start process:customer-contract-approval as :c
      | customer | "Gamma" |
      | value | 100000 |
      | standardTerms | false |
      And @invoke element:Desk in :c
        | decision | "approve" |
      And user:tester @login with role of "Legal"
      And @invoke element:Legal in :c
        | decision | "reject" |
      And user:tester @login with role of "AccountExecutive"
      And @invoke element:Rework in :c
        | standardTerms | true |
        | value | 100000 |
      And user:tester @login with role of "DealDesk"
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
    And user:tester @login with role of "DealDesk"
    When @start process:customer-contract-approval as :c
      | customer | "Delta" |
      | value | 400000 |
      | standardTerms | true |
      And @invoke element:Desk in :c
        | decision | "reject" |
      And user:tester @login with role of "AccountExecutive"
      And @invoke element:Rework in :c
        | standardTerms | true |
        | value | 400000 |
      And user:tester @login with role of "DealDesk"
      And @invoke element:Desk in :c
        | decision | "approve" |
      And user:tester @login with role of "SalesDirector"
      And @invoke element:Director in :c
        | decision | "reject" |
      And user:tester @login with role of "AccountExecutive"
      And @invoke element:Rework in :c
        | standardTerms | true |
        | value | 240000 |
      And user:tester @login with role of "DealDesk"
      And @invoke element:Desk in :c
        | decision | "approve" |
    Then @check :c passed element:Director
      And @check :c passed element:Out
      And @check :c data.value is 240000
      And @check :c status is "end"

  Scenario: No value given: the director approves as well
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-5"};
      """
    And user:tester @login with role of "DealDesk"
    When @start process:customer-contract-approval as :c
      | customer | "Epsilon" |
      | standardTerms | true |
      And @invoke element:Desk in :c
        | decision | "approve" |
      And user:tester @login with role of "SalesDirector"
      And @invoke element:Director in :c
        | decision | "approve" |
    Then @check :c passed element:Director
      And @check :c passed element:Out
      And @check :c status is "end"

  Scenario: Exactly 250,000 on standard terms: the desk alone
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-6"};
      """
    And user:tester @login with role of "DealDesk"
    When @start process:customer-contract-approval as :c
      | customer | "Zeta" |
      | value | 250000 |
      | standardTerms | true |
      And @invoke element:Desk in :c
        | decision | "approve" |
    Then @check :c passed element:Director 0 times
      And @check :c passed element:Out
      And @check :c status is "end"
