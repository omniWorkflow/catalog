Feature: Committee Approval
  A committee reviews a proposal and records approval or returns it for changes.

  Scenario: Committee approves
    Given @stub service:governance.routeProposal with
      """javascript
      return {};
      """
    Given @stub service:governance.recordCommitteeApproval with
      """javascript
      return {};
      """
    When @start process:"Committee Approval" as :c
    And @invoke element:Review in :c
      | approved | true |
    Then @check :c passed element:Approved
      And @check :c status is "end"

  Scenario: Committee requests changes
    Given @stub service:governance.routeProposal with
      """javascript
      return {};
      """
    Given @stub service:governance.recordCommitteeApproval with
      """javascript
      return {};
      """
    When @start process:"Committee Approval" as :c
    And @invoke element:Review in :c
      | approved | false |
    And @invoke element:Changes in :c
    Then @check :c passed element:Returned
      And @check :c status is "end"
