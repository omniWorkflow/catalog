Feature: Expense Claim
  An employee claims expenses; each claim is checked against the category limit (meals 60, hotel 200 a night, travel at cost); a claim over 25 without a receipt goes back to the employee; the manager approves; one over 1,000 or over the limit is audited by finance; it is repaid with the next payroll.

  Scenario: A lunch with a receipt
    Given @stub service:payroll.addExpense with
      """javascript
      return {};
      """
    When @start process:"Expense Claim" as :c
      | employee | "ann" |
      | category | "meals" |
      | amount | 40 |
      | hasReceipt | true |
      And @invoke element:Manager in :c
        | decision | "approve" |
    Then @check :c passed element:Repaid
      And @check :c passed element:AddReceipt 0 times
      And @check :c passed element:Finance 0 times
      And @check :c status is "end"

  Scenario: A hotel over the limit, receipt added, audited down
    Given @stub service:payroll.addExpense with
      """javascript
      return {};
      """
    When @start process:"Expense Claim" as :c
      | employee | "bob" |
      | category | "hotel" |
      | amount | 500 |
      | nights | 2 |
      | hasReceipt | false |
      And @invoke element:AddReceipt in :c
        | hasReceipt | true |
      And @invoke element:Manager in :c
        | decision | "approve" |
      And @invoke element:Finance in :c
        | amount | 400 |
    Then @check :c passed element:AddReceipt
      And @check :c passed element:Finance
      And @check :c passed element:Repaid
      And @check :c data.amount is 400
      And @check :c data.overLimit is true
      And @check :c status is "end"

  Scenario: The manager refuses
    Given @stub service:payroll.addExpense with
      """javascript
      return {};
      """
    When @start process:"Expense Claim" as :c
      | employee | "cy" |
      | category | "travel" |
      | amount | 120 |
      | hasReceipt | true |
      And @invoke element:Manager in :c
        | decision | "reject" |
    Then @check :c passed element:Rejected
      And @check :c passed element:Payroll 0 times
      And @check :c status is "end"
