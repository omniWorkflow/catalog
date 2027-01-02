Feature: Committee Approval
  A committee reviews a proposal and records approval or returns it for changes: the owner revises it and it goes back to the committee for review, or the owner withdraws it.

  Scenario: Committee approves
    Given @stub service:governance.routeProposal with
      """javascript
      return {};
      """
    And @stub service:governance.recordCommitteeApproval with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:committee-approval as :c
    And user:tester @login with role of "CommitteeMember"
    And @invoke element:Review in :c
      | approved | true |
    Then @check :c passed element:Approved
      And @check :c status is "end"

  Scenario: Committee requests changes; the revised proposal is reviewed again and approved
    Given @stub service:governance.routeProposal with
      """javascript
      return {};
      """
    And @stub service:governance.recordCommitteeApproval with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:committee-approval as :c
    And user:tester @login with role of "CommitteeMember"
    And @invoke element:Review in :c
      | approved | false |
    And user:tester @login with role of "ProposalOwner"
    And @invoke element:Changes in :c
      | withdrawn | false |
    And user:tester @login with role of "CommitteeMember"
    And @invoke element:Review in :c
      | approved | true |
    Then @check :c passed element:Changes 1 times
      And @check :c passed element:Route 2 times
      And @check :c passed element:Review 2 times
      And @check :c passed element:Approved
      And @check :c status is "end"

  Scenario: Committee requests changes and the owner withdraws the proposal
    Given @stub service:governance.routeProposal with
      """javascript
      return {};
      """
    And @stub service:governance.recordCommitteeApproval with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:committee-approval as :c
    And user:tester @login with role of "CommitteeMember"
    And @invoke element:Review in :c
      | approved | false |
    And user:tester @login with role of "ProposalOwner"
    And @invoke element:Changes in :c
      | withdrawn | true |
    Then @check :c passed element:Withdrawn
      And @check :c passed element:Record 0 times
      And @check :c status is "end"
