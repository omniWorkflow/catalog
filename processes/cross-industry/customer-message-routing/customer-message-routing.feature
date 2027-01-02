Feature: Customer Message Routing
  An AI reads an incoming message and names its topic with a confidence; a confident billing, technical or sales message goes straight to that team's queue, and any other topic to sales; an unsure one is routed by a person first; one the AI finds urgent is also flagged to the duty manager.

  Scenario: Confident: billing
    Given @stub service:ai.classifyMessage with
      """javascript
      return {"topic":"billing","confidence":0.95,"urgent":false};
      """
      And @stub service:notify.dutyManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-message-routing as :c
      | from | "ann" |
      | text | "Charged twice" |
      And user:tester @login with role of "Billing"
      And @invoke element:Billing in :c
    Then @check :c passed element:Billing
      And @check :c passed element:Answered
      And @check :c passed element:Triage 0 times
      And @check :c passed element:Flag 0 times
      And @check :c status is "end"

  Scenario: Confident, urgent: technical, flagged
    Given @stub service:ai.classifyMessage with
      """javascript
      return {"topic":"technical","confidence":0.9,"urgent":true};
      """
      And @stub service:notify.dutyManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-message-routing as :c
      | from | "bob" |
      | text | "Site down" |
      And user:tester @login with role of "TechSupport"
      And @invoke element:Technical in :c
    Then @check :c passed element:Flag
      And @check :c passed element:Technical
      And @check :c status is "end"

  Scenario: Unsure: a person routes it to sales
    Given @stub service:ai.classifyMessage with
      """javascript
      return {"topic":"billing","confidence":0.4,"urgent":false};
      """
      And @stub service:notify.dutyManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-message-routing as :c
      | from | "cy" |
      | text | "Hmm" |
      And user:tester @login with role of "Dispatcher"
      And @invoke element:Triage in :c
        | topic | "sales" |
      And user:tester @login with role of "Sales"
      And @invoke element:Sales in :c
    Then @check :c passed element:Triage
      And @check :c passed element:Sales
      And @check :c passed element:Billing 0 times
      And @check :c status is "end"

  Scenario: Confident, another topic: sales
    Given @stub service:ai.classifyMessage with
      """javascript
      return {"topic":"partnership","confidence":0.92,"urgent":false};
      """
      And @stub service:notify.dutyManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-message-routing as :c
      | from | "dee" |
      | text | "Can we partner?" |
      And user:tester @login with role of "Sales"
      And @invoke element:Sales in :c
    Then @check :c passed element:Sales
      And @check :c passed element:Triage 0 times
      And @check :c status is "end"
