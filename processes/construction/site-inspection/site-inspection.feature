Feature: Site Inspection
  A site inspection records findings and closes a compliant inspection or routes defects through corrective action and reinspection, closing only when a reinspection finds no defects.

  Scenario: Compliant site
    Given @stub service:construction.prepareChecklist with
      """javascript
      return {};
      """
    And @stub service:construction.scheduleReinspection with
      """javascript
      return {};
      """
    And @stub service:construction.closeInspection with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:site-inspection as :c
    And user:tester @login with role of "Inspector"
    And @invoke element:Inspect in :c
      | defects | false |
    Then @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Defects are corrected and the reinspection finds the site compliant
    Given @stub service:construction.prepareChecklist with
      """javascript
      return {};
      """
    And @stub service:construction.scheduleReinspection with
      """javascript
      return {};
      """
    And @stub service:construction.closeInspection with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:site-inspection as :c
    And user:tester @login with role of "Inspector"
    And @invoke element:Inspect in :c
      | defects | true |
    And user:tester @login with role of "SiteManager"
    And @invoke element:Corrective in :c
    Then @check :c passed element:Reinspect
    And user:tester @login with role of "Inspector"
    When @invoke element:Inspect in :c
      | defects | false |
    Then @check :c passed element:Inspect 2 times
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: A reinspection that still finds defects sends them back for correction again
    Given @stub service:construction.prepareChecklist with
      """javascript
      return {};
      """
    And @stub service:construction.scheduleReinspection with
      """javascript
      return {};
      """
    And @stub service:construction.closeInspection with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:site-inspection as :c
    And user:tester @login with role of "Inspector"
    And @invoke element:Inspect in :c
      | defects | true |
    And user:tester @login with role of "SiteManager"
    And @invoke element:Corrective in :c
    And user:tester @login with role of "Inspector"
    And @invoke element:Inspect in :c
      | defects | true |
    And user:tester @login with role of "SiteManager"
    And @invoke element:Corrective in :c
    And user:tester @login with role of "Inspector"
    And @invoke element:Inspect in :c
      | defects | false |
    Then @check :c passed element:Corrective 2 times
      And @check :c passed element:Inspect 3 times
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: An inspection that does not say whether defects were found is not closed
    Given @stub service:construction.prepareChecklist with
      """javascript
      return {};
      """
    And @stub service:construction.scheduleReinspection with
      """javascript
      return {};
      """
    And @stub service:construction.closeInspection with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:site-inspection as :c
    And user:tester @login with role of "Inspector"
    And @invoke element:Inspect in :c
    Then @check :c element:Corrective status is "wait"
