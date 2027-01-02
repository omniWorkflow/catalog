Feature: Controlled engineering design
  Only a validated requirements baseline and explicitly approved artifact revision may be released.
  Release authorization is independently verified by the host, and publication must be confirmed.
  Service stubs exercise process behavior, not the correctness of the host's underlying checks.

  Scenario: Approved revision passes release controls and publication
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":true};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":true};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "REQ-4" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R1" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "approve" |
      | reviewedArtifactId | "DWG-1" |
      | reviewedRevision | "R1" |
      | reviewFindings | "Reviewed" |
    Then @check :c passed element:Designed
    And @check :c passed element:VerifyRelease
    And @check :c passed element:Publish
    And @check :c data.revision is "R1"
    And @check :c data.published is true
    And @check :c status is "end"

  Scenario: Missing baseline is clarified and revalidated before design
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":true};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":true};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "" |
    And user:tester @login with role of "Requester"
    And @invoke element:Clarify in :c
      | requirementsRef | "REQ-4" |
      | clarifyDecision | "resubmit" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R1" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "approve" |
      | reviewedArtifactId | "DWG-1" |
      | reviewedRevision | "R1" |
      | reviewFindings | "Reviewed" |
    Then @check :c passed element:Designed
    And @check :c passed element:Requirements 2 times
    And @check :c passed element:Clarify
    And @check :c status is "end"

  Scenario: Invalid requirements can be withdrawn without design or publication
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":false};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":true};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":true};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "REQ-4" |
    And user:tester @login with role of "Requester"
    And @invoke element:Clarify in :c
      | clarifyDecision | "withdraw" |
    Then @check :c passed element:Withdrawn
    And @check :c passed element:Develop 0 times
    And @check :c passed element:Publish 0 times
    And @check :c status is "end"

  Scenario: Review requests revision and only the new version is approved
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":true};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":true};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "REQ-4" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R1" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "revise" |
      | reviewedArtifactId | "DWG-1" |
      | reviewedRevision | "R1" |
      | reviewFindings | "Resolve clearance issue" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R2" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "approve" |
      | reviewedArtifactId | "DWG-1" |
      | reviewedRevision | "R2" |
      | reviewFindings | "Reviewed" |
    Then @check :c passed element:Designed
    And @check :c passed element:Review 2 times
    And @check :c passed element:Publish
    And @check :c data.revision is "R2"
    And @check :c status is "end"

  Scenario: Rejected design is never released
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":true};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":true};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "REQ-4" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R1" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "reject" |
      | reviewedArtifactId | "DWG-1" |
      | reviewedRevision | "R1" |
      | reviewFindings | "Reviewed" |
    Then @check :c passed element:NotifyRejection
    And @check :c passed element:Rejected
    And @check :c passed element:VerifyRelease 0 times
    And @check :c passed element:Publish 0 times
    And @check :c status is "end"

  Scenario: Stale approval cannot release a newer revision
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":true};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":true};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "REQ-4" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R2" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "approve" |
      | reviewedArtifactId | "DWG-1" |
      | reviewedRevision | "R1" |
      | reviewFindings | "Reviewed" |
    Then @check :c passed element:ReportHold
    And @check :c passed element:Hold
    And @check :c passed element:VerifyRelease 0 times
    And @check :c passed element:Publish 0 times
    And @check :c status is "end"

  Scenario: Approval of another artifact cannot release the current design
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":true};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":true};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "REQ-4" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R1" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "approve" |
      | reviewedArtifactId | "DWG-2" |
      | reviewedRevision | "R1" |
      | reviewFindings | "Reviewed" |
    Then @check :c passed element:ReportHold
    And @check :c passed element:Hold
    And @check :c passed element:Publish 0 times
    And @check :c status is "end"

  Scenario: An unidentified artifact is returned to the designer
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":true};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":true};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "REQ-4" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "" |
      | revision | "R1" |
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R1" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "approve" |
      | reviewedArtifactId | "DWG-1" |
      | reviewedRevision | "R1" |
      | reviewFindings | "Reviewed" |
    Then @check :c passed element:Designed
    And @check :c passed element:Develop 2 times
    And @check :c passed element:Review 1 times
    And @check :c status is "end"

  Scenario: Release guard blocks an approved design when authority or separation of duties fails
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":false};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":true};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "REQ-4" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R1" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "approve" |
      | reviewedArtifactId | "DWG-1" |
      | reviewedRevision | "R1" |
      | reviewFindings | "Reviewed" |
    Then @check :c passed element:ReportHold
    And @check :c passed element:Hold
    And @check :c passed element:VerifyRelease
    And @check :c passed element:Publish 0 times
    And @check :c status is "end"

  Scenario: An unconfirmed publication is not reported as successful
    Given @stub service:engineering.checkRequirements with
      """javascript
      return {"complete":true};
      """
    And @stub service:engineering.verifyRelease with
      """javascript
      return {"authorized":true};
      """
    And @stub service:engineering.publishDesign with
      """javascript
      return {"published":false};
      """
    And @stub service:engineering.notifyRejection with
      """javascript
      return {};
      """
    And @stub service:engineering.reportReleaseHold with
      """javascript
      return {};
      """
    And user:tester @login with role of "System"
    When @start process:design as :c
      | project | "P-01" |
      | scope | "Equipment layout" |
      | requirementsRef | "REQ-4" |
    And user:tester @login with role of "Designer"
    And @invoke element:Develop in :c
      | artifactId | "DWG-1" |
      | revision | "R1" |
    And user:tester @login with role of "EngineeringLead"
    And @invoke element:Review in :c
      | reviewDecision | "approve" |
      | reviewedArtifactId | "DWG-1" |
      | reviewedRevision | "R1" |
      | reviewFindings | "Reviewed" |
    Then @check :c passed element:ReportHold
    And @check :c passed element:Hold
    And @check :c passed element:Publish
    And @check :c passed element:Designed 0 times
    And @check :c data.published is false
    And @check :c status is "end"
