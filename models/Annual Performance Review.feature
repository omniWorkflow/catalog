Feature: Annual Performance Review
  The yearly review: the employee assesses themselves and the manager rates them; a gap of two points or more is calibrated by HR, a low rating needs an improvement plan, and the review is recorded. A reminder goes out if the self-assessment waits a week.

  Scenario: Ratings agree, a good year
    Given @stub service:notify.employee with
      """javascript
      return {};
      """
      And @stub service:hr.recordReview with
      """javascript
      return {};
      """
    When @start process:"Annual Performance Review" as :c
      | employee | "maria.garcia" |
      | year | 2026 |
      And @invoke element:SelfAssess in :c
        | selfRating | 4 |
      And @invoke element:ManagerRates in :c
        | rating | 4 |
      And @invoke element:Meeting in :c
        | meetingHeld | true |
    Then @check :c passed element:Reviewed
      And @check :c passed element:Calibrate 0 times
      And @check :c passed element:ImprovementPlan 0 times
      And @check :c data.gap is 0
      And @check :c status is "end"

  Scenario: Late self-assessment, ratings far apart, a low rating
    Given @stub service:notify.employee with
      """javascript
      return {};
      """
      And @stub service:hr.recordReview with
      """javascript
      return {};
      """
    When @start process:"Annual Performance Review" as :c
      | employee | "tom.lee" |
      | year | 2026 |
      And @invoke element:Reminder in :c
      And @invoke element:SelfAssess in :c
        | selfRating | 4 |
      And @invoke element:ManagerRates in :c
        | rating | 1 |
      And @invoke element:Calibrate in :c
        | rating | 2 |
      And @invoke element:Meeting in :c
        | meetingHeld | true |
      And @invoke element:ImprovementPlan in :c
        | planAgreed | true |
    Then @check :c passed element:Remind
      And @check :c passed element:Reminded
      And @check :c passed element:Calibrate
      And @check :c passed element:ImprovementPlan
      And @check :c passed element:Reviewed
      And @check :c data.rating is 2
      And @check :c status is "end"
