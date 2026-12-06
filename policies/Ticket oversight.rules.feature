Feature: Ticket oversight
  Background:
    Given the resources:
      | name | groups       |
      | Lee  | Support Lead |
      | Ana  | Agent        |
      | Cat  | Customer     |
      | Max  | Customer     |

  Scenario: Open five days: the support lead is told
    Given a task with "actors.requestor" = "Cat"
    And it is Monday 9:00
    When the case starts
    And 5 days pass
    Then "Support Lead" is told "Ticket case-1 is still open after 5 days"

  Scenario: Stuck: the administrators are told
    Given a task with "actors.requestor" = "Cat"
    When the case is hung
    Then "admin" is told "Ticket case-1 is stuck"

  Scenario: The one who opened it and the support lead see it; another customer does not
    Given a task with "actors.requestor" = "Cat"
    Then "Cat" can see the case
    And "Lee" can see the case
    And "Max" cannot see the case

  Scenario: The agent working it sees it
    Given a task with "actors.requestor" = "Cat"
    When the task is created
    And the task is claimed by "Ana"
    Then "Ana" can see the case
