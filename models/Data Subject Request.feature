Feature: Data Subject Request
  A person asks to see, correct or erase their personal data; their identity is verified first; the request is answered within 30 days (the privacy team is warned at 25); an erasure is refused where the law requires the data to be kept.

  Scenario: Access: exported
    Given @stub service:privacy.export with
      """javascript
      return {"exportLink":"https://example.test/x"};
      """
      And @stub service:privacy.retentionHolds with
      """javascript
      return {};
      """
      And @stub service:privacy.erase with
      """javascript
      return {};
      """
      And @stub service:notify.privacyDeadline with
      """javascript
      return {};
      """
    When @start process:"Data Subject Request" as :c
      | person | "ann" |
      | kind | "access" |
      And @invoke element:Verify in :c
        | verified | true |
      And @invoke element:Reply in :c
    Then @check :c passed element:Export
      And @check :c passed element:Answered
      And @check :c status is "end"

  Scenario: Correction, late: the team is warned
    Given @stub service:privacy.export with
      """javascript
      return {};
      """
      And @stub service:privacy.retentionHolds with
      """javascript
      return {};
      """
      And @stub service:privacy.erase with
      """javascript
      return {};
      """
      And @stub service:notify.privacyDeadline with
      """javascript
      return {};
      """
    When @start process:"Data Subject Request" as :c
      | person | "bob" |
      | kind | "correct" |
      And @invoke element:Verify in :c
        | verified | true |
      And @invoke element:Correct in :c
      And @invoke element:Warn in :c
      And @invoke element:Reply in :c
    Then @check :c passed element:Correct
      And @check :c passed element:SendWarn
      And @check :c passed element:Answered
      And @check :c status is "end"

  Scenario: Erasure done
    Given @stub service:privacy.export with
      """javascript
      return {};
      """
      And @stub service:privacy.retentionHolds with
      """javascript
      return {"mustKeep":false};
      """
      And @stub service:privacy.erase with
      """javascript
      return {};
      """
      And @stub service:notify.privacyDeadline with
      """javascript
      return {};
      """
    When @start process:"Data Subject Request" as :c
      | person | "cy" |
      | kind | "erase" |
      And @invoke element:Verify in :c
        | verified | true |
      And @invoke element:Reply in :c
    Then @check :c passed element:Erase
      And @check :c passed element:Answered
      And @check :c passed element:Refuse 0 times
      And @check :c status is "end"

  Scenario: Erasure refused: kept by law
    Given @stub service:privacy.export with
      """javascript
      return {};
      """
      And @stub service:privacy.retentionHolds with
      """javascript
      return {"mustKeep":true};
      """
      And @stub service:privacy.erase with
      """javascript
      return {};
      """
      And @stub service:notify.privacyDeadline with
      """javascript
      return {};
      """
    When @start process:"Data Subject Request" as :c
      | person | "di" |
      | kind | "erase" |
      And @invoke element:Verify in :c
        | verified | true |
      And @invoke element:Reply in :c
    Then @check :c passed element:Refuse
      And @check :c passed element:Answered
      And @check :c passed element:Erase 0 times
      And @check :c data.outcome is "refused: retained by law"
      And @check :c status is "end"

  Scenario: Identity not verified
    Given @stub service:privacy.export with
      """javascript
      return {};
      """
      And @stub service:privacy.retentionHolds with
      """javascript
      return {};
      """
      And @stub service:privacy.erase with
      """javascript
      return {};
      """
      And @stub service:notify.privacyDeadline with
      """javascript
      return {};
      """
    When @start process:"Data Subject Request" as :c
      | person | "ed" |
      | kind | "access" |
      And @invoke element:Verify in :c
        | verified | false |
    Then @check :c passed element:Unverified
      And @check :c status is "end"
