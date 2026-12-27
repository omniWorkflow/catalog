Feature: process-invoices
  On the first of the month an invoice is started and the month's timesheets received one after another until the last is in; each is sent on to the timesheets team, which processes it.

  Scenario: Three timesheets, then all in
    When @start process:process-invoices as :p
      And @invoke element:ReceiveTask_0ulkg7f in :p
        | moreTimesheets | true |
      And @invoke element:ReceiveTask_0ulkg7f in :p
        | moreTimesheets | true |
      And @invoke element:ReceiveTask_0ulkg7f in :p
        | moreTimesheets | false |
    Then @check :p passed element:ReceiveTask_0ulkg7f 3 times
      And @check :p passed element:ServiceTask_0z24tjo 3 times
      And @check :p passed element:TimesheetProcessed 3 times
      And @check :p passed element:EndEvent_allIn
      And @check :p status is "end"
