Feature: Product Listing Generation
  A product's supplier sheet goes through AI steps one after another: pull out the specifications (a merchandiser fills any that are missing), write the listing, check it for claims the shop may not make (rewritten once, then left to the merchandiser), and the merchandiser approves it before it goes live.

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
    When @start process:"Product Listing Generation" as :c
      | sku | "K-1" |
      | sheet | "kettle…" |
      And @invoke element:Approve in :c
    Then @check :c passed element:Listed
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
    When @start process:"Product Listing Generation" as :c
      | sku | "B-2" |
      | sheet | "blender…" |
      And @invoke element:Fill in :c
        | specs | "1.5l, 800W" |
      And @invoke element:Approve in :c
    Then @check :c passed element:Fill
      And @check :c passed element:Listed
      And @check :c data.passes is 2
      And @check :c data.listing is "A strong blender"
      And @check :c status is "end"
