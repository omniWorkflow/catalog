Feature: Citizen Complaint
  A citizen complaint is classified as urgent or routine, investigated or routed accordingly, resolved, and closed; the citizen is told the outcome either way.

  Scenario: Urgent complaint investigated
    Given @stub service:government.classifyComplaint with
      """javascript
      return {"urgent":true};
      """
    And @stub service:government.notifyCitizen with
      """javascript
      return {};
      """
    And @stub service:government.closeComplaint with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:citizen-complaint as :c
    And user:tester @login with role of "CaseOfficer"
    And @invoke element:Investigate in :c
    And @invoke element:Respond in :c
    Then @check :c passed element:Respond
      And @check :c passed element:TellCitizen 0 times
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Routine complaint routed, resolved, and the citizen told
    Given @stub service:government.classifyComplaint with
      """javascript
      return {"urgent":false};
      """
    And @stub service:government.notifyCitizen with
      """javascript
      return {};
      """
    And @stub service:government.closeComplaint with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:citizen-complaint as :c
    And user:tester @login with role of "ServiceCoordinator"
    And @invoke element:Route in :c
    And user:tester @login with role of "DepartmentOwner"
    And @invoke element:Resolve in :c
    Then @check :c passed element:TellCitizen
      And @check :c passed element:RoutineClosed
      And @check :c status is "end"
