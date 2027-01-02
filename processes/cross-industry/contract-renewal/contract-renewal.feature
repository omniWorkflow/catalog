Feature: Contract Renewal
  Ninety days before a contract ends its owner decides to renew, renegotiate or let it end; a renegotiation that cannot agree terms in time falls back to letting it end; renewals over 100,000 a year (or of unknown value) need legal review, on current or renegotiated terms, and terms Legal does not clear go back for negotiation; the supplier is told the outcome.

  Scenario: A small contract renewed as is
    Given @stub service:contracts.extend with
      """javascript
      return {};
      """
      And @stub service:notify.supplier with
      """javascript
      return {};
      """
    And user:tester @login with role of "ContractOwner"
    When @start process:contract-renewal as :c
      | contract | "K-1" |
      | value | 30000 |
      | supplier | "Boxco" |
      And @invoke element:Decide in :c
        | decision | "renew" |
    Then @check :c passed element:Extend
      And @check :c passed element:Renewed
      And @check :c passed element:Legal 0 times
      And @check :c passed element:Negotiate 0 times
      And @check :c status is "end"

  Scenario: Renegotiated; legal sends it back once; then cleared
    Given @stub service:contracts.extend with
      """javascript
      return {};
      """
      And @stub service:notify.supplier with
      """javascript
      return {};
      """
    And user:tester @login with role of "ContractOwner"
    When @start process:contract-renewal as :c
      | contract | "K-2" |
      | value | 150000 |
      | supplier | "Cloudco" |
      And @invoke element:Decide in :c
        | decision | "renegotiate" |
      And user:tester @login with role of "Buyer"
      And @invoke element:Negotiate in :c
        | agreed | true |
        | value | 140000 |
      And user:tester @login with role of "Legal"
      And @invoke element:Legal in :c
        | legalOk | false |
      And user:tester @login with role of "Buyer"
      And @invoke element:Negotiate in :c
        | agreed | true |
        | value | 120000 |
      And user:tester @login with role of "Legal"
      And @invoke element:Legal in :c
        | legalOk | true |
    Then @check :c passed element:Legal
      And @check :c passed element:Renewed
      And @check :c data.value is 120000
      And @check :c status is "end"

  Scenario: Negotiation fails
    Given @stub service:contracts.extend with
      """javascript
      return {};
      """
      And @stub service:notify.supplier with
      """javascript
      return {};
      """
    And user:tester @login with role of "ContractOwner"
    When @start process:contract-renewal as :c
      | contract | "K-3" |
      | value | 50000 |
      | supplier | "Servo" |
      And @invoke element:Decide in :c
        | decision | "renegotiate" |
      And user:tester @login with role of "Buyer"
      And @invoke element:Negotiate in :c
        | agreed | false |
    Then @check :c passed element:Ended
      And @check :c passed element:Extend 0 times
      And @check :c status is "end"

  Scenario: Negotiation runs out of time
    Given @stub service:contracts.extend with
      """javascript
      return {};
      """
      And @stub service:notify.supplier with
      """javascript
      return {};
      """
    And user:tester @login with role of "ContractOwner"
    When @start process:contract-renewal as :c
      | contract | "K-4" |
      | value | 50000 |
      | supplier | "Slowco" |
      And @invoke element:Decide in :c
        | decision | "renegotiate" |
      And @invoke element:OutOfTime in :c
    Then @check :c passed element:Ended
      And @check :c status is "end"

  Scenario: Let it end
    Given @stub service:contracts.extend with
      """javascript
      return {};
      """
      And @stub service:notify.supplier with
      """javascript
      return {};
      """
    And user:tester @login with role of "ContractOwner"
    When @start process:contract-renewal as :c
      | contract | "K-5" |
      | value | 10000 |
      | supplier | "Oldco" |
      And @invoke element:Decide in :c
        | decision | "end" |
    Then @check :c passed element:Notice
      And @check :c passed element:Ended
      And @check :c status is "end"

  Scenario: A renewal whose value is not given goes to Legal
    Given @stub service:contracts.extend with
      """javascript
      return {};
      """
      And @stub service:notify.supplier with
      """javascript
      return {};
      """
    And user:tester @login with role of "ContractOwner"
    When @start process:contract-renewal as :c
      | contract | "K-6" |
      | supplier | "Unknownco" |
      And @invoke element:Decide in :c
        | decision | "renew" |
      And user:tester @login with role of "Legal"
      And @invoke element:Legal in :c
        | legalOk | true |
    Then @check :c passed element:Legal
      And @check :c passed element:Extend
      And @check :c passed element:Renewed
      And @check :c status is "end"
