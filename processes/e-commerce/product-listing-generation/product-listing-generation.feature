Feature: Product Listing Generation
  A product's supplier sheet goes through AI steps one after another: pull out the specifications (a merchandiser fills any that are missing), write the listing, check it for claims the specifications do not back up (rewritten once, then left to the merchandiser), and the merchandiser approves it before it goes live, or rejects it.

  Scenario: Complete and clean
    Given @stub service:ai.extractSpecs with
      """javascript
      return {"specs":"1.7l, 3kW","missing":0};
      """
      And @stub service:ai.writeListing with
      """javascript
      return {"listing":"A fast kettle"};
      """
      And @stub service:ai.checkClaims with
      """javascript
      return {"claims":""};
      """
      And @stub service:shop.publishListing with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:product-listing-generation as :c
      | sku | "K-1" |
      | sheet | "kettle…" |
      And user:tester @login with role of "Merchandiser"
      And @invoke element:Approve in :c
        | decision | "approve" |
    Then @check :c passed element:Live
      And @check :c passed element:Listed
      And @check :c passed element:Fill 0 times
      And @check :c data.passes is 1
      And @check :c status is "end"

  Scenario: Gaps filled; a health claim rewritten
    Given @stub service:ai.extractSpecs with
      """javascript
      return {"specs":"","missing":2};
      """
      And @stub service:ai.writeListing with
      """javascript
      return { listing: input.avoid ? 'A strong blender' : 'Boosts immunity' };
      """
      And @stub service:ai.checkClaims with
      """javascript
      return { claims: input.listing == 'Boosts immunity' ? 'health' : '' };
      """
      And @stub service:shop.publishListing with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:product-listing-generation as :c
      | sku | "B-2" |
      | sheet | "blender…" |
      And user:tester @login with role of "Merchandiser"
      And @invoke element:Fill in :c
        | specs | "1.5l, 800W" |
      And @invoke element:Approve in :c
        | decision | "approve" |
    Then @check :c passed element:Fill
      And @check :c passed element:Listed
      And @check :c data.passes is 2
      And @check :c data.listing is "A strong blender"
      And @check :c status is "end"

  Scenario: The merchandiser rejects the listing: it does not go live
    Given @stub service:ai.extractSpecs with
      """javascript
      return {"specs":"2 slots, 900W","missing":0};
      """
      And @stub service:ai.writeListing with
      """javascript
      return {"listing":"Makes perfect toast every time"};
      """
      And @stub service:ai.checkClaims with
      """javascript
      return {"claims":"perfect every time"};
      """
      And @stub service:shop.publishListing with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:product-listing-generation as :c
      | sku | "T-3" |
      | sheet | "toaster…" |
      And user:tester @login with role of "Merchandiser"
      And @invoke element:Approve in :c
        | decision | "reject" |
    Then @check :c passed element:Write 2 times
      And @check :c passed element:Live 0 times
      And @check :c passed element:NotListed
      And @check :c status is "end"
