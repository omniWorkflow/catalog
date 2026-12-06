Feature: Mortgage Application
  A mortgage is agreed in principle from income and credit, the property is valued while the applicant's documents are checked, the loan-to-value sets the rate tier (over 95% is refused), a solicitor completes, and the funds are released on completion day.

  Scenario: Tier A, completed
    Given @stub service:valuation.order with
      """javascript
      return {"propertyValue":400000};
      """
      And @stub service:mortgage.offer with
      """javascript
      return {"offerNumber":"M-1"};
      """
      And @stub service:core.releaseFunds with
      """javascript
      return {};
      """
    When @start process:"Mortgage Application" as :c
      | applicant | "ann" |
      | loan | 180000 |
      | income | 60000 |
      And @invoke element:Docs in :c
        | docsOk | true |
      And @invoke element:Solicitor in :c
        | completionDate | "2027-02-01" |
    Then @check :c passed element:Completed
      And @check :c data.ltv is 45
      And @check :c data.tier is "A"
      And @check :c status is "end"

  Scenario: Too much for the income
    Given @stub service:valuation.order with
      """javascript
      return {};
      """
      And @stub service:mortgage.offer with
      """javascript
      return {};
      """
      And @stub service:core.releaseFunds with
      """javascript
      return {};
      """
    When @start process:"Mortgage Application" as :c
      | applicant | "bob" |
      | loan | 400000 |
      | income | 50000 |
    Then @check :c passed element:Refused
      And @check :c passed element:Valuation 0 times
      And @check :c status is "end"

  Scenario: Valued too low: 97% LTV refused
    Given @stub service:valuation.order with
      """javascript
      return {"propertyValue":200000};
      """
      And @stub service:mortgage.offer with
      """javascript
      return {};
      """
      And @stub service:core.releaseFunds with
      """javascript
      return {};
      """
    When @start process:"Mortgage Application" as :c
      | applicant | "cy" |
      | loan | 194000 |
      | income | 50000 |
      And @invoke element:Docs in :c
        | docsOk | true |
    Then @check :c passed element:Refused
      And @check :c passed element:Offer 0 times
      And @check :c data.tier is "none"
      And @check :c status is "end"
