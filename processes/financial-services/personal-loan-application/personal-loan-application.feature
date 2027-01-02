Feature: Personal Loan Application
  A loan application is credit-scored and its affordability worked out (repayments no more than 35% of income); a clear case is decided automatically, a borderline one by an underwriter who may ask for documents; an offer is signed within 14 days and the money paid out.

  Scenario: Clear approval, signed, paid out
    Given @stub service:bureau.score with
      """javascript
      return {"creditScore":780};
      """
      And @stub service:notify.declineLetter with
      """javascript
      return {};
      """
      And @stub service:core.disburse with
      """javascript
      return {"loanAccount":"L-1"};
      """
    And user:tester @login with role of "System"
    When @start process:personal-loan-application as :c
      | applicant | "ann" |
      | amount | 10000 |
      | months | 36 |
      | monthlyIncome | 3000 |
      And user:tester @login with role of "Applicant"
      And @invoke element:Offer in :c
        | signed | true |
    Then @check :c passed element:Funded
      And @check :c passed element:Underwrite 0 times
      And @check :c data.repayment is 318
      And @check :c data.ratio is 11
      And @check :c status is "end"

  Scenario: Clear decline: unaffordable
    Given @stub service:bureau.score with
      """javascript
      return {"creditScore":720};
      """
      And @stub service:notify.declineLetter with
      """javascript
      return {};
      """
      And @stub service:core.disburse with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:personal-loan-application as :c
      | applicant | "bob" |
      | amount | 30000 |
      | months | 12 |
      | monthlyIncome | 2000 |
    Then @check :c passed element:Declined
      And @check :c passed element:Offer 0 times
      And @check :c status is "end"

  Scenario: Borderline: documents asked, then approved; the offer lapses
    Given @stub service:bureau.score with
      """javascript
      return {"creditScore":640};
      """
      And @stub service:notify.declineLetter with
      """javascript
      return {};
      """
      And @stub service:core.disburse with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:personal-loan-application as :c
      | applicant | "cy" |
      | amount | 15000 |
      | months | 48 |
      | monthlyIncome | 2500 |
      And user:tester @login with role of "Underwriter"
      And @invoke element:Underwrite in :c
        | decision | "documents" |
      And user:tester @login with role of "Applicant"
      And @invoke element:Documents in :c
      And user:tester @login with role of "Underwriter"
      And @invoke element:Underwrite in :c
        | decision | "approve" |
      And @invoke element:OfferLapses in :c
    Then @check :c passed element:Documents
      And @check :c passed element:Lapsed
      And @check :c passed element:Payout 0 times
      And @check :c status is "end"

  Scenario: Borderline: the underwriter declines
    Given @stub service:bureau.score with
      """javascript
      return {"creditScore":600};
      """
      And @stub service:notify.declineLetter with
      """javascript
      return {};
      """
      And @stub service:core.disburse with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:personal-loan-application as :c
      | applicant | "di" |
      | amount | 15000 |
      | months | 48 |
      | monthlyIncome | 2500 |
      And user:tester @login with role of "Underwriter"
      And @invoke element:Underwrite in :c
        | decision | "decline" |
    Then @check :c passed element:Underwrite
      And @check :c passed element:Declined
      And @check :c status is "end"

  Scenario: Approved, the applicant does not sign
    Given @stub service:bureau.score with
      """javascript
      return {"creditScore":750};
      """
      And @stub service:notify.declineLetter with
      """javascript
      return {};
      """
      And @stub service:core.disburse with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:personal-loan-application as :c
      | applicant | "ed" |
      | amount | 5000 |
      | months | 24 |
      | monthlyIncome | 4000 |
      And user:tester @login with role of "Applicant"
      And @invoke element:Offer in :c
        | signed | false |
    Then @check :c passed element:NotSigned
      And @check :c passed element:Payout 0 times
      And @check :c status is "end"
