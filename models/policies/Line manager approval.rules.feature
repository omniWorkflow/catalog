Feature: Line manager approval
  Background:
    Given the resources:
      | name  | groups   | manager |
      | Ann   | Staff    | Bob     |
      | Bob   | Managers | Carol   |
      | Carol | Managers |         |

  Scenario: The requestor's own manager approves, in 2 working days
    Given a task with "actors.requestor" = "Ann" and "amount" = 300
    And it is Monday 9:00
    When the task is created
    Then it is assigned to "Bob"
    And it is due Wednesday 9:00

  Scenario: No manager in the directory: the Manager role
    Given a task with "actors.requestor" = "Carol" and "amount" = 300
    When the task is created
    Then it is assigned to "Manager"

  Scenario: Reminded the day before it is due, then passed up when late
    Given a task with "actors.requestor" = "Ann" and "amount" = 300
    And it is Monday 9:00
    When the task is created
    And 1 day passes
    Then "Bob" is reminded
    When 2 days pass
    Then it is assigned to "Carol"
    And "Bob" is told "Your approval for Ann was passed to Carol"

  Scenario: Approved in time: nothing more happens
    Given a task with "actors.requestor" = "Ann" and "amount" = 300
    And it is Monday 9:00
    When the task is created
    And the task is completed by "Bob"
    Then no timers are waiting

  Scenario: The requestor cannot approve their own request
    Given a task with "actors.requestor" = "Ann" and "amount" = 300
    When the task is created
    And "Ann" asks to complete the task
    Then it is denied
