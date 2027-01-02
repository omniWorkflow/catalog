Feature: Student Enrolment
  An applicant's grades are checked against the course entry requirement; a near miss goes to the admissions tutor; an offer is accepted within 21 days (or withdrawn, and the applicant told), the fee is paid or a scholarship applied, and the student is enrolled and given an ID.

  Scenario: Meets the requirement, pays the fee
    Given @stub service:sis.requirement with
      """javascript
      return {"required":128,"fee":9000};
      """
      And @stub service:notify.rejection with
      """javascript
      return {};
      """
      And @stub service:finance.applyScholarship with
      """javascript
      return {};
      """
      And @stub service:sis.enrol with
      """javascript
      return {"studentId":"ST-1"};
      """
      And @stub service:notify.offerWithdrawn with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:student-enrolment as :c
      | applicant | "ann" |
      | course | "CS" |
      | points | 136 |
      And user:tester @login with role of "Applicant"
      And @invoke element:Accept in :c
        | scholarship | false |
      And @invoke element:Fee in :c
    Then @check :c passed element:Fee
      And @check :c passed element:Enrolled
      And @check :c passed element:Tutor 0 times
      And @check :c data.studentId is "ST-1"
      And @check :c status is "end"

  Scenario: A near miss, offered by the tutor, on a scholarship
    Given @stub service:sis.requirement with
      """javascript
      return {"required":128,"fee":9000};
      """
      And @stub service:notify.rejection with
      """javascript
      return {};
      """
      And @stub service:finance.applyScholarship with
      """javascript
      return {};
      """
      And @stub service:sis.enrol with
      """javascript
      return {"studentId":"ST-2"};
      """
      And @stub service:notify.offerWithdrawn with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:student-enrolment as :c
      | applicant | "bob" |
      | course | "CS" |
      | points | 122 |
      And user:tester @login with role of "AdmissionsTutor"
      And @invoke element:Tutor in :c
        | decision | "offer" |
      And user:tester @login with role of "Applicant"
      And @invoke element:Accept in :c
        | scholarship | true |
    Then @check :c passed element:Tutor
      And @check :c passed element:Scholar
      And @check :c passed element:Enrolled
      And @check :c status is "end"

  Scenario: A near miss the tutor rejects
    Given @stub service:sis.requirement with
      """javascript
      return {"required":144,"fee":9000};
      """
      And @stub service:notify.rejection with
      """javascript
      return {};
      """
      And @stub service:finance.applyScholarship with
      """javascript
      return {};
      """
      And @stub service:sis.enrol with
      """javascript
      return {};
      """
      And @stub service:notify.offerWithdrawn with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:student-enrolment as :c
      | applicant | "cy" |
      | course | "Med" |
      | points | 140 |
      And user:tester @login with role of "AdmissionsTutor"
      And @invoke element:Tutor in :c
        | decision | "reject" |
    Then @check :c passed element:Rejected
      And @check :c status is "end"

  Scenario: Far below: rejected
    Given @stub service:sis.requirement with
      """javascript
      return {"required":144,"fee":9000};
      """
      And @stub service:notify.rejection with
      """javascript
      return {};
      """
      And @stub service:finance.applyScholarship with
      """javascript
      return {};
      """
      And @stub service:sis.enrol with
      """javascript
      return {};
      """
      And @stub service:notify.offerWithdrawn with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:student-enrolment as :c
      | applicant | "di" |
      | course | "Med" |
      | points | 90 |
    Then @check :c passed element:Rejected
      And @check :c passed element:Tutor 0 times
      And @check :c status is "end"

  Scenario: Never accepts: the offer is withdrawn and the applicant told
    Given @stub service:sis.requirement with
      """javascript
      return {"required":128,"fee":9000};
      """
      And @stub service:notify.rejection with
      """javascript
      return {};
      """
      And @stub service:finance.applyScholarship with
      """javascript
      return {};
      """
      And @stub service:sis.enrol with
      """javascript
      return {};
      """
      And @stub service:notify.offerWithdrawn with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:student-enrolment as :c
      | applicant | "ed" |
      | course | "CS" |
      | points | 150 |
      And @invoke element:Expire in :c
    Then @check :c passed element:TellWithdrawn
      And @check :c passed element:Withdrawn
      And @check :c passed element:Enrol 0 times
      And @check :c status is "end"

  Scenario: Exactly at the requirement: an offer, not the tutor
    Given @stub service:sis.requirement with
      """javascript
      return {"required":128,"fee":9000};
      """
      And @stub service:notify.rejection with
      """javascript
      return {};
      """
      And @stub service:finance.applyScholarship with
      """javascript
      return {};
      """
      And @stub service:sis.enrol with
      """javascript
      return {"studentId":"ST-6"};
      """
      And @stub service:notify.offerWithdrawn with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:student-enrolment as :c
      | applicant | "flo" |
      | course | "CS" |
      | points | 128 |
      And user:tester @login with role of "Applicant"
      And @invoke element:Accept in :c
        | scholarship | true |
    Then @check :c passed element:Tutor 0 times
      And @check :c passed element:Scholar
      And @check :c passed element:Enrolled
      And @check :c status is "end"
