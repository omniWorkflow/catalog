Feature: Contract Risk Screening
  An incoming contract is read by three AI checks side by side (liability, termination, data protection), each giving a risk from 0 to 10; the highest decides: low is cleared automatically, medium goes to a contract manager, high to legal counsel; a contract the reviewer rejects is returned to the other party.

  Scenario: Low risk throughout
    Given @stub service:ai.riskLiability with
      """javascript
      return {"liabilityRisk":1};
      """
      And @stub service:ai.riskTermination with
      """javascript
      return {"terminationRisk":2};
      """
      And @stub service:ai.riskPrivacy with
      """javascript
      return {"privacyRisk":0};
      """
      And @stub service:contracts.markCleared with
      """javascript
      return {};
      """
      And @stub service:contracts.returnToCounterparty with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:contract-risk-screening as :c
      | contract | "NDA-1" |
    Then @check :c passed element:Cleared
      And @check :c passed element:Manager 0 times
      And @check :c passed element:Counsel 0 times
      And @check :c data.risk is 2
      And @check :c status is "end"

  Scenario: Medium: the manager accepts
    Given @stub service:ai.riskLiability with
      """javascript
      return {"liabilityRisk":5};
      """
      And @stub service:ai.riskTermination with
      """javascript
      return {"terminationRisk":2};
      """
      And @stub service:ai.riskPrivacy with
      """javascript
      return {"privacyRisk":3};
      """
      And @stub service:contracts.markCleared with
      """javascript
      return {};
      """
      And @stub service:contracts.returnToCounterparty with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:contract-risk-screening as :c
      | contract | "MSA-2" |
      And user:tester @login with role of "ContractManager"
      And @invoke element:Manager in :c
        | decision | "approve" |
    Then @check :c passed element:Manager
      And @check :c passed element:Cleared
      And @check :c passed element:Return 0 times
      And @check :c data.risk is 5
      And @check :c status is "end"

  Scenario: High on data protection: counsel sends it back
    Given @stub service:ai.riskLiability with
      """javascript
      return {"liabilityRisk":2};
      """
      And @stub service:ai.riskTermination with
      """javascript
      return {"terminationRisk":1};
      """
      And @stub service:ai.riskPrivacy with
      """javascript
      return {"privacyRisk":9};
      """
      And @stub service:contracts.markCleared with
      """javascript
      return {};
      """
      And @stub service:contracts.returnToCounterparty with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:contract-risk-screening as :c
      | contract | "DPA-3" |
      And user:tester @login with role of "Legal"
      And @invoke element:Counsel in :c
        | decision | "reject" |
    Then @check :c passed element:Counsel
      And @check :c passed element:Return
      And @check :c passed element:Returned
      And @check :c passed element:Clear 0 times
      And @check :c data.risk is 9
      And @check :c status is "end"
