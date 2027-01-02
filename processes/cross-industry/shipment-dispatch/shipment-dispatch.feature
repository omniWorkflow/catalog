Feature: Shipment Dispatch
  The day's packed parcels are grouped by carrier, dangerous goods are declared before booking, the manifest is sent, the driver signs for the collection; a carrier that misses its slot is rebooked with the next one, twice at most; then the dock decides whether to rebook again or hold the parcels for the next dispatch.

  Scenario: Collected on time
    Given @stub service:wms.parcelsFor with
      """javascript
      return {"parcels":42};
      """
      And @stub service:carrier.manifest with
      """javascript
      return {"collectionRef":"C-1"};
      """
      And @stub service:carrier.rebook with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:shipment-dispatch as :c
      | carrier | "FastCo" |
      | dangerous | false |
      And user:tester @login with role of "Dock"
      And @invoke element:Collect in :c
    Then @check :c passed element:Gone
      And @check :c passed element:Declare 0 times
      And @check :c passed element:Rebook 0 times
      And @check :c status is "end"

  Scenario: Dangerous goods; the carrier misses its slot and is replaced
    Given @stub service:wms.parcelsFor with
      """javascript
      return {"parcels":7};
      """
      And @stub service:carrier.manifest with
      """javascript
      return { collectionRef: 'C-' + input.carrier };
      """
      And @stub service:carrier.rebook with
      """javascript
      return {"carrier":"NextCo"};
      """
    And user:tester @login with role of "System"
    When @start process:shipment-dispatch as :c
      | carrier | "SlowCo" |
      | dangerous | true |
      And user:tester @login with role of "DgSpecialist"
      And @invoke element:Declare in :c
        | unNumber | "UN1263" |
      And @invoke element:Missed in :c
      And user:tester @login with role of "Dock"
      And @invoke element:Collect in :c
    Then @check :c passed element:Declare
      And @check :c passed element:Rebook
      And @check :c passed element:Gone
      And @check :c data.carrier is "NextCo"
      And @check :c data.collectionRef is "C-NextCo"
      And @check :c status is "end"

  Scenario: Slots keep being missed: after two rebookings the dock holds the parcels over
    Given @stub service:wms.parcelsFor with
      """javascript
      return {"parcels":7};
      """
      And @stub service:carrier.manifest with
      """javascript
      return { collectionRef: 'C-' + input.carrier };
      """
      And @stub service:carrier.rebook with
      """javascript
      return {"carrier":"NextCo"};
      """
    And user:tester @login with role of "System"
    When @start process:shipment-dispatch as :c
      | carrier | "SlowCo" |
      | dangerous | false |
      And @invoke element:Missed in :c
      And @invoke element:Missed in :c
      And @invoke element:Missed in :c
    Then @check :c passed element:Rebook 2 times
    And user:tester @login with role of "Dock"
    When @invoke element:DockDecides in :c
        | decision | "hold" |
    Then @check :c passed element:HeldOver
      And @check :c passed element:Gone 0 times
      And @check :c data.missedSlots is 3
      And @check :c status is "end"

  Scenario: After two rebookings the dock rebooks once more, and it is collected
    Given @stub service:wms.parcelsFor with
      """javascript
      return {"parcels":7};
      """
      And @stub service:carrier.manifest with
      """javascript
      return { collectionRef: 'C-' + input.carrier };
      """
      And @stub service:carrier.rebook with
      """javascript
      return {"carrier":"NextCo"};
      """
    And user:tester @login with role of "System"
    When @start process:shipment-dispatch as :c
      | carrier | "SlowCo" |
      | dangerous | false |
      And @invoke element:Missed in :c
      And @invoke element:Missed in :c
      And @invoke element:Missed in :c
      And user:tester @login with role of "Dock"
      And @invoke element:DockDecides in :c
        | decision | "rebook" |
      And @invoke element:Collect in :c
    Then @check :c passed element:Rebook 3 times
      And @check :c passed element:Gone
      And @check :c passed element:HeldOver 0 times
      And @check :c status is "end"
