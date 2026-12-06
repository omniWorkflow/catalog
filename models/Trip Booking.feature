Feature: Trip Booking
  A trip is booked as one transaction: the flight and the hotel together. Confirmed, the itinerary is sent; cancelled,
  the transaction is cancelled, each booking already made undone (compensation) and the traveller told. Called off
  after booking, a compensation event undoes the completed booking.

  Background:
    Given @stub service:travel.bookFlight with
      """javascript
      return { flightRef: 'FL-204' };
      """
    And @stub service:travel.reserveHotel with
      """javascript
      return { hotelRef: 'HT-88' };
      """
    And @stub service:travel.sendItinerary with
      """javascript
      return {};
      """
    And @stub service:travel.tellCancelled with
      """javascript
      return {};
      """

  Scenario: Confirmed: both booked, the itinerary sent
    When @start process:"Trip Booking" as :t
      | traveller | "ann" |
      | destination | "Lisbon" |
      | nights | 3 |
      And @invoke element:Confirm in :t
        | decision | "confirm" |
      And @invoke element:Departure in :t
        | decision | "travel" |
    Then @check :t passed element:Flight
      And @check :t passed element:Hotel
      And @check :t passed element:TBooked
      And @check :t passed element:Itinerary
      And @check :t passed element:Booked
      And @check :t passed element:CancelFlight 0 times
      And @check :t status is "end"

  Scenario: Cancelled: each booking undone, the transaction cancelled, the traveller told
    When @start process:"Trip Booking" as :t
      | traveller | "bob" |
      | destination | "Oslo" |
      | nights | 2 |
      And @invoke element:Confirm in :t
        | decision | "cancel" |
    Then @check :t passed element:TCancelled
      And @check :t passed element:CancelFlight
      And @check :t passed element:ReleaseHotel
      And @check :t passed element:WasCancelled
      And @check :t passed element:Tell
      And @check :t passed element:Cancelled
      And @check :t passed element:Itinerary 0 times
      And @check :t status is "end"

  Scenario: Called off before departure: the completed booking undone by compensation
    When @start process:"Trip Booking" as :t
      | traveller | "cy" |
      | destination | "Rome" |
      | nights | 4 |
      And @invoke element:Confirm in :t
        | decision | "confirm" |
      And @invoke element:Departure in :t
        | decision | "callOff" |
    Then @check :t passed element:Itinerary
      And @check :t passed element:UndoTrip
      And @check :t passed element:ReleaseHotel
      And @check :t passed element:CancelFlight
      And @check :t passed element:TellOff
      And @check :t passed element:CalledOff
      And @check :t status is "end"
