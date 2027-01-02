Feature: Content Publishing Review
  An article is checked automatically for broken links and readability, then by an editor, who may send it back; one that makes product or financial claims also goes to compliance; approved articles are scheduled and published.

  Scenario: Clean and approved
    Given @stub service:cms.lint with
      """javascript
      return {"brokenLinks":0};
      """
      And @stub service:cms.publish with
      """javascript
      return {"url":"/ten-tips"};
      """
    And user:tester @login with role of "System"
    When @start process:content-publishing-review as :c
      | title | "Ten tips" |
      | makesClaims | false |
      And user:tester @login with role of "Editor"
      And @invoke element:Editor in :c
        | decision | "approve" |
    Then @check :c passed element:Published
      And @check :c passed element:Revise 0 times
      And @check :c passed element:Compliance 0 times
      And @check :c status is "end"

  Scenario: Broken links fixed; compliance sends it back once
    Given @stub service:cms.lint with
      """javascript
      return { brokenLinks: data.brokenLinks === undefined ? 2 : 0 };
      """
      And @stub service:cms.publish with
      """javascript
      return {"url":"/save"};
      """
    And user:tester @login with role of "System"
    When @start process:content-publishing-review as :c
      | title | "Save 30%" |
      | makesClaims | true |
      And user:tester @login with role of "Author"
      And @invoke element:Revise in :c
      And user:tester @login with role of "Editor"
      And @invoke element:Editor in :c
        | decision | "approve" |
      And user:tester @login with role of "Compliance"
      And @invoke element:Compliance in :c
        | decision | "revise" |
      And user:tester @login with role of "Author"
      And @invoke element:Revise in :c
      And user:tester @login with role of "Editor"
      And @invoke element:Editor in :c
        | decision | "approve" |
      And user:tester @login with role of "Compliance"
      And @invoke element:Compliance in :c
        | decision | "approve" |
    Then @check :c passed element:Revise
      And @check :c passed element:Compliance
      And @check :c passed element:Published
      And @check :c status is "end"

  Scenario: The editor wants changes
    Given @stub service:cms.lint with
      """javascript
      return {"brokenLinks":0};
      """
      And @stub service:cms.publish with
      """javascript
      return {"url":"/draft"};
      """
    And user:tester @login with role of "System"
    When @start process:content-publishing-review as :c
      | title | "Draft" |
      | makesClaims | false |
      And user:tester @login with role of "Editor"
      And @invoke element:Editor in :c
        | decision | "revise" |
      And user:tester @login with role of "Author"
      And @invoke element:Revise in :c
      And user:tester @login with role of "Editor"
      And @invoke element:Editor in :c
        | decision | "approve" |
    Then @check :c passed element:Revise
      And @check :c passed element:Published
      And @check :c status is "end"
