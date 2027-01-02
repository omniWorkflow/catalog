Feature: Event Planning
  An event is prepared: its venue, then its catering. A venue over budget is escalated to the sponsor while the
  preparation goes on (non-interrupting); no venue free stops the preparation and a new date is chosen to plan it again, or the
  event is cancelled (interrupting).

  Background:
    Given @stub service:events.sendInvitations with
      """javascript
      return {};
      """

  Scenario: Within budget: prepared and invited, no escalation
    Given user:tester @login with role of "System"
    When @start process:event-planning as :e
      | eventName | "Launch" |
      | budget | 5000 |
      And user:tester @login with role of "Organiser"
      And @invoke element:Venue in :e
        | venueFree | true |
        | cost | 3000 |
      And @invoke element:Catering in :e
        | guests | 80 |
    Then @check :e passed element:PEnd
      And @check :e passed element:Invite
      And @check :e passed element:Ready
      And @check :e passed element:Sponsor 0 times
      And @check :e status is "end"

  Scenario: Over budget: the sponsor reviews it while the catering is ordered
    Given user:tester @login with role of "System"
    When @start process:event-planning as :e
      | eventName | "Gala" |
      | budget | 5000 |
      And user:tester @login with role of "Organiser"
      And @invoke element:Venue in :e
        | venueFree | true |
        | cost | 7000 |
    Then @check :e passed element:OverBudget
      And @check :e element:Sponsor status is "wait"
      And @check :e element:Catering status is "wait"
    When @invoke element:Catering in :e
        | guests | 200 |
      And user:tester @login with role of "Sponsor"
      And @invoke element:Sponsor in :e
        | newBudget | 7000 |
    Then @check :e passed element:Ready
      And @check :e passed element:Reviewed
      And @check :e status is "end"

  Scenario: No venue: the preparation stops, a new date is chosen and the event is planned again
    Given user:tester @login with role of "System"
    When @start process:event-planning as :e
      | eventName | "Summit" |
      | budget | 5000 |
      And user:tester @login with role of "Organiser"
      And @invoke element:Venue in :e
        | venueFree | false |
    Then @check :e passed element:NoVenue
      And @check :e passed element:Catering 0 times
      And @check :e element:NewDate status is "wait"
    When @invoke element:NewDate in :e
        | date | "2027-05-20" |
        | cancelEvent | false |
      And @invoke element:Venue in :e
        | venueFree | true |
        | cost | 4000 |
      And @invoke element:Catering in :e
        | guests | 120 |
    Then @check :e passed element:Venue 2 times
      And @check :e passed element:Invite
      And @check :e passed element:Ready
      And @check :e status is "end"

  Scenario: No venue on any date: the organiser cancels the event instead
    Given user:tester @login with role of "System"
    When @start process:event-planning as :e
      | eventName | "Retreat" |
      | budget | 5000 |
      And user:tester @login with role of "Organiser"
      And @invoke element:Venue in :e
        | venueFree | false |
      And @invoke element:NewDate in :e
        | cancelEvent | true |
    Then @check :e passed element:EventCancelled
      And @check :e passed element:Venue 1 times
      And @check :e passed element:Invite 0 times
      And @check :e status is "end"
