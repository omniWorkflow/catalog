Feature: Deliverable Acceptance
  A project deliverable is validated, reviewed by the client, and closed when accepted; a deliverable that fails validation or that the client rejects is corrected or reworked and comes back for validation and client review, unless the project team withdraws it.

  Scenario: Validated and accepted
    Given @stub service:project.validateDeliverable with
      """javascript
      return {"quality":true};
      """
    And @stub service:project.closeDeliverable with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:deliverable-acceptance as :c
    And user:tester @login with role of "Client"
    And @invoke element:Review in :c
      | accepted | true |
    Then @check :c passed element:AcceptedEnd
      And @check :c passed element:Validate 1 times
      And @check :c status is "end"

  Scenario: Validation failed; corrected, validated again and accepted
    Given @stub service:project.validateDeliverable with
      """javascript
      return {"quality": data.resubmit == true};
      """
    And @stub service:project.closeDeliverable with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:deliverable-acceptance as :c
    And user:tester @login with role of "ProjectTeam"
    And @invoke element:Correct in :c
      | resubmit | true |
    And user:tester @login with role of "Client"
    And @invoke element:Review in :c
      | accepted | true |
    Then @check :c passed element:Validate 2 times
      And @check :c passed element:Review 1 times
      And @check :c passed element:AcceptedEnd
      And @check :c passed element:Correction 0 times
      And @check :c status is "end"

  Scenario: Validation failed; the project team withdraws the deliverable
    Given @stub service:project.validateDeliverable with
      """javascript
      return {"quality":false};
      """
    And @stub service:project.closeDeliverable with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:deliverable-acceptance as :c
    And user:tester @login with role of "ProjectTeam"
    And @invoke element:Correct in :c
      | resubmit | false |
    Then @check :c passed element:Correction
      And @check :c passed element:Review 0 times
      And @check :c passed element:Close 0 times
      And @check :c status is "end"

  Scenario: Client requests rework; reworked, validated and reviewed again
    Given @stub service:project.validateDeliverable with
      """javascript
      return {"quality":true};
      """
    And @stub service:project.closeDeliverable with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:deliverable-acceptance as :c
    And user:tester @login with role of "Client"
    And @invoke element:Review in :c
      | accepted | false |
    And user:tester @login with role of "ProjectTeam"
    And @invoke element:Rework in :c
      | resubmit | true |
    And user:tester @login with role of "Client"
    And @invoke element:Review in :c
      | accepted | true |
    Then @check :c passed element:Validate 2 times
      And @check :c passed element:Review 2 times
      And @check :c passed element:AcceptedEnd
      And @check :c passed element:ReworkEnd 0 times
      And @check :c status is "end"

  Scenario: Client requests rework; the project team withdraws the deliverable
    Given @stub service:project.validateDeliverable with
      """javascript
      return {"quality":true};
      """
    And @stub service:project.closeDeliverable with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:deliverable-acceptance as :c
    And user:tester @login with role of "Client"
    And @invoke element:Review in :c
      | accepted | false |
    And user:tester @login with role of "ProjectTeam"
    And @invoke element:Rework in :c
      | resubmit | false |
    Then @check :c passed element:ReworkEnd
      And @check :c passed element:Close 0 times
      And @check :c status is "end"
