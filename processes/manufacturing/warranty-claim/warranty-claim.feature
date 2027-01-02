Feature: Warranty Claim
  A customer reports a fault: in warranty it is diagnosed and repaired, replaced, or returned as no fault found; out of warranty the customer gets a repair quote to accept or decline.

  Scenario: In warranty: repaired and returned
    Given @stub service:warranty.lookup with
      """javascript
      return {"inWarranty":true};
      """
      And @stub service:service.quote with
      """javascript
      return {};
      """
      And @stub service:logistics.sendReplacement with
      """javascript
      return {};
      """
      And @stub service:logistics.returnUnit with
      """javascript
      return {};
      """
      And @stub service:billing.chargeQuote with
      """javascript
      return {"charged":true};
      """
    And user:tester @login with role of "System"
    When @start process:warranty-claim as :c
      | serial | "SN-1" |
      | fault | "No power" |
      And user:tester @login with role of "Technician"
      And @invoke element:Diagnose in :c
        | diagnosis | "repair" |
      And @invoke element:Repair in :c
        | repaired | true |
    Then @check :c passed element:Repair
      And @check :c passed element:ReturnUnit
      And @check :c passed element:Returned
      And @check :c passed element:Quote 0 times
      And @check :c passed element:ChargeRepair 0 times
      And @check :c status is "end"

  Scenario: In warranty: replaced
    Given @stub service:warranty.lookup with
      """javascript
      return {"inWarranty":true};
      """
      And @stub service:service.quote with
      """javascript
      return {};
      """
      And @stub service:logistics.sendReplacement with
      """javascript
      return {};
      """
      And @stub service:logistics.returnUnit with
      """javascript
      return {};
      """
      And @stub service:billing.chargeQuote with
      """javascript
      return {"charged":true};
      """
    And user:tester @login with role of "System"
    When @start process:warranty-claim as :c
      | serial | "SN-2" |
      | fault | "Cracked" |
      And user:tester @login with role of "Technician"
      And @invoke element:Diagnose in :c
        | diagnosis | "replace" |
    Then @check :c passed element:Replaced
      And @check :c passed element:ChargeReplacement 0 times
      And @check :c status is "end"

  Scenario: Out of warranty: quote accepted, no fault found
    Given @stub service:warranty.lookup with
      """javascript
      return {"inWarranty":false};
      """
      And @stub service:service.quote with
      """javascript
      return {"quote":90};
      """
      And @stub service:logistics.sendReplacement with
      """javascript
      return {};
      """
      And @stub service:logistics.returnUnit with
      """javascript
      return {};
      """
      And @stub service:billing.chargeQuote with
      """javascript
      return {"charged":true};
      """
    And user:tester @login with role of "System"
    When @start process:warranty-claim as :c
      | serial | "SN-3" |
      | fault | "Noise" |
      And user:tester @login with role of "Customer"
      And @invoke element:CustomerAccepts in :c
        | acceptQuote | true |
      And user:tester @login with role of "Technician"
      And @invoke element:Diagnose in :c
        | diagnosis | "no-fault" |
    Then @check :c passed element:Quote
      And @check :c passed element:Returned
      And @check :c passed element:Repair 0 times
      And @check :c passed element:ChargeRepair 0 times
      And @check :c status is "end"

  Scenario: Out of warranty: quote declined
    Given @stub service:warranty.lookup with
      """javascript
      return {"inWarranty":false};
      """
      And @stub service:service.quote with
      """javascript
      return {"quote":300};
      """
      And @stub service:logistics.sendReplacement with
      """javascript
      return {};
      """
      And @stub service:logistics.returnUnit with
      """javascript
      return {};
      """
      And @stub service:billing.chargeQuote with
      """javascript
      return {"charged":true};
      """
    And user:tester @login with role of "System"
    When @start process:warranty-claim as :c
      | serial | "SN-4" |
      | fault | "Screen" |
      And user:tester @login with role of "Customer"
      And @invoke element:CustomerAccepts in :c
        | acceptQuote | false |
    Then @check :c passed element:NoRepair
      And @check :c status is "end"

  Scenario: In warranty: the repair fails, the product is replaced at no charge
    Given @stub service:warranty.lookup with
      """javascript
      return {"inWarranty":true};
      """
      And @stub service:service.quote with
      """javascript
      return {};
      """
      And @stub service:logistics.sendReplacement with
      """javascript
      return {};
      """
      And @stub service:logistics.returnUnit with
      """javascript
      return {};
      """
      And @stub service:billing.chargeQuote with
      """javascript
      return {"charged":true};
      """
    And user:tester @login with role of "System"
    When @start process:warranty-claim as :c
      | serial | "SN-5" |
      | fault | "No power" |
      And user:tester @login with role of "Technician"
      And @invoke element:Diagnose in :c
        | diagnosis | "repair" |
      And @invoke element:Repair in :c
        | repaired | false |
    Then @check :c passed element:Replace
      And @check :c passed element:Replaced
      And @check :c passed element:ReturnUnit 0 times
      And @check :c passed element:ChargeReplacement 0 times
      And @check :c status is "end"

  Scenario: Out of warranty: quote accepted, repaired, charged the quote
    Given @stub service:warranty.lookup with
      """javascript
      return {"inWarranty":false};
      """
      And @stub service:service.quote with
      """javascript
      return {};
      """
      And @stub service:logistics.sendReplacement with
      """javascript
      return {};
      """
      And @stub service:logistics.returnUnit with
      """javascript
      return {};
      """
      And @stub service:billing.chargeQuote with
      """javascript
      return {"charged":true};
      """
    And user:tester @login with role of "System"
    When @start process:warranty-claim as :c
      | serial | "SN-6" |
      | fault | "Noise" |
      And user:tester @login with role of "Customer"
      And @invoke element:CustomerAccepts in :c
        | acceptQuote | true |
      And user:tester @login with role of "Technician"
      And @invoke element:Diagnose in :c
        | diagnosis | "repair" |
      And @invoke element:Repair in :c
        | repaired | true |
    Then @check :c passed element:ChargeRepair
      And @check :c passed element:Returned
      And @check :c status is "end"

  Scenario: Out of warranty: quote accepted, replaced, charged the quote
    Given @stub service:warranty.lookup with
      """javascript
      return {"inWarranty":false};
      """
      And @stub service:service.quote with
      """javascript
      return {};
      """
      And @stub service:logistics.sendReplacement with
      """javascript
      return {};
      """
      And @stub service:logistics.returnUnit with
      """javascript
      return {};
      """
      And @stub service:billing.chargeQuote with
      """javascript
      return {"charged":true};
      """
    And user:tester @login with role of "System"
    When @start process:warranty-claim as :c
      | serial | "SN-7" |
      | fault | "Cracked" |
      And user:tester @login with role of "Customer"
      And @invoke element:CustomerAccepts in :c
        | acceptQuote | true |
      And user:tester @login with role of "Technician"
      And @invoke element:Diagnose in :c
        | diagnosis | "replace" |
    Then @check :c passed element:ChargeReplacement
      And @check :c passed element:Replaced
      And @check :c status is "end"
