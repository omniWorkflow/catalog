Feature: Board Voting
  A board vote tallies quorum and the decision, recording an approved or rejected resolution or adjourning when quorum is not met.

  Scenario: Board approves resolution
    Given @stub service:governance.distributeMaterials with
      """javascript
      return {};
      """
    Given @stub service:governance.tallyVotes with
      """javascript
      return {"quorum":true,"approved":true};
      """
    Given @stub service:governance.recordResolution with
      """javascript
      return {};
      """
    When @start process:"Board Voting" as :c
    Then @check :c passed element:Approved
      And @check :c status is "end"

  Scenario: Board rejects resolution
    Given @stub service:governance.distributeMaterials with
      """javascript
      return {};
      """
    Given @stub service:governance.tallyVotes with
      """javascript
      return {"quorum":true,"approved":false};
      """
    Given @stub service:governance.recordResolution with
      """javascript
      return {};
      """
    When @start process:"Board Voting" as :c
    Then @check :c passed element:Rejected
      And @check :c status is "end"

  Scenario: Quorum not met
    Given @stub service:governance.distributeMaterials with
      """javascript
      return {};
      """
    Given @stub service:governance.tallyVotes with
      """javascript
      return {"quorum":false};
      """
    Given @stub service:governance.recordResolution with
      """javascript
      return {};
      """
    When @start process:"Board Voting" as :c
    Then @check :c passed element:Adjourned
      And @check :c status is "end"
