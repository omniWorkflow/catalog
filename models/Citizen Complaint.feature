Feature: Citizen Complaint
  A citizen complaint is classified as urgent or routine, investigated or routed accordingly, resolved, and closed with a response.

  Scenario: Urgent complaint investigated
    Given @stub service:government.classifyComplaint with
      """javascript
      return {"urgent":true};
      """
    Given @stub service:government.closeComplaint with
      """javascript
      return {};
      """
    When @start process:"Citizen Complaint" as :c
    And @invoke element:Investigate in :c
    And @invoke element:Respond in :c
    Then @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Routine complaint routed
    Given @stub service:government.classifyComplaint with
      """javascript
      return {"urgent":false};
      """
    Given @stub service:government.closeComplaint with
      """javascript
      return {};
      """
    When @start process:"Citizen Complaint" as :c
    And @invoke element:Route in :c
    And @invoke element:Resolve in :c
    Then @check :c passed element:RoutineClosed
      And @check :c status is "end"
