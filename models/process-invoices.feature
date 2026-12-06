Feature: process-invoices
  An invoice is started and the month's timesheets received one after another until the last is in.

  Scenario: Three timesheets, then all in
    When @start process:process-invoices as :p
      And @invoke element:ReceiveTask_0ulkg7f in :p
        | moreTimesheets | true |
      And @invoke element:ReceiveTask_0ulkg7f in :p
        | moreTimesheets | true |
      And @invoke element:ReceiveTask_0ulkg7f in :p
        | moreTimesheets | false |
    Then @check :p passed element:ReceiveTask_0ulkg7f 3 times
      And @check :p passed element:EndEvent_allIn
      And @check :p status is "end"
