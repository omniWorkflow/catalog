Feature: Lead Qualification
  A new lead is enriched with company data and scored on fit and interest; a hot lead goes to a sales rep to call within a day (else to the team lead), a warm one to nurturing emails, a cold one is archived; a lead qualified on the call becomes a sales opportunity, one that is not goes back to nurturing.

  Scenario: A large referral, called and qualified
    Given @stub service:crm.enrichLead with
      """javascript
      return {"company":"Big","employees":900};
      """
      And @stub service:crm.createOpportunity with
      """javascript
      return {"opportunityId":"OP-1"};
      """
      And @stub service:marketing.nurture with
      """javascript
      return {};
      """
      And @stub service:crm.archiveLead with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:lead-qualification as :c
      | email | "cto@big.example" |
      | source | "referral" |
      | pagesViewed | 4 |
      And user:tester @login with role of "SalesRep"
      And @invoke element:Call in :c
        | qualified | true |
    Then @check :c passed element:Opened
      And @check :c passed element:Lead 0 times
      And @check :c data.score is 80
      And @check :c status is "end"

  Scenario: Hot, the rep is slow, the lead finds it is not a fit
    Given @stub service:crm.enrichLead with
      """javascript
      return {"company":"Mid","employees":50};
      """
      And @stub service:crm.createOpportunity with
      """javascript
      return {};
      """
      And @stub service:marketing.nurture with
      """javascript
      return {};
      """
      And @stub service:crm.archiveLead with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:lead-qualification as :c
      | email | "ops@mid.example" |
      | source | "web" |
      | pagesViewed | 10 |
      And @invoke element:Slow in :c
      And user:tester @login with role of "SalesLead"
      And @invoke element:Lead in :c
        | qualified | false |
    Then @check :c passed element:Lead
      And @check :c passed element:Recycled
      And @check :c passed element:Opportunity 0 times
      And @check :c data.score is 60
      And @check :c status is "end"

  Scenario: Warm: nurtured
    Given @stub service:crm.enrichLead with
      """javascript
      return {"company":"Small","employees":30};
      """
      And @stub service:crm.createOpportunity with
      """javascript
      return {};
      """
      And @stub service:marketing.nurture with
      """javascript
      return {};
      """
      And @stub service:crm.archiveLead with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:lead-qualification as :c
      | email | "me@small.example" |
      | source | "event" |
      | pagesViewed | 3 |
    Then @check :c passed element:Nurtured
      And @check :c passed element:Call 0 times
      And @check :c data.score is 35
      And @check :c status is "end"

  Scenario: Cold: archived
    Given @stub service:crm.enrichLead with
      """javascript
      return {"company":"Tiny","employees":2};
      """
      And @stub service:crm.createOpportunity with
      """javascript
      return {};
      """
      And @stub service:marketing.nurture with
      """javascript
      return {};
      """
      And @stub service:crm.archiveLead with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:lead-qualification as :c
      | email | "x@tiny.example" |
      | source | "web" |
      | pagesViewed | 1 |
    Then @check :c passed element:Archived
      And @check :c data.score is 5
      And @check :c status is "end"

  Scenario: A large referral whose page views are not known is still scored and called
    Given @stub service:crm.enrichLead with
      """javascript
      return {"company":"Huge","employees":5000};
      """
      And @stub service:crm.createOpportunity with
      """javascript
      return {"opportunityId":"OP-5"};
      """
      And @stub service:marketing.nurture with
      """javascript
      return {};
      """
      And @stub service:crm.archiveLead with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:lead-qualification as :c
      | email | "ceo@huge.example" |
      | source | "referral" |
    Then @check :c data.score is 60
      And @check :c passed element:Archive 0 times
    And user:tester @login with role of "SalesRep"
    When @invoke element:Call in :c
        | qualified | true |
    Then @check :c passed element:Opened
      And @check :c status is "end"
