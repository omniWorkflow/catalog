Feature: Customer Identity Verification
  A new bank customer's identity document is verified while they are screened against sanctions and politically exposed persons; a business customer also declares its owners; a risk rating decides: low opens the account, medium needs a second document, high goes to enhanced due diligence by compliance.

  Scenario: A person, low risk
    Given @stub service:idv.verify with
      """javascript
      return {"documentMatch":0.98};
      """
      And @stub service:compliance.screenPerson with
      """javascript
      return {"sanctionsHit":false,"pep":false};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.applicationDeclined with
      """javascript
      return {};
      """
      And @stub service:core.openAccount with
      """javascript
      return {"accountNumber":"001"};
      """
    And user:tester @login with role of "System"
    When @start process:customer-identity-verification as :c
      | name | "Ann Lee" |
      | kind | "person" |
      | country | "GB" |
    Then @check :c passed element:Opened
      And @check :c passed element:Owners 0 times
      And @check :c passed element:SecondDoc 0 times
      And @check :c passed element:Edd 0 times
      And @check :c data.risk is "low"
      And @check :c status is "end"

  Scenario: A business with many owners: a second document
    Given @stub service:idv.verify with
      """javascript
      return {"documentMatch":0.95};
      """
      And @stub service:compliance.screenPerson with
      """javascript
      return {"sanctionsHit":false,"pep":false};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.applicationDeclined with
      """javascript
      return {};
      """
      And @stub service:core.openAccount with
      """javascript
      return {"accountNumber":"002"};
      """
    And user:tester @login with role of "System"
    When @start process:customer-identity-verification as :c
      | name | "Lee Ltd" |
      | kind | "business" |
      | country | "GB" |
      And user:tester @login with role of "Applicant"
      And @invoke element:Owners in :c
        | owners | 5 |
      And user:tester @login with role of "Onboarding"
      And @invoke element:SecondDoc in :c
        | verified | true |
    Then @check :c passed element:Owners
      And @check :c passed element:SecondDoc
      And @check :c passed element:Record
      And @check :c passed element:Opened
      And @check :c data.risk is "medium"
      And @check :c status is "end"

  Scenario: A politically exposed person: compliance declines
    Given @stub service:idv.verify with
      """javascript
      return {"documentMatch":0.97};
      """
      And @stub service:compliance.screenPerson with
      """javascript
      return {"sanctionsHit":false,"pep":true};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.applicationDeclined with
      """javascript
      return {};
      """
      And @stub service:core.openAccount with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-identity-verification as :c
      | name | "Min Ister" |
      | kind | "person" |
      | country | "XX" |
      And user:tester @login with role of "Compliance"
      And @invoke element:Edd in :c
        | verified | false |
    Then @check :c passed element:Edd
      And @check :c passed element:TellDeclined
      And @check :c passed element:Declined
      And @check :c passed element:Open 0 times
      And @check :c data.risk is "high"
      And @check :c status is "end"

  Scenario: A sanctions hit
    Given @stub service:idv.verify with
      """javascript
      return {"documentMatch":0.99};
      """
      And @stub service:compliance.screenPerson with
      """javascript
      return {"sanctionsHit":true,"pep":false};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.applicationDeclined with
      """javascript
      return {};
      """
      And @stub service:core.openAccount with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:customer-identity-verification as :c
      | name | "Bad Actor" |
      | kind | "person" |
      | country | "XX" |
    Then @check :c passed element:Blocked
      And @check :c status is "end"

  Scenario: The document check returns no score: enhanced due diligence, not opened at once
    Given @stub service:idv.verify with
      """javascript
      return {};
      """
      And @stub service:compliance.screenPerson with
      """javascript
      return {"sanctionsHit":false,"pep":false};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.applicationDeclined with
      """javascript
      return {};
      """
      And @stub service:core.openAccount with
      """javascript
      return {"accountNumber":"009"};
      """
    And user:tester @login with role of "System"
    When @start process:customer-identity-verification as :c
      | name | "Ann Lee" |
      | kind | "person" |
      | country | "GB" |
    Then @check :c passed element:Open 0 times
      And @check :c data.risk is "high"
    And user:tester @login with role of "Compliance"
    When @invoke element:Edd in :c
        | verified | true |
    Then @check :c passed element:Record
      And @check :c passed element:Opened
      And @check :c status is "end"

  Scenario: The screening returns nothing: enhanced due diligence, not opened at once
    Given @stub service:idv.verify with
      """javascript
      return {"documentMatch":0.98};
      """
      And @stub service:compliance.screenPerson with
      """javascript
      return {};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.applicationDeclined with
      """javascript
      return {};
      """
      And @stub service:core.openAccount with
      """javascript
      return {"accountNumber":"009"};
      """
    And user:tester @login with role of "System"
    When @start process:customer-identity-verification as :c
      | name | "Ann Lee" |
      | kind | "person" |
      | country | "GB" |
    Then @check :c passed element:Open 0 times
      And @check :c data.risk is "high"
      And @check :c element:Edd status is "wait"

  Scenario: A business that declares no owner count: a second document
    Given @stub service:idv.verify with
      """javascript
      return {"documentMatch":0.98};
      """
      And @stub service:compliance.screenPerson with
      """javascript
      return {"sanctionsHit":false,"pep":false};
      """
      And @stub service:audit.log with
      """javascript
      return {};
      """
      And @stub service:notify.applicationDeclined with
      """javascript
      return {};
      """
      And @stub service:core.openAccount with
      """javascript
      return {"accountNumber":"009"};
      """
    And user:tester @login with role of "System"
    When @start process:customer-identity-verification as :c
      | name | "Lee Ltd" |
      | kind | "business" |
      | country | "GB" |
      And user:tester @login with role of "Applicant"
      And @invoke element:Owners in :c
    Then @check :c passed element:Open 0 times
      And @check :c data.risk is "medium"
    And user:tester @login with role of "Onboarding"
    When @invoke element:SecondDoc in :c
        | verified | false |
    Then @check :c passed element:TellDeclined
      And @check :c passed element:Declined
      And @check :c passed element:Open 0 times
      And @check :c status is "end"
