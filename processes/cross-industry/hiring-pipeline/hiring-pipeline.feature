Feature: Hiring Pipeline
  Filling a vacancy: headcount is approved first, the role is advertised, candidates are screened (no one suitable: advertised again, until the recruiter closes the vacancy), the hiring manager interviews, an offer is made and lapses after a week without an answer (declined or lapsed: the hiring manager chooses again or stops), and the new hire is created.

  Scenario: Approved, shortlisted, offered, accepted
    Given @stub service:ats.publishVacancy with
      """javascript
      return {"postingId":"J-1"};
      """
      And @stub service:ats.sendOffer with
      """javascript
      return {"offerId":"O-1"};
      """
      And @stub service:hr.createEmployee with
      """javascript
      return {"employeeId":"EMP-100"};
      """
      And @stub service:hr.notifyHiringManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:hiring-pipeline as :c
      | role | "Analyst" |
      | headcountApproved | true |
      And user:tester @login with role of "Recruiter"
      And @invoke element:Screen in :c
        | shortlisted | 3 |
      And user:tester @login with role of "HiringManager"
      And @invoke element:Interview in :c
        | outcome | "offer" |
      And user:tester @login with role of "Recruiter"
      And @invoke element:AwaitAnswer in :c
        | accepted | true |
    Then @check :c passed element:Hired
      And @check :c passed element:GetHeadcount 0 times
      And @check :c data.employeeId is "EMP-100"
      And @check :c status is "end"

  Scenario: Headcount refused
    Given @stub service:ats.publishVacancy with
      """javascript
      return {};
      """
      And @stub service:ats.sendOffer with
      """javascript
      return {};
      """
      And @stub service:hr.createEmployee with
      """javascript
      return {};
      """
      And @stub service:hr.notifyHiringManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:hiring-pipeline as :c
      | role | "Designer" |
      | headcountApproved | false |
      And user:tester @login with role of "Finance"
      And @invoke element:GetHeadcount in :c
        | headcountApproved | false |
    Then @check :c passed element:TellCancelled
      And @check :c passed element:Cancelled
      And @check :c passed element:Advertise 0 times
      And @check :c status is "end"

  Scenario: Granted, advertised twice; the offer lapses, the next is declined, then no hire
    Given @stub service:ats.publishVacancy with
      """javascript
      return {"postingId":"J-2"};
      """
      And @stub service:ats.sendOffer with
      """javascript
      return {"offerId":"O-2"};
      """
      And @stub service:hr.createEmployee with
      """javascript
      return {};
      """
      And @stub service:hr.notifyHiringManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:hiring-pipeline as :c
      | role | "Engineer" |
      | headcountApproved | false |
      And user:tester @login with role of "Finance"
      And @invoke element:GetHeadcount in :c
        | headcountApproved | true |
      And user:tester @login with role of "Recruiter"
      And @invoke element:Screen in :c
        | shortlisted | 0 |
      And @invoke element:Screen in :c
        | shortlisted | 2 |
      And user:tester @login with role of "HiringManager"
      And @invoke element:Interview in :c
        | outcome | "offer" |
      And @invoke element:Lapsed in :c
      And @invoke element:Interview in :c
        | outcome | "offer" |
      And user:tester @login with role of "Recruiter"
      And @invoke element:AwaitAnswer in :c
        | accepted | false |
      And user:tester @login with role of "HiringManager"
      And @invoke element:Interview in :c
        | outcome | "no-hire" |
    Then @check :c passed element:GetHeadcount
      And @check :c passed element:Lapsed
      And @check :c passed element:NoHire
      And @check :c passed element:CreateEmployee 0 times
      And @check :c status is "end"

  Scenario: Nobody suitable after advertising again: the recruiter closes the vacancy
    Given @stub service:ats.publishVacancy with
      """javascript
      return {"postingId":"J-3"};
      """
      And @stub service:ats.sendOffer with
      """javascript
      return {};
      """
      And @stub service:hr.createEmployee with
      """javascript
      return {};
      """
      And @stub service:hr.notifyHiringManager with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:hiring-pipeline as :c
      | role | "Actuary" |
      | headcountApproved | true |
      And user:tester @login with role of "Recruiter"
      And @invoke element:Screen in :c
        | shortlisted | 0 |
      And @invoke element:Screen in :c
        | shortlisted | 0 |
        | closeVacancy | true |
    Then @check :c passed element:Advertise 2 times
      And @check :c passed element:NoCandidates
      And @check :c passed element:Interview 0 times
      And @check :c status is "end"
