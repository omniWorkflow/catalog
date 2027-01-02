Feature: Inbound Document Sorting
  A scanned document is read and given a type with a confidence; under 85% a clerk sorts it; invoices are registered with accounts payable, contracts filed with legal, complaints opened as cases, anything else archived.

  Scenario: An invoice, read with confidence
    Given @stub service:capture.classify with
      """javascript
      return {"docType":"invoice","confidence":0.97};
      """
      And @stub service:ap.registerInvoice with
      """javascript
      return {};
      """
      And @stub service:legal.file with
      """javascript
      return {};
      """
      And @stub service:crm.openCase with
      """javascript
      return {};
      """
      And @stub service:dms.archive with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:inbound-document-sorting as :c
      | documentId | "D-1" |
    Then @check :c passed element:Invoice
      And @check :c passed element:Sorted
      And @check :c passed element:Clerk 0 times
      And @check :c status is "end"

  Scenario: A contract
    Given @stub service:capture.classify with
      """javascript
      return {"docType":"contract","confidence":0.9};
      """
      And @stub service:ap.registerInvoice with
      """javascript
      return {};
      """
      And @stub service:legal.file with
      """javascript
      return {};
      """
      And @stub service:crm.openCase with
      """javascript
      return {};
      """
      And @stub service:dms.archive with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:inbound-document-sorting as :c
      | documentId | "D-2" |
    Then @check :c passed element:Contract
      And @check :c status is "end"

  Scenario: Unsure: the clerk says complaint
    Given @stub service:capture.classify with
      """javascript
      return {"docType":"other","confidence":0.5};
      """
      And @stub service:ap.registerInvoice with
      """javascript
      return {};
      """
      And @stub service:legal.file with
      """javascript
      return {};
      """
      And @stub service:crm.openCase with
      """javascript
      return {};
      """
      And @stub service:dms.archive with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:inbound-document-sorting as :c
      | documentId | "D-3" |
      And user:tester @login with role of "MailRoom"
      And @invoke element:Clerk in :c
        | docType | "complaint" |
    Then @check :c passed element:Clerk
      And @check :c passed element:Complaint
      And @check :c passed element:Archive 0 times
      And @check :c status is "end"

  Scenario: Something else: archived
    Given @stub service:capture.classify with
      """javascript
      return {"docType":"other","confidence":0.99};
      """
      And @stub service:ap.registerInvoice with
      """javascript
      return {};
      """
      And @stub service:legal.file with
      """javascript
      return {};
      """
      And @stub service:crm.openCase with
      """javascript
      return {};
      """
      And @stub service:dms.archive with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:inbound-document-sorting as :c
      | documentId | "D-4" |
    Then @check :c passed element:Archive
      And @check :c status is "end"
