Feature: Market Research Brief
  An AI plans a research brief and three AI researchers work side by side on competitors, pricing and regulation; a fourth pass writes the brief from their notes; an analyst approves it, sends it back with comments for another pass, or abandons it; only an approved brief is published.

  Scenario: Sent back once, then approved
    Given @stub service:ai.planResearch with
      """javascript
      return {"plan":"three angles"};
      """
      And @stub service:ai.researchCompetitors with
      """javascript
      return {"competitorNotes":"A, B"};
      """
      And @stub service:ai.researchPricing with
      """javascript
      return {"pricingNotes":"£4k-£9k"};
      """
      And @stub service:ai.researchRegulation with
      """javascript
      return {"regulationNotes":"MCS"};
      """
      And @stub service:ai.writeBrief with
      """javascript
      return { brief: 'Brief: ' + input.competitors };
      """
      And @stub service:docs.publish with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:market-research-brief as :c
      | market | "Home batteries" |
      And user:tester @login with role of "Analyst"
      And @invoke element:Review in :c
        | decision | "reject" |
        | comments | "Add installers" |
      And @invoke element:Review in :c
        | decision | "approve" |
    Then @check :c passed element:Competitors
      And @check :c passed element:Pricing
      And @check :c passed element:Regulation
      And @check :c passed element:Published
      And @check :c data.brief is "Brief: A, B"
      And @check :c status is "end"

  Scenario: The analyst gives up on a brief that keeps missing the mark: nothing is published
    Given @stub service:ai.planResearch with
      """javascript
      return {"plan":"three angles"};
      """
      And @stub service:ai.researchCompetitors with
      """javascript
      return {"competitorNotes":"none found"};
      """
      And @stub service:ai.researchPricing with
      """javascript
      return {"pricingNotes":"unknown"};
      """
      And @stub service:ai.researchRegulation with
      """javascript
      return {"regulationNotes":"unclear"};
      """
      And @stub service:ai.writeBrief with
      """javascript
      return { brief: 'Brief: ' + input.competitors };
      """
      And @stub service:docs.publish with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:market-research-brief as :c
      | market | "Space tourism" |
      And user:tester @login with role of "Analyst"
      And @invoke element:Review in :c
        | decision | "reject" |
        | comments | "No sources" |
      And @invoke element:Review in :c
        | decision | "abandon" |
        | comments | "Not enough public data" |
    Then @check :c passed element:Plan 2 times
      And @check :c passed element:Abandoned
      And @check :c passed element:Publish 0 times
      And @check :c status is "end"
