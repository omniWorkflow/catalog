Feature: Tender
  A tender is published, bids are taken until the closing date, then opened together; with no bids it is re-published
  once, and a second failure is reported; a panel scores each bid's technical merit and a service its price, the bid
  with the best combined score (60% technical, 40% price) wins; the bidders are told the result and the contract is
  awarded only when the ten-day standstill ends, a challenge in it reviewed by Legal (upheld: re-scored).

  Scenario: Bids at the closing date; awarded unchallenged when the standstill ends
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
      return {"priceScores":{"Shineco":70,"Brightly":95}};
      """
      And @stub service:tender.notifyBidders with
      """javascript
      return {};
      """
      And @stub service:tender.award with
      """javascript
      return {};
      """
      And @stub service:tender.reportFailed with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:tender as :c
      | title | "Cleaning" |
      | budget | 50000 |
      And @invoke element:Closes in :c
      And user:tester @login with role of "Panel"
      And @invoke element:Technical in :c
        | techScores | {"Shineco":90,"Brightly":70} |
      And @invoke element:StandstillEnds in :c
    Then @check :c passed element:NotifyBidders
      And @check :c passed element:Award
      And @check :c passed element:Awarded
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
      return {"priceScores":{"A":60,"B":60}};
      """
      And @stub service:tender.notifyBidders with
      """javascript
      return {};
      """
      And @stub service:tender.award with
      """javascript
      return {};
      """
      And @stub service:tender.reportFailed with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:tender as :c
      | title | "IT support" |
      | budget | 90000 |
      And user:tester @login with role of "Procurement"
      And @invoke element:Collect in :c
      And user:tester @login with role of "Panel"
      And @invoke element:Technical in :c
        | techScores | {"A":80,"B":70} |
      And user:tester @login with role of "Procurement"
      And @invoke element:Standstill in :c
        | challenged | true |
      And user:tester @login with role of "Legal"
      And @invoke element:Legal in :c
        | upheld | true |
      And user:tester @login with role of "Panel"
      And @invoke element:Technical in :c
        | techScores | {"A":75,"B":85} |
      And user:tester @login with role of "Procurement"
      And @invoke element:Standstill in :c
        | challenged | true |
      And user:tester @login with role of "Legal"
      And @invoke element:Legal in :c
        | upheld | false |
      And @invoke element:StandstillEnds in :c
    Then @check :c passed element:Legal 2 times
      And @check :c passed element:NotifyBidders 2 times
      And @check :c passed element:Awarded
      And @check :c data.winner is "B"
      And @check :c status is "end"

  Scenario: No bids twice: failed and reported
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
      return {"priceScores":{}};
      """
      And @stub service:tender.notifyBidders with
      """javascript
      return {};
      """
      And @stub service:tender.award with
      """javascript
      return {};
      """
      And @stub service:tender.reportFailed with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:tender as :c
      | title | "Catering" |
      | budget | 20000 |
      And user:tester @login with role of "Procurement"
      And @invoke element:Collect in :c
      And @invoke element:Collect in :c
    Then @check :c passed element:Retry
      And @check :c passed element:ReportFailed
      And @check :c passed element:Failed
      And @check :c passed element:Award 0 times
      And @check :c data.publications is 3
      And @check :c status is "end"

  Scenario: No challenge recorded: nothing is awarded before the standstill ends
    Given @stub service:tender.publish with
      """javascript
      return {"tenderId":"T-4"};
      """
      And @stub service:tender.openBids with
      """javascript
      return {"bidCount":2};
      """
      And @stub service:tender.scorePrices with
      """javascript
      return {"priceScores":{"A":50,"B":50}};
      """
      And @stub service:tender.notifyBidders with
      """javascript
      return {};
      """
      And @stub service:tender.award with
      """javascript
      return {};
      """
      And @stub service:tender.reportFailed with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:tender as :c
      | title | "Security" |
      | budget | 40000 |
      And user:tester @login with role of "Procurement"
      And @invoke element:Collect in :c
      And user:tester @login with role of "Panel"
      And @invoke element:Technical in :c
        | techScores | {"A":60,"B":70} |
      And user:tester @login with role of "Procurement"
      And @invoke element:Standstill in :c
        | challenged | false |
    Then @check :c passed element:Award 0 times
      And @check :c passed element:Standstill 2 times
      And @check :c status is "running"

  Scenario: A challenge rejected: the award still waits for the standstill to end
    Given @stub service:tender.publish with
      """javascript
      return {"tenderId":"T-5"};
      """
      And @stub service:tender.openBids with
      """javascript
      return {"bidCount":2};
      """
      And @stub service:tender.scorePrices with
      """javascript
      return {"priceScores":{"A":50,"B":50}};
      """
      And @stub service:tender.notifyBidders with
      """javascript
      return {};
      """
      And @stub service:tender.award with
      """javascript
      return {};
      """
      And @stub service:tender.reportFailed with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:tender as :c
      | title | "Printing" |
      | budget | 30000 |
      And user:tester @login with role of "Procurement"
      And @invoke element:Collect in :c
      And user:tester @login with role of "Panel"
      And @invoke element:Technical in :c
        | techScores | {"A":60,"B":70} |
      And user:tester @login with role of "Procurement"
      And @invoke element:Standstill in :c
        | challenged | true |
      And user:tester @login with role of "Legal"
      And @invoke element:Legal in :c
        | upheld | false |
    Then @check :c passed element:Legal
      And @check :c passed element:Award 0 times
      And @check :c passed element:Standstill 2 times
      And @check :c status is "running"

  Scenario: The best combined score wins, not the best technical score
    Given @stub service:tender.publish with
      """javascript
      return {"tenderId":"T-6"};
      """
      And @stub service:tender.openBids with
      """javascript
      return {"bidCount":2};
      """
      And @stub service:tender.scorePrices with
      """javascript
      return {"priceScores":{"A":40,"B":100}};
      """
      And @stub service:tender.notifyBidders with
      """javascript
      return {};
      """
      And @stub service:tender.award with
      """javascript
      return {};
      """
      And @stub service:tender.reportFailed with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:tender as :c
      | title | "Transport" |
      | budget | 60000 |
      And user:tester @login with role of "Procurement"
      And @invoke element:Collect in :c
      And user:tester @login with role of "Panel"
      And @invoke element:Technical in :c
        | techScores | {"A":90,"B":80} |
      And @invoke element:StandstillEnds in :c
    Then @check :c passed element:Awarded
      And @check :c data.winner is "B"
      And @check :c data.total is 88
      And @check :c status is "end"
