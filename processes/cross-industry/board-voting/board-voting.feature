Feature: Board Voting
  A board vote tallies quorum and the decision, recording an approved or rejected resolution or adjourning when quorum is not met.

  Scenario: Board approves resolution
    Given @stub service:governance.distributeMaterials with
      """javascript
      return {};
      """
    And @stub service:governance.tallyVotes with
      """javascript
      return {"quorum":true,"approved":true};
      """
    And @stub service:governance.recordResolution with
      """javascript
      return {};
      """
    And user:tester @login
    When @start process:board-voting as :c
    Then @check :c passed element:Approved
      And @check :c status is "end"

  Scenario: Board rejects resolution
    Given @stub service:governance.distributeMaterials with
      """javascript
      return {};
      """
    And @stub service:governance.tallyVotes with
      """javascript
      return {"quorum":true,"approved":false};
      """
    And @stub service:governance.recordResolution with
      """javascript
      return {};
      """
    And user:tester @login
    When @start process:board-voting as :c
    Then @check :c passed element:Rejected
      And @check :c status is "end"

  Scenario: Quorum not met
    Given @stub service:governance.distributeMaterials with
      """javascript
      return {};
      """
    And @stub service:governance.tallyVotes with
      """javascript
      return {"quorum":false};
      """
    And @stub service:governance.recordResolution with
      """javascript
      return {};
      """
    And user:tester @login
    When @start process:board-voting as :c
    Then @check :c passed element:Adjourned
      And @check :c status is "end"
