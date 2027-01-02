Feature: Mortgage Application
  A mortgage is agreed in principle from the income (at most 4.5 times), the property is valued while the applicant's documents are checked, the loan-to-value sets the rate tier (over 95% is refused), a solicitor completes and sets the completion date, and the funds are released for that date; a refused applicant is told.

  Scenario: Tier A, completed
    Given @stub service:valuation.order with
      """javascript
      return {"propertyValue":400000};
      """
      And @stub service:mortgage.offer with
      """javascript
      return {"offerNumber":"M-1"};
      """
      And @stub service:notify.mortgageRefused with
      """javascript
      return {};
      """
      And @stub service:core.releaseFunds with
      """javascript
      if (input.valueDate != '2027-02-01') throw new Error('funds released without the completion date');
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:mortgage-application as :c
      | applicant | "ann" |
      | loan | 180000 |
      | income | 60000 |
      And user:tester @login with role of "CaseOfficer"
      And @invoke element:Docs in :c
        | docsOk | true |
      And user:tester @login with role of "Solicitor"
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
      And @stub service:notify.mortgageRefused with
      """javascript
      return {};
      """
      And @stub service:core.releaseFunds with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:mortgage-application as :c
      | applicant | "bob" |
      | loan | 400000 |
      | income | 50000 |
    Then @check :c passed element:TellRefused
      And @check :c passed element:Refused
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
      And @stub service:notify.mortgageRefused with
      """javascript
      return {};
      """
      And @stub service:core.releaseFunds with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:mortgage-application as :c
      | applicant | "cy" |
      | loan | 194000 |
      | income | 50000 |
      And user:tester @login with role of "CaseOfficer"
      And @invoke element:Docs in :c
        | docsOk | true |
    Then @check :c passed element:TellRefused
      And @check :c passed element:Refused
      And @check :c passed element:Offer 0 times
      And @check :c data.tier is "none"
      And @check :c status is "end"

  Scenario: Documents not in order: refused
    Given @stub service:valuation.order with
      """javascript
      return {"propertyValue":400000};
      """
      And @stub service:mortgage.offer with
      """javascript
      return {};
      """
      And @stub service:notify.mortgageRefused with
      """javascript
      return {};
      """
      And @stub service:core.releaseFunds with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:mortgage-application as :c
      | applicant | "di" |
      | loan | 180000 |
      | income | 60000 |
      And user:tester @login with role of "CaseOfficer"
      And @invoke element:Docs in :c
        | docsOk | false |
    Then @check :c passed element:TellRefused
      And @check :c passed element:Refused
      And @check :c passed element:Offer 0 times
      And @check :c status is "end"
