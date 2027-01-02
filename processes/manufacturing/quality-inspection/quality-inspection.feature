Feature: Quality Inspection
  A finished batch is inspected against its specification; a pass is released; a minor defect can be reworked once and re-inspected; a major one, or a second failure, goes to the quality manager to scrap or release under a concession, and a scrap opens a corrective action.

  Scenario: Passes
    Given @stub service:mes.scrap with
      """javascript
      return {};
      """
      And @stub service:mes.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "Inspector"
    When @start process:quality-inspection as :c
      | batch | "B-1" |
      And @invoke element:Inspect in :c
        | result | "pass" |
    Then @check :c passed element:Released
      And @check :c passed element:Rework 0 times
      And @check :c status is "end"

  Scenario: Minor, reworked, passes
    Given @stub service:mes.scrap with
      """javascript
      return {};
      """
      And @stub service:mes.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "Inspector"
    When @start process:quality-inspection as :c
      | batch | "B-2" |
      And @invoke element:Inspect in :c
        | result | "minor" |
      And user:tester @login with role of "Production"
      And @invoke element:Rework in :c
      And user:tester @login with role of "Inspector"
      And @invoke element:Inspect in :c
        | result | "pass" |
    Then @check :c passed element:Rework
      And @check :c passed element:Released
      And @check :c data.inspections is 2
      And @check :c status is "end"

  Scenario: Minor twice: released under a concession
    Given @stub service:mes.scrap with
      """javascript
      return {};
      """
      And @stub service:mes.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "Inspector"
    When @start process:quality-inspection as :c
      | batch | "B-3" |
      And @invoke element:Inspect in :c
        | result | "minor" |
      And user:tester @login with role of "Production"
      And @invoke element:Rework in :c
      And user:tester @login with role of "Inspector"
      And @invoke element:Inspect in :c
        | result | "minor" |
      And user:tester @login with role of "QualityManager"
      And @invoke element:Manager in :c
        | disposition | "concession" |
    Then @check :c passed element:Manager
      And @check :c passed element:Released
      And @check :c passed element:Scrap 0 times
      And @check :c status is "end"

  Scenario: Major: scrapped, a corrective action
    Given @stub service:mes.scrap with
      """javascript
      return {};
      """
      And @stub service:mes.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "Inspector"
    When @start process:quality-inspection as :c
      | batch | "B-4" |
      And @invoke element:Inspect in :c
        | result | "major" |
      And user:tester @login with role of "QualityManager"
      And @invoke element:Manager in :c
        | disposition | "scrap" |
      And user:tester @login with role of "QualityEngineer"
      And @invoke element:Capa in :c
        | rootCause | "Worn tool" |
    Then @check :c passed element:Capa
      And @check :c passed element:Scrapped
      And @check :c passed element:Rework 0 times
      And @check :c status is "end"

  Scenario: A major defect with no decision recorded is not released: the quality manager is asked again
    Given @stub service:mes.scrap with
      """javascript
      return {};
      """
      And @stub service:mes.release with
      """javascript
      return {};
      """
    And user:tester @login with role of "Inspector"
    When @start process:quality-inspection as :c
      | batch | "B-5" |
      And @invoke element:Inspect in :c
        | result | "major" |
      And user:tester @login with role of "QualityManager"
      And @invoke element:Manager in :c
    Then @check :c passed element:Release 0 times
      And @check :c passed element:Scrap 0 times
    When @invoke element:Manager in :c
        | disposition | "scrap" |
      And user:tester @login with role of "QualityEngineer"
      And @invoke element:Capa in :c
        | rootCause | "Contaminated resin" |
    Then @check :c passed element:Manager 2 times
      And @check :c passed element:Scrapped
      And @check :c passed element:Release 0 times
      And @check :c status is "end"
