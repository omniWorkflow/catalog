Feature: Spend approval
  Background:
    Given the resources:
      | name | groups       | covers     |
      | Bea  | BudgetHolder | CC100     |
      | Ravi | BudgetHolder | CC200     |
      | Ann  | Staff        |            |

  Scenario: The cost centre's budget holder; a small order in 3 working days
    Given a task with "actors.requestor" = "Ann" and "costCentre" = "CC200" and "amount" = 800
    And it is Monday 9:00
    When the task is created
    Then it is assigned to "Ravi"
    And it is due in 3 working days

  Scenario: A large order: high priority, in 1 working day
    Given a task with "actors.requestor" = "Ann" and "costCentre" = "CC100" and "amount" = 40000
    And it is Monday 9:00
    When the task is created
    Then it is assigned to "Bea"
    And it is high
    And it is due in 1 working day

  Scenario: A mid-size order: in 2 working days
    Given a task with "actors.requestor" = "Ann" and "costCentre" = "CC200" and "amount" = 9000
    And it is Monday 9:00
    When the task is created
    Then it is due in 2 working days

  Scenario: A cost centre no one holds: the BudgetHolder role
    Given a task with "actors.requestor" = "Ann" and "costCentre" = "CC999" and "amount" = 800
    When the task is created
    Then it is assigned to "BudgetHolder"

  Scenario: The requester cannot approve their own order
    Given a task with "actors.requestor" = "Bea" and "costCentre" = "CC100" and "amount" = 800
    When the task is created
    And "Bea" asks to complete the task
    Then it is denied
