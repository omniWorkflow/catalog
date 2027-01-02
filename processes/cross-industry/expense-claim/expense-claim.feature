Feature: Expense Claim
  An employee claims expenses; each claim is checked against the category limit (meals 60, hotel 200 a night, travel at cost); a claim over 25 without a receipt goes back to the employee, and is not repaid if they have none; the manager approves, and the employee is told of a refusal; one over 1,000 or over the limit is audited by finance, who set the amount allowed (never more than claimed); it is repaid with the next payroll.

  Scenario: A lunch with a receipt
    Given @stub service:payroll.addExpense with
      """javascript
      return {};
      """
      And @stub service:expenses.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:expense-claim as :c
      | employee | "ann" |
      | category | "meals" |
      | amount | 40 |
      | hasReceipt | true |
      And user:tester @login with role of "Manager"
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
      And @stub service:expenses.notifyEmployee with
      """javascript
      return {};
      """
    And the resources:
      | name  | groups       |
      | Fiona | FinanceAudit |
    And user:tester @login with role of "System"
    When @start process:expense-claim as :c
      | employee | "bob" |
      | category | "hotel" |
      | amount | 500 |
      | nights | 2 |
      | hasReceipt | false |
      And user:tester @login with role of "Employee"
      And @invoke element:AddReceipt in :c
        | hasReceipt | true |
      And user:tester @login with role of "Manager"
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:Fiona @login
      And @invoke element:Finance in :c
        | amountAllowed | 400 |
    Then @check :c passed element:AddReceipt
      And @check :c passed element:Finance
      And @check :c passed element:Repaid
      And @check :c data.amountRepaid is 400
      And @check :c data.amount is 500
      And @check :c data.overLimit is true
      And @check :c status is "end"

  Scenario: The manager refuses
    Given @stub service:payroll.addExpense with
      """javascript
      return {};
      """
      And @stub service:expenses.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:expense-claim as :c
      | employee | "cy" |
      | category | "travel" |
      | amount | 120 |
      | hasReceipt | true |
      And user:tester @login with role of "Manager"
      And @invoke element:Manager in :c
        | decision | "reject" |
    Then @check :c passed element:TellRejected
      And @check :c passed element:Rejected
      And @check :c passed element:Payroll 0 times
      And @check :c status is "end"

  Scenario: The employee has no receipt to attach: the claim is not repaid
    Given @stub service:payroll.addExpense with
      """javascript
      return {};
      """
      And @stub service:expenses.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:expense-claim as :c
      | employee | "di" |
      | category | "meals" |
      | amount | 45 |
      | hasReceipt | false |
      And user:tester @login with role of "Employee"
      And @invoke element:AddReceipt in :c
        | hasReceipt | false |
    Then @check :c passed element:NoReceipt
      And @check :c passed element:AddReceipt 1 times
      And @check :c passed element:Manager 0 times
      And @check :c passed element:Payroll 0 times
      And @check :c status is "end"

  Scenario: Finance cannot allow more than was claimed
    Given @stub service:payroll.addExpense with
      """javascript
      return {};
      """
      And @stub service:expenses.notifyEmployee with
      """javascript
      return {};
      """
    And the resources:
      | name  | groups       |
      | Fiona | FinanceAudit |
    And user:tester @login with role of "System"
    When @start process:expense-claim as :c
      | employee | "ed" |
      | category | "travel" |
      | amount | 1200 |
      | hasReceipt | true |
      And user:tester @login with role of "Manager"
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:Fiona @login
      And @invoke element:Finance in :c
        | amountAllowed | 1500 |
    Then @check :c passed element:Finance
      And @check :c data.amountRepaid is 1200
      And @check :c passed element:Repaid
      And @check :c status is "end"
