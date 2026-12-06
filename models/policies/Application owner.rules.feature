Feature: Application owner
  Background:
    Given the resources:
      | name | groups   | covers      |
      | Olga | AppOwner | CRM, Ledger |
      | Tom  | AppOwner | Wiki        |
      | Ann  | Staff    |             |

  Scenario: The application's owner approves
    Given a task with "application" = "Ledger" and "level" = "read" and "user" = "Ann"
    When the task is created
    Then it is assigned to "Olga"

  Scenario: Admin access: high priority, Security told
    Given a task with "application" = "Wiki" and "level" = "admin" and "user" = "Ann"
    When the task is created
    Then it is assigned to "Tom"
    And it is high
    And "Security" is told "Admin access to Wiki requested"

  Scenario: No owner known: the AppOwner role
    Given a task with "application" = "Payroll" and "level" = "read" and "user" = "Ann"
    When the task is created
    Then it is assigned to "AppOwner"

  Scenario: No one approves access for themself
    Given a task with "application" = "CRM" and "level" = "write" and "user" = "Olga"
    When the task is created
    And "Olga" asks to complete the task
    Then it is denied
