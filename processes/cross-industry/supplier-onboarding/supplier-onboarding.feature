Feature: Supplier Onboarding
  A new supplier is screened against sanctions lists, sends its tax and bank details, which finance verifies by calling back; a supplier for a critical category also has its security questionnaire reviewed; a supplier that fails either check has one chance (30 days) to correct, and the corrected details go through the same checks again; only a supplier that passes them is set up in the ERP.

  Scenario: A goods supplier, verified
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":false};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {"supplierId":"S-1"};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-onboarding as :c
      | supplier | "Boxco" |
      | category | "goods" |
      And user:tester @login with role of "Supplier"
      And @invoke element:Details in :c
        | taxId | "T1" |
        | iban | "GB01" |
      And user:tester @login with role of "Finance"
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
    And user:tester @login with role of "System"
    When @start process:supplier-onboarding as :c
      | supplier | "Cloudco" |
      | category | "it-critical" |
      And user:tester @login with role of "Supplier"
      And @invoke element:Details in :c
        | taxId | "T2" |
        | iban | "GB02" |
      And user:tester @login with role of "Finance"
      And @invoke element:Callback in :c
        | bankOk | false |
      And user:tester @login with role of "InfoSec"
      And @invoke element:Security in :c
        | securityOk | true |
      And user:tester @login with role of "Supplier"
      And @invoke element:Fix in :c
        | iban | "GB03" |
      And user:tester @login with role of "Finance"
      And @invoke element:Callback in :c
        | bankOk | true |
      And user:tester @login with role of "InfoSec"
      And @invoke element:Security in :c
        | securityOk | true |
    Then @check :c passed element:Security 2 times
      And @check :c passed element:Callback 2 times
      And @check :c passed element:Fix
      And @check :c passed element:Active
      And @check :c data.iban is "GB03"
      And @check :c status is "end"

  Scenario: IT-critical: the security answers will not do, and the corrected ones are reviewed again
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":false};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-onboarding as :c
      | supplier | "Leakyco" |
      | category | "it-critical" |
      And user:tester @login with role of "Supplier"
      And @invoke element:Details in :c
        | taxId | "T3" |
        | iban | "GB04" |
      And user:tester @login with role of "Finance"
      And @invoke element:Callback in :c
        | bankOk | true |
      And user:tester @login with role of "InfoSec"
      And @invoke element:Security in :c
        | securityOk | false |
      And user:tester @login with role of "Supplier"
      And @invoke element:Fix in :c
        | iban | "GB04" |
      And user:tester @login with role of "Finance"
      And @invoke element:Callback in :c
        | bankOk | true |
      And user:tester @login with role of "InfoSec"
      And @invoke element:Security in :c
        | securityOk | false |
    Then @check :c passed element:Security 2 times
      And @check :c passed element:NotOnboarded
      And @check :c passed element:Create 0 times
      And @check :c status is "end"

  Scenario: IT-critical: the security answers will not do; corrected, they pass the review
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":false};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {"supplierId":"S-5"};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-onboarding as :c
      | supplier | "Fixedco" |
      | category | "it-critical" |
      And user:tester @login with role of "Supplier"
      And @invoke element:Details in :c
        | taxId | "T5" |
        | iban | "GB05" |
      And user:tester @login with role of "Finance"
      And @invoke element:Callback in :c
        | bankOk | true |
      And user:tester @login with role of "InfoSec"
      And @invoke element:Security in :c
        | securityOk | false |
      And user:tester @login with role of "Supplier"
      And @invoke element:Fix in :c
        | iban | "GB05" |
      And user:tester @login with role of "Finance"
      And @invoke element:Callback in :c
        | bankOk | true |
      And user:tester @login with role of "InfoSec"
      And @invoke element:Security in :c
        | securityOk | true |
    Then @check :c passed element:Fix 1 times
      And @check :c passed element:Active
      And @check :c status is "end"

  Scenario: The bank call fails again after the correction: not onboarded
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":false};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-onboarding as :c
      | supplier | "Wrongbankco" |
      | category | "goods" |
      And user:tester @login with role of "Supplier"
      And @invoke element:Details in :c
        | taxId | "T6" |
        | iban | "GB06" |
      And user:tester @login with role of "Finance"
      And @invoke element:Callback in :c
        | bankOk | false |
      And user:tester @login with role of "Supplier"
      And @invoke element:Fix in :c
        | iban | "GB07" |
      And user:tester @login with role of "Finance"
      And @invoke element:Callback in :c
        | bankOk | false |
    Then @check :c passed element:Fix 1 times
      And @check :c passed element:NotOnboarded
      And @check :c passed element:Create 0 times
      And @check :c status is "end"

  Scenario: Never sends its correction: not onboarded
    Given @stub service:compliance.screen with
      """javascript
      return {"sanctioned":false};
      """
      And @stub service:erp.createSupplier with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:supplier-onboarding as :c
      | supplier | "Quietco" |
      | category | "goods" |
      And user:tester @login with role of "Supplier"
      And @invoke element:Details in :c
        | taxId | "T8" |
        | iban | "GB08" |
      And user:tester @login with role of "Finance"
      And @invoke element:Callback in :c
        | bankOk | false |
      And @invoke element:FixSilent in :c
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
    And user:tester @login with role of "System"
    When @start process:supplier-onboarding as :c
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
    And user:tester @login with role of "System"
    When @start process:supplier-onboarding as :c
      | supplier | "Slowco" |
      | category | "goods" |
      And @invoke element:Silent in :c
    Then @check :c passed element:Abandoned
      And @check :c status is "end"
