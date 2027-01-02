Feature: Business Travel Request
  An employee asks to travel; the trip's cost is estimated; the manager approves, and international travel also needs a risk check by security; then flights and hotel are booked in parallel and the itinerary sent. A trip the manager or security refuses is not booked and the employee is told.

  Scenario: Domestic: approved and booked
    Given @stub service:travel.estimate with
      """javascript
      return {"estimate":450};
      """
      And @stub service:travel.bookFlights with
      """javascript
      return {"flightRef":"FL-1"};
      """
      And @stub service:travel.bookHotel with
      """javascript
      return {"hotelRef":"HT-1"};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
      And @stub service:notify.travelRefused with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:business-travel-request as :c
      | employee | "ann" |
      | destination | "Leeds" |
      | international | false |
      | nights | 2 |
      And user:tester @login with role of "Manager"
      And @invoke element:Manager in :c
        | decision | "approve" |
    Then @check :c passed element:Booked
      And @check :c passed element:TellRefused 0 times
      And @check :c passed element:Risk 0 times
      And @check :c data.flightRef is "FL-1"
      And @check :c data.hotelRef is "HT-1"
      And @check :c status is "end"

  Scenario: International: cleared by security
    Given @stub service:travel.estimate with
      """javascript
      return {"estimate":2400};
      """
      And @stub service:travel.bookFlights with
      """javascript
      return {"flightRef":"FL-2"};
      """
      And @stub service:travel.bookHotel with
      """javascript
      return {"hotelRef":"HT-2"};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
      And @stub service:notify.travelRefused with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:business-travel-request as :c
      | employee | "bob" |
      | destination | "Lagos" |
      | international | true |
      | nights | 5 |
      And user:tester @login with role of "Manager"
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "Security"
      And @invoke element:Risk in :c
        | riskOk | true |
    Then @check :c passed element:Risk
      And @check :c passed element:Booked
      And @check :c status is "end"

  Scenario: International: not safe
    Given @stub service:travel.estimate with
      """javascript
      return {"estimate":3000};
      """
      And @stub service:travel.bookFlights with
      """javascript
      return {};
      """
      And @stub service:travel.bookHotel with
      """javascript
      return {};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
      And @stub service:notify.travelRefused with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:business-travel-request as :c
      | employee | "cy" |
      | destination | "Zone X" |
      | international | true |
      | nights | 3 |
      And user:tester @login with role of "Manager"
      And @invoke element:Manager in :c
        | decision | "approve" |
      And user:tester @login with role of "Security"
      And @invoke element:Risk in :c
        | riskOk | false |
    Then @check :c passed element:Denied
      And @check :c passed element:TellRefused
      And @check :c passed element:Flights 0 times
      And @check :c status is "end"

  Scenario: The manager says no
    Given @stub service:travel.estimate with
      """javascript
      return {"estimate":700};
      """
      And @stub service:travel.bookFlights with
      """javascript
      return {};
      """
      And @stub service:travel.bookHotel with
      """javascript
      return {};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
      And @stub service:notify.travelRefused with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:business-travel-request as :c
      | employee | "di" |
      | destination | "Paris" |
      | international | true |
      | nights | 1 |
      And user:tester @login with role of "Manager"
      And @invoke element:Manager in :c
        | decision | "reject" |
    Then @check :c passed element:Denied
      And @check :c passed element:TellRefused
      And @check :c passed element:Risk 0 times
      And @check :c status is "end"
