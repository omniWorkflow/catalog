Feature: Conference Trip Booking
  A trip to a conference is booked in order: the conference place, then the flight, then the hotel; when the hotel is full the travel desk may pick another; if a later booking cannot be made the earlier ones are cancelled in reverse order and the traveller told; when the conference is sold out the traveller is told too.

  Scenario: All booked, the flight and a hotel for the conference asked for
    Given @stub service:events.register with
      """javascript
      return {"registration":"REG-1"};
      """
      And @stub service:travel.bookFlight with
      """javascript
      return input.conference == 'DevCon' ? { flightRef: 'FL-1' } : { bpmnError: 'NO_FLIGHT' };
      """
      And @stub service:travel.bookHotel with
      """javascript
      return input.conference == 'DevCon' ? { hotelRef: 'HT-1' } : { bpmnError: 'HOTEL_FULL' };
      """
      And @stub service:travel.cancelFlight with
      """javascript
      return {};
      """
      And @stub service:events.cancel with
      """javascript
      return {};
      """
      And @stub service:notify.tripFailed with
      """javascript
      return {};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:conference-trip-booking as :c
      | traveller | "ann" |
      | conference | "DevCon" |
    Then @check :c passed element:Booked
      And @check :c data.flightRef is "FL-1"
      And @check :c data.hotelRef is "HT-1"
      And @check :c passed element:Desk 0 times
      And @check :c passed element:CancelFlight 0 times
      And @check :c status is "end"

  Scenario: Hotel full; the desk finds another
    Given @stub service:events.register with
      """javascript
      return {"registration":"REG-2"};
      """
      And @stub service:travel.bookFlight with
      """javascript
      return {"flightRef":"FL-2"};
      """
      And @stub service:travel.bookHotel with
      """javascript
      return input.hotel == 'Inn' ? { hotelRef: 'HT-Inn' } : { bpmnError: 'HOTEL_FULL' };
      """
      And @stub service:travel.cancelFlight with
      """javascript
      return {};
      """
      And @stub service:events.cancel with
      """javascript
      return {};
      """
      And @stub service:notify.tripFailed with
      """javascript
      return {};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:conference-trip-booking as :c
      | traveller | "bob" |
      | conference | "DevCon" |
      And user:tester @login with role of "TravelDesk"
      And @invoke element:Desk in :c
        | hotel | "Inn" |
    Then @check :c passed element:Full
      And @check :c passed element:Desk
      And @check :c passed element:Booked
      And @check :c data.hotelRef is "HT-Inn"
      And @check :c status is "end"

  Scenario: Hotel full, the desk gives up: flight and place cancelled
    Given @stub service:events.register with
      """javascript
      return {"registration":"REG-3"};
      """
      And @stub service:travel.bookFlight with
      """javascript
      return {"flightRef":"FL-3"};
      """
      And @stub service:travel.bookHotel with
      """javascript
      return {"bpmnError":"HOTEL_FULL"};
      """
      And @stub service:travel.cancelFlight with
      """javascript
      return {};
      """
      And @stub service:events.cancel with
      """javascript
      return {};
      """
      And @stub service:notify.tripFailed with
      """javascript
      return {};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:conference-trip-booking as :c
      | traveller | "cy" |
      | conference | "DevCon" |
      And user:tester @login with role of "TravelDesk"
      And @invoke element:Desk in :c
        | hotel | "" |
    Then @check :c passed element:CancelFlight
      And @check :c passed element:CancelPlace
      And @check :c passed element:Unwound
      And @check :c passed element:Itinerary 0 times
      And @check :c status is "end"

  Scenario: Hotel full, the desk submits no hotel at all: treated as giving up
    Given @stub service:events.register with
      """javascript
      return {"registration":"REG-3"};
      """
      And @stub service:travel.bookFlight with
      """javascript
      return {"flightRef":"FL-3"};
      """
      And @stub service:travel.bookHotel with
      """javascript
      return {"bpmnError":"HOTEL_FULL"};
      """
      And @stub service:travel.cancelFlight with
      """javascript
      return {};
      """
      And @stub service:events.cancel with
      """javascript
      return {};
      """
      And @stub service:notify.tripFailed with
      """javascript
      return {};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:conference-trip-booking as :c
      | traveller | "fay" |
      | conference | "DevCon" |
      And user:tester @login with role of "TravelDesk"
      And @invoke element:Desk in :c
    Then @check :c passed element:CancelFlight
      And @check :c passed element:CancelPlace
      And @check :c passed element:Unwound
      And @check :c passed element:Itinerary 0 times
      And @check :c status is "end"

  Scenario: No flight: the place is cancelled
    Given @stub service:events.register with
      """javascript
      return {"registration":"REG-4"};
      """
      And @stub service:travel.bookFlight with
      """javascript
      return {"bpmnError":"NO_FLIGHT"};
      """
      And @stub service:travel.bookHotel with
      """javascript
      return {};
      """
      And @stub service:travel.cancelFlight with
      """javascript
      return {};
      """
      And @stub service:events.cancel with
      """javascript
      return {};
      """
      And @stub service:notify.tripFailed with
      """javascript
      return {};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:conference-trip-booking as :c
      | traveller | "di" |
      | conference | "DevCon" |
    Then @check :c passed element:NoFlight
      And @check :c passed element:CancelPlace
      And @check :c passed element:Unwound
      And @check :c passed element:CancelFlight 0 times
      And @check :c passed element:Stay 0 times
      And @check :c status is "end"

  Scenario: Sold out: the traveller is told
    Given @stub service:events.register with
      """javascript
      return {"bpmnError":"SOLD_OUT"};
      """
      And @stub service:travel.bookFlight with
      """javascript
      return {};
      """
      And @stub service:travel.bookHotel with
      """javascript
      return {};
      """
      And @stub service:travel.cancelFlight with
      """javascript
      return {};
      """
      And @stub service:events.cancel with
      """javascript
      return {};
      """
      And @stub service:notify.tripFailed with
      """javascript
      return {};
      """
      And @stub service:notify.itinerary with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:conference-trip-booking as :c
      | traveller | "ed" |
      | conference | "DevCon" |
    Then @check :c passed element:TellSoldOut
      And @check :c passed element:NoPlace
      And @check :c passed element:Fly 0 times
      And @check :c status is "end"
