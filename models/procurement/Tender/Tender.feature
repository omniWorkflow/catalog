Feature: Tender
  A tender is published, bids are taken until the closing date, then opened together; with no bids it is re-published once; a panel scores technical and price separately, the best combined score wins after a ten-day standstill in which losers may challenge.

  Scenario: Bids at the closing date; awarded unchallenged
    Given @stub service:tender.publish with
      """javascript
      return {"tenderId":"T-1"};
      """
      And @stub service:tender.openBids with
      """javascript
      return {"bidCount":4};
      """
      And @stub service:tender.scorePrices with
      """javascript
      return {"priceScore":70};
      """
      And @stub service:tender.award with
      """javascript
      return {};
      """
    When @start process:"Tender" as :c
      | title | "Cleaning" |
      | budget | 50000 |
      And @invoke element:Closes in :c
      And @invoke element:Technical in :c
        | techWinner | "Shineco" |
        | techScore | 90 |
      And @invoke element:Standstill in :c
        | challenged | false |
    Then @check :c passed element:Awarded
      And @check :c passed element:Legal 0 times
      And @check :c data.total is 82
      And @check :c data.winner is "Shineco"
      And @check :c status is "end"

  Scenario: A challenge upheld: re-scored
    Given @stub service:tender.publish with
      """javascript
      return {"tenderId":"T-2"};
      """
      And @stub service:tender.openBids with
      """javascript
      return {"bidCount":3};
      """
      And @stub service:tender.scorePrices with
      """javascript
      return {"priceScore":60};
      """
      And @stub service:tender.award with
      """javascript
      return {};
      """
    When @start process:"Tender" as :c
      | title | "IT support" |
      | budget | 90000 |
      And @invoke element:Collect in :c
      And @invoke element:Technical in :c
        | techWinner | "A" |
        | techScore | 80 |
      And @invoke element:Standstill in :c
        | challenged | true |
      And @invoke element:Legal in :c
        | upheld | true |
      And @invoke element:Technical in :c
        | techWinner | "B" |
        | techScore | 85 |
      And @invoke element:Standstill in :c
        | challenged | true |
      And @invoke element:Legal in :c
        | upheld | false |
    Then @check :c passed element:Legal
      And @check :c passed element:Awarded
      And @check :c data.winner is "B"
      And @check :c status is "end"

  Scenario: No bids twice: failed
    Given @stub service:tender.publish with
      """javascript
      return {"tenderId":"T-3"};
      """
      And @stub service:tender.openBids with
      """javascript
      return {"bidCount":0};
      """
      And @stub service:tender.scorePrices with
      """javascript
      return {};
      """
      And @stub service:tender.award with
      """javascript
      return {};
      """
    When @start process:"Tender" as :c
      | title | "Catering" |
      | budget | 20000 |
      And @invoke element:Collect in :c
      And @invoke element:Collect in :c
    Then @check :c passed element:Retry
      And @check :c passed element:Failed
      And @check :c passed element:Award 0 times
      And @check :c data.publications is 3
      And @check :c status is "end"
