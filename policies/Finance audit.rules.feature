Feature: Finance audit
  Background:
    Given the resources:
      | name  | groups       | manager |
      | Fiona | FinanceAudit | Carol   |
      | Sam   | FinanceAudit | Carol   |
      | Ann   | Staff        | Bob     |

  Scenario: An everyday claim: an auditor, in 5 working days
    Given a task with "amount" = 400
    And it is Monday 9:00
    When the task is created
    Then it is assigned to "Fiona"
    And it is due in 5 working days

  Scenario: A large amount: high priority, in 2 working days
    Given a task with "amount" = 9000
    And it is Monday 9:00
    When the task is created
    Then it is high
    And it is due in 2 working days

  Scenario: Only an auditor completes it
    Given a task with "amount" = 400
    When the task is created
    And "Ann" asks to complete the task
    Then it is denied

  Scenario: No auditor to be found: the FinanceAudit role
    Given the resources:
      | name | groups | manager |
      | Ann  | Staff  | Bob     |
    And a task with "amount" = 400
    When the task is created
    Then it is assigned to "FinanceAudit"
