Feature: Customer Complaint Resolution
  A complaint is acknowledged at once, handled by an agent (a senior agent when serious), resolved with an apology or a goodwill credit (over 200, or with no amount, needs a supervisor, whose refusal goes to the complaints manager), escalated to the complaints manager when the agent cannot settle it; the team lead hears of an ordinary complaint waiting two days.

  Scenario: An apology settles it
    Given @stub service:crm.acknowledge with
      """javascript
      return {"caseRef":"CMP-1"};
      """
      And @stub service:notify.teamLead with
      """javascript
      return {};
      """
      And @stub service:billing.credit with
      """javascript
      return {};
      """
      And @stub service:crm.respond with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-complaint-resolution as :c
      | customer | "C-1" |
      | severity | "normal" |
      And user:tester @login with role of "Agent"
      And @invoke element:Agent in :c
        | resolution | "apology" |
    Then @check :c passed element:Respond
      And @check :c passed element:Resolved
      And @check :c passed element:IssueCredit 0 times
      And @check :c status is "end"

  Scenario: A small credit, issued directly; the lead hears of the wait
    Given @stub service:crm.acknowledge with
      """javascript
      return {"caseRef":"CMP-2"};
      """
      And @stub service:notify.teamLead with
      """javascript
      return {};
      """
      And @stub service:billing.credit with
      """javascript
      return {};
      """
      And @stub service:crm.respond with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-complaint-resolution as :c
      | customer | "C-2" |
      | severity | "normal" |
      And @invoke element:Waiting in :c
      And user:tester @login with role of "Agent"
      And @invoke element:Agent in :c
        | resolution | "credit" |
        | credit | 50 |
    Then @check :c passed element:TellLead
      And @check :c passed element:LeadTold
      And @check :c passed element:IssueCredit
      And @check :c passed element:Resolved
      And @check :c passed element:Supervisor 0 times
      And @check :c status is "end"

  Scenario: Serious: escalated, a large credit refused, then an apology
    Given @stub service:crm.acknowledge with
      """javascript
      return {"caseRef":"CMP-3"};
      """
      And @stub service:notify.teamLead with
      """javascript
      return {};
      """
      And @stub service:billing.credit with
      """javascript
      return {};
      """
      And @stub service:crm.respond with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-complaint-resolution as :c
      | customer | "C-3" |
      | severity | "serious" |
      And user:tester @login with role of "SeniorAgent"
      And @invoke element:SeniorAgent in :c
        | resolution | "escalate" |
      And user:tester @login with role of "ComplaintsManager"
      And @invoke element:Manager in :c
        | resolution | "credit" |
        | credit | 900 |
      And user:tester @login with role of "Supervisor"
      And @invoke element:Supervisor in :c
        | decision | "reject" |
      And user:tester @login with role of "ComplaintsManager"
      And @invoke element:Manager in :c
        | resolution | "apology" |
    Then @check :c passed element:SeniorAgent
      And @check :c passed element:Supervisor
      And @check :c passed element:Resolved
      And @check :c passed element:IssueCredit 0 times
      And @check :c status is "end"

  Scenario: A large credit, approved
    Given @stub service:crm.acknowledge with
      """javascript
      return {"caseRef":"CMP-4"};
      """
      And @stub service:notify.teamLead with
      """javascript
      return {};
      """
      And @stub service:billing.credit with
      """javascript
      return {};
      """
      And @stub service:crm.respond with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-complaint-resolution as :c
      | customer | "C-4" |
      | severity | "normal" |
      And user:tester @login with role of "Agent"
      And @invoke element:Agent in :c
        | resolution | "credit" |
        | credit | 400 |
      And user:tester @login with role of "Supervisor"
      And @invoke element:Supervisor in :c
        | decision | "approve" |
    Then @check :c passed element:Supervisor
      And @check :c passed element:IssueCredit
      And @check :c passed element:Resolved
      And @check :c status is "end"

  Scenario: A credit with no amount goes to the supervisor, who refuses it
    Given @stub service:crm.acknowledge with
      """javascript
      return {"caseRef":"CMP-5"};
      """
      And @stub service:notify.teamLead with
      """javascript
      return {};
      """
      And @stub service:billing.credit with
      """javascript
      return {};
      """
      And @stub service:crm.respond with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-complaint-resolution as :c
      | customer | "C-5" |
      | severity | "normal" |
      And user:tester @login with role of "Agent"
      And @invoke element:Agent in :c
        | resolution | "credit" |
      And user:tester @login with role of "Supervisor"
      And @invoke element:Supervisor in :c
        | decision | "reject" |
      And user:tester @login with role of "ComplaintsManager"
      And @invoke element:Manager in :c
        | resolution | "apology" |
    Then @check :c passed element:Supervisor
      And @check :c passed element:Manager
      And @check :c passed element:IssueCredit 0 times
      And @check :c passed element:Resolved
      And @check :c status is "end"
