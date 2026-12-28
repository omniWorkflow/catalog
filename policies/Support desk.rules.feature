Feature: Support desk
  Background:
    Given the resources:
      | name | groups |
      | Ana  | Agent  |
      | Ben  | Agent  |

  Scenario: An agent takes it, due in 1 working day
    Given a task with "customer" = "acme" and "subject" = "Cannot sign in"
    And it is Monday 9:00
    When the task is created
    Then it is assigned to "Ana"
    And it is due in 1 working day

  Scenario: Not worked in 2 working days: the support lead
    Given a task with "customer" = "acme" and "subject" = "Cannot sign in"
    And it is Monday 9:00
    When the task is created
    And 2 days pass
    Then it is assigned to "Support Lead"

  Scenario: Worked in time: nothing more
    Given a task with "customer" = "acme" and "subject" = "Cannot sign in"
    And it is Monday 9:00
    When the task is created
    And the task is completed by "Ana"
    Then no timers are waiting

  Scenario: Not taken in 4 hours: the agent it went to is reminded
    Given a task with "customer" = "acme" and "subject" = "Cannot sign in"
    And it is Monday 9:00
    When the task is created
    And 4 hours pass
    Then "Ana" is reminded

  Scenario: Taken within 4 hours: no reminder waits, only the deadline
    Given a task with "customer" = "acme" and "subject" = "Cannot sign in"
    And it is Monday 9:00
    When the task is created
    And the task is claimed by "Ana"
    Then 1 timer is waiting
