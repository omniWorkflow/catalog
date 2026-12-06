Feature: invoicing
  On the first of the month the billable hours are found; with none, no invoice. Otherwise the invoice is sent (a
  message flow starts the customer's pool), then whichever comes first: the customer's payment (a message flow to
  Payment Received), which settles it, or 14 days, which send a reminder and wait again.

  Scenario: Paid before a reminder
    When @start process:invoicing as :i
        | billableHours | 32 |
    Then @check :i passed element:ServiceTask_0hxiufq
      And @check :i element:UserTask_0wx3tbo status is "wait"
    When @invoke element:UserTask_0wx3tbo in :i
      And @invoke element:UserTask_18i4l0w in :i
    Then @check :i passed element:ReceiveTask_16xzizy
      And @check :i passed element:EndEvent_1b1au5y
      And @check :i element:IntermediateCatchEvent_0i2rmds status is "cancelled"
      And @check :i passed element:ServiceTask_01jk7ub 0 times
      And @check :i status is "end"

  Scenario: 14 days without payment: reminded, then paid
    When @start process:invoicing as :i
        | billableHours | 12 |
      And @invoke element:IntermediateCatchEvent_0i2rmds in :i
    Then @check :i passed element:ServiceTask_01jk7ub 1 times
    When @invoke element:UserTask_0wx3tbo in :i
      And @invoke element:UserTask_18i4l0w in :i
    Then @check :i passed element:EndEvent_1b1au5y
      And @check :i status is "end"

  Scenario: Nothing billable: no invoice
    When @start process:invoicing as :i
        | billableHours | 0 |
    Then @check :i passed element:EndEvent_0oi03p6
      And @check :i passed element:ServiceTask_0hxiufq 0 times
