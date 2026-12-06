Feature: Shipment Dispatch
  The day's packed parcels are grouped by carrier, dangerous goods are declared before booking, the manifest is sent, the driver signs for the collection; a carrier that misses its slot is rebooked with the next one.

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
    When @start process:"Shipment Dispatch" as :c
      | carrier | "FastCo" |
      | dangerous | false |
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
    When @start process:"Shipment Dispatch" as :c
      | carrier | "SlowCo" |
      | dangerous | true |
      And @invoke element:Declare in :c
        | unNumber | "UN1263" |
      And @invoke element:Missed in :c
      And @invoke element:Collect in :c
    Then @check :c passed element:Declare
      And @check :c passed element:Rebook
      And @check :c passed element:Gone
      And @check :c data.carrier is "NextCo"
      And @check :c data.collectionRef is "C-NextCo"
      And @check :c status is "end"
