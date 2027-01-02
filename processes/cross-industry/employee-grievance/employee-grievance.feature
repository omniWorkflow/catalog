Feature: Employee Grievance
  An employee raises a grievance: HR triages it, a minor one is first tried informally by the manager, a serious or unresolved one is investigated, an upheld one is acted on, the employee is told and has ten days to appeal to a panel; an overturned outcome is acted on by HR, and the employee is told the appeal decision.

  Scenario: Minor, resolved informally, no appeal in ten days
    Given @stub service:hr.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "HR"
    When @start process:employee-grievance as :c
      | employee | "ana.ruiz" |
      | category | "other" |
      And @invoke element:Triage in :c
        | severity | "minor" |
      And user:tester @login with role of "Manager"
      And @invoke element:Informal in :c
        | resolved | true |
      And @invoke element:WindowClosed in :c
    Then @check :c passed element:Tell
      And @check :c passed element:NoAppeal
      And @check :c passed element:Investigate 0 times
      And @check :c status is "end"

  Scenario: Serious, upheld and acted on; appealed to the panel
    Given @stub service:hr.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "HR"
    When @start process:employee-grievance as :c
      | employee | "tom.lee" |
      | category | "conduct" |
      And @invoke element:Triage in :c
        | severity | "serious" |
      And user:tester @login with role of "Investigator"
      And @invoke element:Investigate in :c
        | finding | "upheld" |
      And user:tester @login with role of "HR"
      And @invoke element:TakeAction in :c
        | action | "Written warning" |
      And user:tester @login with role of "Employee"
      And @invoke element:AppealWindow in :c
        | appeal | true |
      And user:tester @login with role of "AppealPanel"
      And @invoke element:Panel in :c
        | panelDecision | "outcome-stands" |
    Then @check :c passed element:TakeAction
      And @check :c passed element:Panel
      And @check :c passed element:ActOnAppeal 0 times
      And @check :c passed element:TellAppeal
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Minor but unresolved: investigated, not upheld, accepted
    Given @stub service:hr.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "HR"
    When @start process:employee-grievance as :c
      | employee | "lisa.wang" |
      | category | "pay" |
      And @invoke element:Triage in :c
        | severity | "minor" |
      And user:tester @login with role of "Manager"
      And @invoke element:Informal in :c
        | resolved | false |
      And user:tester @login with role of "Investigator"
      And @invoke element:Investigate in :c
        | finding | "not-upheld" |
      And user:tester @login with role of "Employee"
      And @invoke element:AppealWindow in :c
        | appeal | false |
    Then @check :c passed element:Investigate
      And @check :c passed element:Closed
      And @check :c passed element:TakeAction 0 times
      And @check :c passed element:Panel 0 times
      And @check :c status is "end"

  Scenario: Not upheld, appealed, and the panel overturns it: HR acts on the new outcome and the employee is told
    Given @stub service:hr.notifyEmployee with
      """javascript
      return {};
      """
    And user:tester @login with role of "HR"
    When @start process:employee-grievance as :c
      | employee | "sam.ito" |
      | category | "safety" |
      And @invoke element:Triage in :c
        | severity | "serious" |
      And user:tester @login with role of "Investigator"
      And @invoke element:Investigate in :c
        | finding | "not-upheld" |
      And user:tester @login with role of "Employee"
      And @invoke element:AppealWindow in :c
        | appeal | true |
      And user:tester @login with role of "AppealPanel"
      And @invoke element:Panel in :c
        | panelDecision | "overturned" |
      And user:tester @login with role of "HR"
      And @invoke element:ActOnAppeal in :c
        | appealAction | "Safety procedure changed" |
    Then @check :c passed element:TakeAction 0 times
      And @check :c passed element:ActOnAppeal
      And @check :c passed element:TellAppeal
      And @check :c passed element:Closed
      And @check :c status is "end"
