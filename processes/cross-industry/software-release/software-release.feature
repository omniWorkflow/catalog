Feature: Software Release
  A release candidate is built, tested and security-scanned side by side; a failure goes back to the developers; it is released to staging, signed off by the product owner, rolled out to production in a canary first, and promoted or withdrawn on its error rate.

  Scenario: Clean, signed off, promoted
    Given @stub service:ci.build with
      """javascript
      return {"artifact":"app-2.1.0"};
      """
      And @stub service:ci.test with
      """javascript
      return {"testsPassed":true};
      """
      And @stub service:security.scan with
      """javascript
      return {"criticalFindings":0};
      """
      And @stub service:deploy.staging with
      """javascript
      return {};
      """
      And @stub service:deploy.canary with
      """javascript
      return {"errorRate":0.2};
      """
      And @stub service:deploy.promote with
      """javascript
      return {};
      """
      And @stub service:deploy.withdraw with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:software-release as :c
      | version | "2.1.0" |
      And user:tester @login with role of "ProductOwner"
      And @invoke element:SignOff in :c
        | decision | "approve" |
    Then @check :c passed element:Released
      And @check :c passed element:Fix 0 times
      And @check :c status is "end"

  Scenario: A critical finding, fixed; the product owner sends it back once; the canary fails
    Given @stub service:ci.build with
      """javascript
      return { artifact: 'app-' + input.version };
      """
      And @stub service:ci.test with
      """javascript
      return {"testsPassed":true};
      """
      And @stub service:security.scan with
      """javascript
      return { criticalFindings: input.artifact == 'app-2.2.0' ? 2 : 0 };
      """
      And @stub service:deploy.staging with
      """javascript
      return {};
      """
      And @stub service:deploy.canary with
      """javascript
      return {"errorRate":4};
      """
      And @stub service:deploy.promote with
      """javascript
      return {};
      """
      And @stub service:deploy.withdraw with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:software-release as :c
      | version | "2.2.0" |
      And user:tester @login with role of "Developer"
      And @invoke element:Fix in :c
        | version | "2.2.1" |
      And user:tester @login with role of "ProductOwner"
      And @invoke element:SignOff in :c
        | decision | "reject" |
      And user:tester @login with role of "Developer"
      And @invoke element:Fix in :c
        | version | "2.2.2" |
      And user:tester @login with role of "ProductOwner"
      And @invoke element:SignOff in :c
        | decision | "approve" |
    Then @check :c passed element:Fix
      And @check :c passed element:Withdrawn
      And @check :c passed element:Promote 0 times
      And @check :c data.artifact is "app-2.2.2"
      And @check :c status is "end"
