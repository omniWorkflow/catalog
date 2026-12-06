Feature: Supplier Onboarding
  A new supplier is screened against sanctions lists, sends its tax and bank details, which finance verifies by calling back; a supplier for a critical category also has its security questionnaire reviewed; then it is set up in the ERP.

  Scenario: A goods supplier, verified
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":false};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {"supplierId":"S-1"};
      """
    When @start process:"Supplier Onboarding" as :c
      | supplier | "Boxco" |
      | category | "goods" |
      And @invoke element:Details in :c
        | taxId | "T1" |
        | iban | "GB01" |
      And @invoke element:Callback in :c
        | bankOk | true |
    Then @check :c passed element:NoReview
      And @check :c passed element:Active
      And @check :c passed element:Security 0 times
      And @check :c status is "end"

  Scenario: IT-critical: the bank call fails, corrected
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":false};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {"supplierId":"S-2"};
      """
    When @start process:"Supplier Onboarding" as :c
      | supplier | "Cloudco" |
      | category | "it-critical" |
      And @invoke element:Details in :c
        | taxId | "T2" |
        | iban | "GB02" |
      And @invoke element:Callback in :c
        | bankOk | false |
      And @invoke element:Security in :c
        | securityOk | true |
      And @invoke element:Fix in :c
        | iban | "GB03" |
      And @invoke element:Recheck in :c
        | corrected | true |
    Then @check :c passed element:Security
      And @check :c passed element:Fix
      And @check :c passed element:Active
      And @check :c data.iban is "GB03"
      And @check :c status is "end"

  Scenario: IT-critical: the security answers will not do
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":false};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {};
      """
    When @start process:"Supplier Onboarding" as :c
      | supplier | "Leakyco" |
      | category | "it-critical" |
      And @invoke element:Details in :c
        | taxId | "T3" |
        | iban | "GB04" |
      And @invoke element:Callback in :c
        | bankOk | true |
      And @invoke element:Security in :c
        | securityOk | false |
      And @invoke element:Fix in :c
        | iban | "GB04" |
      And @invoke element:Recheck in :c
        | corrected | false |
    Then @check :c passed element:NotOnboarded
      And @check :c passed element:Create 0 times
      And @check :c status is "end"

  Scenario: Sanctioned
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":true};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {};
      """
    When @start process:"Supplier Onboarding" as :c
      | supplier | "Shadyco" |
      | category | "services" |
    Then @check :c passed element:Blocked
      And @check :c passed element:Details 0 times
      And @check :c status is "end"

  Scenario: Never sends its details
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":false};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {};
      """
    When @start process:"Supplier Onboarding" as :c
      | supplier | "Slowco" |
      | category | "goods" |
      And @invoke element:Silent in :c
    Then @check :c passed element:Abandoned
      And @check :c status is "end"
