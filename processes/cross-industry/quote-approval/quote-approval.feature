Feature: Quote Approval
  A quote is priced from the price list; a discount up to 10% is the rep's own, up to 25% needs the sales manager, more needs finance as well; a quote is valid for 30 days and the customer accepts, asks for a revision, or lets it lapse.

  Scenario: A rep's own discount, accepted
    Given @stub service:pricing.listPrice with
      """javascript
      return {"unitPrice":100};
      """
      And @stub service:crm.sendQuote with
      """javascript
      return {"quoteNumber":"Q-1"};
      """
    And user:tester @login with role of "System"
    When @start process:quote-approval as :c
      | customer | "Acme" |
      | sku | "W-1" |
      | quantity | 10 |
      | discount | 5 |
      And user:tester @login with role of "Customer"
      And @invoke element:Customer in :c
        | response | "accept" |
    Then @check :c passed element:Won
      And @check :c passed element:Manager 0 times
      And @check :c data.total is 950
      And @check :c status is "end"

  Scenario: 20%: the manager approves; the customer asks for more, finance refuses 30%, 25% is accepted
    Given @stub service:pricing.listPrice with
      """javascript
      return {"unitPrice":50};
      """
      And @stub service:crm.sendQuote with
      """javascript
      return {"quoteNumber":"Q-2"};
      """
    And user:tester @login with role of "System"
    When @start process:quote-approval as :c
      | customer | "Beta" |
      | sku | "W-2" |
      | quantity | 100 |
      | discount | 20 |
      And user:tester @login with role of "SalesManager"
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "Customer"
      And @invoke element:Customer in :c
        | response | "revise" |
      And user:tester @login with role of "SalesRep"
      And @invoke element:Rework in :c
        | discount | 30 |
      And user:tester @login with role of "SalesManager"
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "Finance"
      And @invoke element:Finance in :c
        | decision | "reject" |
      And user:tester @login with role of "SalesRep"
      And @invoke element:Rework in :c
        | discount | 25 |
      And user:tester @login with role of "SalesManager"
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "Customer"
      And @invoke element:Customer in :c
        | response | "accept" |
    Then @check :c passed element:Finance
      And @check :c passed element:Rework
      And @check :c passed element:Won
      And @check :c data.total is 3750
      And @check :c status is "end"

  Scenario: 40%: manager refuses, 28% approved by both, then it lapses
    Given @stub service:pricing.listPrice with
      """javascript
      return {"unitPrice":200};
      """
      And @stub service:crm.sendQuote with
      """javascript
      return {"quoteNumber":"Q-3"};
      """
    And user:tester @login with role of "System"
    When @start process:quote-approval as :c
      | customer | "Gamma" |
      | sku | "W-3" |
      | quantity | 5 |
      | discount | 40 |
      And user:tester @login with role of "SalesManager"
      And @invoke element:Manager in :c
        | decision | "reject" |
      And user:tester @login with role of "SalesRep"
      And @invoke element:Rework in :c
        | discount | 28 |
      And user:tester @login with role of "SalesManager"
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "Finance"
      And @invoke element:Finance in :c
        | decision | "approve" |
      And @invoke element:Lapse in :c
    Then @check :c passed element:Lapsed
      And @check :c passed element:Won 0 times
      And @check :c status is "end"
