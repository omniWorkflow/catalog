Feature: Signature Collection
  A document goes out for electronic signature: the other party signs first (reminded weekly, withdrawn after 30 days), then our signatory; when both have signed it is sealed and filed; a party who declines sends it back to its owner.

  Scenario: Reminded once, both sign
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-1"};
      """
      And @stub service:esign.remind with
      """javascript
      return {};
      """
      And @stub service:esign.void with
      """javascript
      return {};
      """
      And @stub service:esign.sealAndFile with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:signature-collection as :c
      | document | "Lease" |
      | counterparty | "Tenant" |
      And @invoke element:Weekly in :c
      And user:tester @login with role of "Counterparty"
      And @invoke element:TheySign in :c
        | signed | true |
      And user:tester @login with role of "Signatory"
      And @invoke element:WeSign in :c
        | signed | true |
    Then @check :c passed element:Remind
      And @check :c passed element:Signed
      And @check :c status is "end"

  Scenario: Reminded each week, then both sign
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-5"};
      """
      And @stub timer:Weekly with 1 second
      And @stub service:esign.remind with
      """javascript
      return {};
      """
      And @stub service:esign.void with
      """javascript
      return {};
      """
      And @stub service:esign.sealAndFile with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:signature-collection as :c
      | document | "Licence" |
      | counterparty | "Tenant" |
      And @wait :c passed element:Remind 2 times within 10 seconds
      And user:tester @login with role of "Counterparty"
      And @invoke element:TheySign in :c
        | signed | true |
      And user:tester @login with role of "Signatory"
      And @invoke element:WeSign in :c
        | signed | true |
    Then @check :c passed element:Remind 2 times
      And @check :c passed element:Reminded 2 times
      And @check :c passed element:Signed
      And @check :c status is "end"

  Scenario: The other party declines
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-2"};
      """
      And @stub service:esign.remind with
      """javascript
      return {};
      """
      And @stub service:esign.void with
      """javascript
      return {};
      """
      And @stub service:esign.sealAndFile with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:signature-collection as :c
      | document | "NDA" |
      | counterparty | "Vendor" |
      And user:tester @login with role of "Counterparty"
      And @invoke element:TheySign in :c
        | signed | false |
      And user:tester @login with role of "DocumentOwner"
      And @invoke element:Owner in :c
    Then @check :c passed element:Declined
      And @check :c passed element:WeSign 0 times
      And @check :c status is "end"

  Scenario: Our signatory declines
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-3"};
      """
      And @stub service:esign.remind with
      """javascript
      return {};
      """
      And @stub service:esign.void with
      """javascript
      return {};
      """
      And @stub service:esign.sealAndFile with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:signature-collection as :c
      | document | "SOW" |
      | counterparty | "Client" |
      And user:tester @login with role of "Counterparty"
      And @invoke element:TheySign in :c
        | signed | true |
      And user:tester @login with role of "Signatory"
      And @invoke element:WeSign in :c
        | signed | false |
      And user:tester @login with role of "DocumentOwner"
      And @invoke element:Owner in :c
    Then @check :c passed element:WeSign
      And @check :c passed element:Declined
      And @check :c passed element:Seal 0 times
      And @check :c status is "end"

  Scenario: Never signed: withdrawn
    Given @stub service:esign.send with
      """javascript
      return {"envelopeId":"E-4"};
      """
      And @stub service:esign.remind with
      """javascript
      return {};
      """
      And @stub service:esign.void with
      """javascript
      return {};
      """
      And @stub service:esign.sealAndFile with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:signature-collection as :c
      | document | "Old" |
      | counterparty | "Nobody" |
      And @invoke element:Expire in :c
    Then @check :c passed element:Withdrawn
      And @check :c status is "end"
