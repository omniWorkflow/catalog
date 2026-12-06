Feature: Budget Request Approval
  A department asks for budget: an incomplete request goes back to its author, finance gives a recommendation, the department head decides up to 50,000 and the executive committee above it; an approved request becomes a budget line.

  Scenario: A small request, supported and approved
    Given @stub service:budget.allocate with
      """javascript
      return {"budgetLine":"BL-1"};
      """
      And @stub service:budget.notifyRequester with
      """javascript
      return {};
      """
    When @start process:"Budget Request Approval" as :c
      | department | "IT" |
      | amount | 20000 |
      | purpose | "Laptops" |
      And @invoke element:FinanceReview in :c
        | recommendation | "support" |
      And @invoke element:DeptHead in :c
        | decision | "approve" |
    Then @check :c passed element:Allocated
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
    When @start process:"Budget Request Approval" as :c
      | department | "Ops" |
      | amount | 80000 |
      | purpose | "" |
      And @invoke element:ReturnToAuthor in :c
        | purpose | "New warehouse racking" |
        | amount | 80000 |
      And @invoke element:FinanceReview in :c
        | recommendation | "support" |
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
    When @start process:"Budget Request Approval" as :c
      | department | "Sales" |
      | amount | 5000 |
      | purpose | "Team event" |
      And @invoke element:FinanceReview in :c
        | recommendation | "decline" |
    Then @check :c passed element:Inform
      And @check :c passed element:NotAllocated
      And @check :c passed element:Tier 0 times
      And @check :c status is "end"
