Feature: Budget Request Approval
  A department asks for budget: an incomplete request goes back to its author and lapses after 30 days, finance gives a recommendation, the department head decides up to 50,000 and the executive committee above it; an approved request becomes a budget line, and the requester is told the outcome.

  Scenario: A small request, supported and approved
    Given @stub service:budget.allocate with
      """javascript
      return {"budgetLine":"BL-1"};
      """
      And @stub service:budget.notifyRequester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:budget-request-approval as :c
      | department | "IT" |
      | amount | 20000 |
      | purpose | "Laptops" |
      And user:tester @login with role of "FinanceAnalyst"
      And @invoke element:FinanceReview in :c
        | recommendation | "support" |
      And user:tester @login with role of "DepartmentHead"
      And @invoke element:DeptHead in :c
        | decision | "approve" |
    Then @check :c passed element:Allocated
      And @check :c passed element:InformApproved
      And @check :c passed element:Inform 0 times
      And @check :c passed element:Committee 0 times
      And @check :c data.budgetLine is "BL-1"
      And @check :c status is "end"

  Scenario: Incomplete, then large: the committee rejects it
    Given @stub service:budget.allocate with
      """javascript
      return {};
      """
      And @stub service:budget.notifyRequester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:budget-request-approval as :c
      | department | "Ops" |
      | amount | 80000 |
      | purpose | "" |
      And user:tester @login with role of "Requester"
      And @invoke element:ReturnToAuthor in :c
        | purpose | "New warehouse racking" |
        | amount | 80000 |
      And user:tester @login with role of "FinanceAnalyst"
      And @invoke element:FinanceReview in :c
        | recommendation | "support" |
      And user:tester @login with role of "ExecutiveCommittee"
      And @invoke element:Committee in :c
        | decision | "reject" |
    Then @check :c passed element:ReturnToAuthor
      And @check :c passed element:Committee
      And @check :c passed element:NotAllocated
      And @check :c passed element:Allocate 0 times
      And @check :c status is "end"

  Scenario: Finance does not support it
    Given @stub service:budget.allocate with
      """javascript
      return {};
      """
      And @stub service:budget.notifyRequester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:budget-request-approval as :c
      | department | "Sales" |
      | amount | 5000 |
      | purpose | "Team event" |
      And user:tester @login with role of "FinanceAnalyst"
      And @invoke element:FinanceReview in :c
        | recommendation | "decline" |
    Then @check :c passed element:Inform
      And @check :c passed element:NotAllocated
      And @check :c passed element:Tier 0 times
      And @check :c status is "end"

  Scenario: An incomplete request the author never completes lapses and the author is told
    Given @stub service:budget.allocate with
      """javascript
      return {};
      """
      And @stub service:budget.notifyRequester with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:budget-request-approval as :c
      | department | "HR" |
      | amount | 0 |
      | purpose | "Training" |
      And @invoke element:IncompleteLapsed in :c
    Then @check :c passed element:IncompleteLapsed
      And @check :c passed element:Inform
      And @check :c passed element:NotAllocated
      And @check :c passed element:FinanceReview 0 times
      And @check :c status is "end"
