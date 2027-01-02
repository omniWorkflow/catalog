Feature: Data Breach Response
  A suspected breach is contained first, then assessed; one involving personal data must be reported to the regulator within 72 hours of its confirmation (the data protection officer is warned at 48; at 72 the late report is escalated to senior management, and the report still made with the reasons for the delay), and the people affected are told when the risk to them is high; a review follows every confirmed breach.

  Scenario: A false alarm
    Given @stub service:notify.dpo with
      """javascript
      return {};
      """
      And @stub service:notify.affected with
      """javascript
      return {};
      """
      And @stub service:notify.lateBreachReport with
      """javascript
      return {};
      """
    And user:tester @login with role of "SecurityTeam"
    When @start process:data-breach-response as :c
      | summary | "Odd login" |
      And @invoke element:Contain in :c
      And @invoke element:Assess in :c
        | confirmed | false |
    Then @check :c passed element:FalseAlarm
      And @check :c passed element:Notify 0 times
      And @check :c status is "end"

  Scenario: Personal data, high risk: reported late in the window, people told
    Given @stub service:notify.dpo with
      """javascript
      return {};
      """
      And @stub service:notify.affected with
      """javascript
      return {};
      """
      And @stub service:notify.lateBreachReport with
      """javascript
      return {};
      """
    And user:tester @login with role of "SecurityTeam"
    When @start process:data-breach-response as :c
      | summary | "Customer list exposed" |
      And @invoke element:Contain in :c
      And @invoke element:Assess in :c
        | confirmed | true |
        | personalData | true |
        | highRisk | true |
      And @invoke element:Warn in :c
      And user:tester @login with role of "DPO"
      And @invoke element:Notify in :c
        | reference | "ICO-55" |
      And user:tester @login with role of "SecurityTeam"
      And @invoke element:Review in :c
        | lessons | "Rotate keys" |
    Then @check :c passed element:WarnDpo
      And @check :c passed element:Warned
      And @check :c passed element:TellPeople
      And @check :c passed element:Closed
      And @check :c status is "end"

  Scenario: Personal data, low risk: reported, nobody told
    Given @stub service:notify.dpo with
      """javascript
      return {};
      """
      And @stub service:notify.affected with
      """javascript
      return {};
      """
      And @stub service:notify.lateBreachReport with
      """javascript
      return {};
      """
    And user:tester @login with role of "SecurityTeam"
    When @start process:data-breach-response as :c
      | summary | "Encrypted laptop lost" |
      And @invoke element:Contain in :c
      And @invoke element:Assess in :c
        | confirmed | true |
        | personalData | true |
        | highRisk | false |
      And user:tester @login with role of "DPO"
      And @invoke element:Notify in :c
        | reference | "ICO-56" |
      And user:tester @login with role of "SecurityTeam"
      And @invoke element:Review in :c
        | lessons | "None" |
    Then @check :c passed element:Closed
      And @check :c passed element:TellPeople 0 times
      And @check :c status is "end"

  Scenario: No personal data: straight to review
    Given @stub service:notify.dpo with
      """javascript
      return {};
      """
      And @stub service:notify.affected with
      """javascript
      return {};
      """
      And @stub service:notify.lateBreachReport with
      """javascript
      return {};
      """
    And user:tester @login with role of "SecurityTeam"
    When @start process:data-breach-response as :c
      | summary | "Build server compromised" |
      And @invoke element:Contain in :c
      And @invoke element:Assess in :c
        | confirmed | true |
        | personalData | false |
      And @invoke element:Review in :c
        | lessons | "Patch faster" |
    Then @check :c passed element:Closed
      And @check :c passed element:Notify 0 times
      And @check :c status is "end"

  Scenario: Not reported within 72 hours: escalated, then reported late
    Given @stub service:notify.dpo with
      """javascript
      return {};
      """
      And @stub service:notify.affected with
      """javascript
      return {};
      """
      And @stub service:notify.lateBreachReport with
      """javascript
      return {};
      """
    And user:tester @login with role of "SecurityTeam"
    When @start process:data-breach-response as :c
      | summary | "Payroll file emailed out" |
      And @invoke element:Contain in :c
      And @invoke element:Assess in :c
        | confirmed | true |
        | personalData | true |
        | highRisk | false |
      And @invoke element:Warn in :c
      And @invoke element:Overdue in :c
      And user:tester @login with role of "DPO"
      And @invoke element:Notify in :c
        | reference | "ICO-57" |
        | delayReason | "Scope unclear until forensics finished" |
      And user:tester @login with role of "SecurityTeam"
      And @invoke element:Review in :c
        | lessons | "Report on partial facts" |
    Then @check :c passed element:EscalateLate
      And @check :c passed element:Escalated
      And @check :c passed element:Closed
      And @check :c status is "end"
