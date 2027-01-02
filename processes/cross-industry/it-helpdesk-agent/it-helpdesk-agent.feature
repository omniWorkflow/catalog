Feature: IT Helpdesk Agent
  An AI agent works a helpdesk chat step by step: each turn it chooses to search the knowledge base, reset a password, answer, or hand over; it is given at most five turns, then a person takes the chat.

  Scenario: Search, reset, answer
    Given @stub service:ai.nextStep with
      """javascript
      return [{ action: 'search' }, { action: 'reset' }, { action: 'answer', answer: 'Reset done' }][data.turns || 0];
      """
      And @stub service:kb.search with
      """javascript
      return {"found":"VPN uses SSO"};
      """
      And @stub service:iam.resetPassword with
      """javascript
      return {"reset":true};
      """
      And @stub service:chat.reply with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:it-helpdesk-agent as :c
      | user | "ann" |
      | question | "Locked out of VPN" |
    Then @check :c passed element:Search
      And @check :c passed element:Reset
      And @check :c passed element:Solved
      And @check :c passed element:Human 0 times
      And @check :c data.turns is 3
      And @check :c status is "end"

  Scenario: Going round in circles: a person takes over after five turns
    Given @stub service:ai.nextStep with
      """javascript
      return {"action":"search"};
      """
      And @stub service:kb.search with
      """javascript
      return {"found":""};
      """
      And @stub service:iam.resetPassword with
      """javascript
      return {};
      """
      And @stub service:chat.reply with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:it-helpdesk-agent as :c
      | user | "bob" |
      | question | "Printer?" |
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:Human in :c
    Then @check :c passed element:Handled
      And @check :c passed element:Reply 0 times
      And @check :c data.turns is 6
      And @check :c status is "end"

  Scenario: The agent hands over at once
    Given @stub service:ai.nextStep with
      """javascript
      return {"action":"handover"};
      """
      And @stub service:kb.search with
      """javascript
      return {};
      """
      And @stub service:iam.resetPassword with
      """javascript
      return {};
      """
      And @stub service:chat.reply with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:it-helpdesk-agent as :c
      | user | "cy" |
      | question | "Legal question" |
      And user:tester @login with role of "ServiceDesk"
      And @invoke element:Human in :c
    Then @check :c passed element:Handled
      And @check :c data.turns is 1
      And @check :c status is "end"

  Scenario: After a reset the agent still has what the knowledge base found
    Given @stub service:ai.nextStep with
      """javascript
      return [{ action: 'search' }, { action: 'reset' }, { action: 'answer', answer: data.passwordReset === true ? data.found : 'nothing' }][data.turns || 0];
      """
      And @stub service:kb.search with
      """javascript
      return {"found":"VPN uses SSO"};
      """
      And @stub service:iam.resetPassword with
      """javascript
      return {"reset":true};
      """
      And @stub service:chat.reply with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:it-helpdesk-agent as :c
      | user | "di" |
      | question | "VPN password expired" |
    Then @check :c passed element:Reset
      And @check :c data.found is "VPN uses SSO"
      And @check :c data.answer is "VPN uses SSO"
      And @check :c passed element:Solved
      And @check :c status is "end"

  Scenario: The agent returns a step it does not have: a person takes the chat, nothing is sent
    Given @stub service:ai.nextStep with
      """javascript
      return {"action":"escalate-to-manager"};
      """
      And @stub service:kb.search with
      """javascript
      return {};
      """
      And @stub service:iam.resetPassword with
      """javascript
      return {};
      """
      And @stub service:chat.reply with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:it-helpdesk-agent as :c
      | user | "ed" |
      | question | "Who approves software?" |
    Then @check :c passed element:Reply 0 times
    And user:tester @login with role of "ServiceDesk"
    When @invoke element:Human in :c
    Then @check :c passed element:Handled
      And @check :c status is "end"
