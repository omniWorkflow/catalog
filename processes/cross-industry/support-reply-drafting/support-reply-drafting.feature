Feature: Support Reply Drafting
  An AI drafts a reply to a customer's email and a second AI pass scores it against the house style; a draft scoring under 8 is redrafted with the critique, up to three drafts in all; if none of them scores 8, a support agent writes the reply; a good draft is checked and sent by an agent.

  Scenario: Good on the second draft
    Given @stub service:ai.draftReply with
      """javascript
      return { draft: 'Draft ' + ((data.drafts || 0) + 1) };
      """
      And @stub service:ai.scoreReply with
      """javascript
      return data.drafts >= 2 ? { score: 9, critique: '' } : { score: 5, critique: 'Too curt' };
      """
      And @stub service:mail.send with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:support-reply-drafting as :c
      | customer | "ann" |
      | message | "Where is my order?" |
      And user:tester @login with role of "SupportAgent"
      And @invoke element:Check in :c
    Then @check :c passed element:Check
      And @check :c passed element:Sent
      And @check :c passed element:Write 0 times
      And @check :c data.drafts is 2
      And @check :c data.draft is "Draft 2"
      And @check :c status is "end"

  Scenario: Never good enough: the agent writes it
    Given @stub service:ai.draftReply with
      """javascript
      return {"draft":"Meh"};
      """
      And @stub service:ai.scoreReply with
      """javascript
      return {"score":4,"critique":"Wrong tone"};
      """
      And @stub service:mail.send with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:support-reply-drafting as :c
      | customer | "bob" |
      | message | "Complaint" |
      And user:tester @login with role of "SupportAgent"
      And @invoke element:Write in :c
        | draft | "Dear Bob…" |
    Then @check :c passed element:Write
      And @check :c passed element:Sent
      And @check :c passed element:Check 0 times
      And @check :c data.drafts is 3
      And @check :c data.draft is "Dear Bob…"
      And @check :c status is "end"

  Scenario: Good on the third and last draft: the agent checks it
    Given @stub service:ai.draftReply with
      """javascript
      return { draft: 'Draft ' + ((data.drafts || 0) + 1) };
      """
      And @stub service:ai.scoreReply with
      """javascript
      return data.drafts >= 3 ? { score: 8, critique: '' } : { score: 6, critique: 'Too long' };
      """
      And @stub service:mail.send with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:support-reply-drafting as :c
      | customer | "cy" |
      | message | "Refund?" |
      And user:tester @login with role of "SupportAgent"
      And @invoke element:Check in :c
    Then @check :c passed element:Check
      And @check :c passed element:Write 0 times
      And @check :c data.drafts is 3
      And @check :c data.draft is "Draft 3"
      And @check :c status is "end"
