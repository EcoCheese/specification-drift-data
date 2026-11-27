# feature: satisfaction-ratings
# requirements: REQ-167, REQ-168, REQ-169, REQ-170, REQ-171, REQ-172, REQ-173, REQ-174, REQ-175

Feature: Satisfaction ratings

  Background:
    Given "Leo Marsh" is the requester of T-5001 and "Eva Stone" is a support contact of its customer
    And T-5001 is in the team queue of "Billing Team", whose team lead is "Ann Lee" and team member "Raj Patel"
    And T-5001 was resolved by its assignee "Raj Patel"

  @AC-167-1
  Scenario: TS-167-1-1 Rating link after a staff resolution
    Given "Raj Patel" is the assignee of T-5002 of "Leo Marsh"
    When "Raj Patel" resolves T-5002
    Then the resolution email to "Leo Marsh" shall include a link to rate T-5002 in the portal

  @AC-167-2
  Scenario: TS-167-2-1 No rating link after a customer resolution
    Given "Leo Marsh" is the requester of T-5003, which staff have never resolved
    When "Leo Marsh" marks T-5003 as resolved
    Then the resolution email shall not include a link to rate T-5003

  @AC-168-1
  Scenario: TS-168-1-1 Requester rates
    Given the rating window of T-5001 is open
    When "Leo Marsh" rates T-5001 with the score 4
    Then the Helpdesk shall save the rating

  @AC-168-2
  Scenario: TS-168-2-1 Support contact cannot rate
    Given the rating window of T-5001 is open
    When "Eva Stone" tries to rate T-5001
    Then the Helpdesk shall not save a rating

  @AC-169-1
  Scenario: TS-169-1-1 Lowest score without a comment
    Given the rating window of T-5001 is open
    When "Leo Marsh" rates T-5001 with the score 1 and no comment
    Then the Helpdesk shall save the rating

  @AC-169-1
  Scenario: TS-169-1-2 Highest score without a comment
    Given the rating window of T-5001 is open
    When "Leo Marsh" rates T-5001 with the score 5 and no comment
    Then the Helpdesk shall save the rating

  @AC-169-2
  Scenario: TS-169-2-1 Score below the scale
    Given the rating window of T-5001 is open
    When "Leo Marsh" rates T-5001 with the score 0
    Then the Helpdesk shall not save the rating

  @AC-169-2
  Scenario: TS-169-2-2 Score above the scale
    Given the rating window of T-5001 is open
    When "Leo Marsh" rates T-5001 with the score 6
    Then the Helpdesk shall not save the rating

  @AC-169-3
  Scenario: TS-169-3-1 Comment of 2000 characters
    Given the rating window of T-5001 is open
    When "Leo Marsh" rates T-5001 with the score 3 and a comment of 2000 characters
    Then the Helpdesk shall save the rating

  @AC-169-4
  Scenario: TS-169-4-1 Comment of 2001 characters
    Given the rating window of T-5001 is open
    When "Leo Marsh" rates T-5001 with the score 3 and a comment of 2001 characters
    Then the Helpdesk shall not save the rating

  @AC-170-1
  Scenario: TS-170-1-1 Staff-resolved then customer-resolved
    Given T-5001 was reopened after its staff resolution
    When "Leo Marsh" marks T-5001 as resolved and then rates it
    Then the Helpdesk shall save the rating

  @AC-170-2
  Scenario: TS-170-2-1 Closed after waiting, never resolved by staff
    Given "Leo Marsh" is the requester of T-5004, which was closed at the end of its waiting period and never resolved by staff
    When "Leo Marsh" tries to rate T-5004
    Then the Helpdesk shall not save a rating

  @AC-170-3
  Scenario: TS-170-3-1 Declined ticket
    Given "Leo Marsh" is the requester of the declined uncovered ticket T-5005
    When "Leo Marsh" tries to rate T-5005
    Then the Helpdesk shall not save a rating

  @AC-171-1
  Scenario: TS-171-1-1 Last minute of the rating window
    Given T-5001 was closed on Monday 1 March 2027 at 11:00 and its business calendar has business days Monday to Friday without holidays
    When "Leo Marsh" rates T-5001 on Monday 15 March 2027 at 10:59
    Then the Helpdesk shall save the rating

  @AC-171-2
  Scenario: TS-171-2-1 Rating window over
    Given T-5001 was closed on Monday 1 March 2027 at 11:00 and its business calendar has business days Monday to Friday without holidays
    When "Leo Marsh" tries to rate T-5001 on Monday 15 March 2027 at 11:01
    Then the Helpdesk shall not save the rating

  @AC-171-3
  Scenario: TS-171-3-1 Rating while resolved
    Given T-5001 has the status Resolved after its first resolution by staff
    When "Leo Marsh" opens T-5001 in the portal
    Then the Helpdesk shall let "Leo Marsh" rate T-5001

  @AC-172-1
  Scenario: TS-172-1-1 Later rating replaces the earlier one
    Given "Leo Marsh" rated T-5001 with the score 2
    And T-5001 was reopened and resolved again by staff
    When "Leo Marsh" rates T-5001 with the score 4
    Then T-5001 shall have only the rating 4

  @AC-172-2
  Scenario: TS-172-2-1 No second rating
    Given "Leo Marsh" rated T-5001 with the score 5
    When "Leo Marsh" rates T-5001 again with the score 3
    Then T-5001 shall have one rating, with the score 3

  @AC-173-1
  Scenario: TS-173-1-1 Sign-in before rating
    Given "Leo Marsh" is not signed in to the portal
    When "Leo Marsh" opens the rating link of T-5001
    Then the Helpdesk shall ask "Leo Marsh" to sign in
    And the Helpdesk shall then show the rating form for T-5001

  @AC-173-2
  Scenario: TS-173-2-1 Rating without sign-in
    Given nobody is signed in to the portal
    When someone tries to send a rating for T-5001
    Then the Helpdesk shall not save it

  @AC-174-1
  Scenario: TS-174-1-1 Team member sees the rating
    Given "Leo Marsh" rated T-5001 with the score 4 and the comment "Quick and clear"
    When "Raj Patel" opens T-5001
    Then the Helpdesk shall show the score 4 and "Quick and clear"

  @AC-174-2
  Scenario: TS-174-2-1 Manager sees the rating
    Given "Leo Marsh" rated T-5001 with the score 4 and the comment "Quick and clear"
    When the manager "Mia Berg" opens T-5001
    Then the Helpdesk shall show the score 4 and "Quick and clear"

  @AC-174-3
  Scenario: TS-174-3-1 Agent of another team does not see it
    Given "Leo Marsh" rated T-5001
    And "Ola Kim" is not a team member of "Billing Team" and holds only the agent role
    When "Ola Kim" looks for the rating of T-5001
    Then the Helpdesk shall not show it

  @AC-175-1
  Scenario: TS-175-1-1 Poor rating alerts the team lead
    Given the rating window of T-5001 is open
    When "Leo Marsh" rates T-5001 with the score 2
    Then the Helpdesk shall send "Ann Lee" a staff notice naming T-5001 and the score 2

  @AC-175-2
  Scenario: TS-175-2-1 Middling rating does not alert
    Given the rating window of T-5001 is open
    When "Leo Marsh" rates T-5001 with the score 3
    Then the Helpdesk shall not send a staff notice about the rating
