Feature: Market Research Brief
  An AI plans a research brief and three AI researchers work side by side on competitors, pricing and regulation; a fourth pass writes the brief from their notes; an analyst approves it or sends it back with comments for another pass.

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
    When @start process:"Market Research Brief" as :c
      | market | "Home batteries" |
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
