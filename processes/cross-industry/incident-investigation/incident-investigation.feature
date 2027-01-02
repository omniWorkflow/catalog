Feature: Incident Investigation
  The investigation's steps are done in any order (an ad-hoc sub-process); it ends when all are done, or as soon as the
  logs show the cause; then the report is written.

  Scenario: All three steps, in the investigator's order
    Given user:tester @login with role of "System"
    When @start process:incident-investigation as :i
      | summary | "Server room flooded" |
      | severity | "high" |
      And user:tester @login with role of "Investigator"
      And @invoke element:Evidence in :i
        | items | 12 |
      And @invoke element:Interview in :i
        | statements | 4 |
      And @invoke element:Logs in :i
        | causeFound | false |
    Then @check :i element:Report status is "wait"
    When @invoke element:Report in :i
        | cause | "A burst pipe" |
    Then @check :i passed element:Closed
      And @check :i status is "end"

  Scenario: The logs show the cause first: the rest is not needed
    Given user:tester @login with role of "System"
    When @start process:incident-investigation as :i
      | summary | "Orders lost" |
      | severity | "low" |
      And user:tester @login with role of "Investigator"
      And @invoke element:Logs in :i
        | causeFound | true |
    Then @check :i element:Report status is "wait"
      And @check :i has 0 items of element:Interview with status "wait"
    When @invoke element:Report in :i
        | cause | "A failed deployment" |
    Then @check :i passed element:Closed
      And @check :i status is "end"
