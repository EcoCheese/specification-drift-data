# feature: customer-portal
# requirements: REQ-155, REQ-156, REQ-157, REQ-158, REQ-159, REQ-160, REQ-161, REQ-162, REQ-163, REQ-164, REQ-165, REQ-166

Feature: Customer portal

  Background:
    Given "Leo Marsh" and "Pia Holm" are customer users of "Acme Logistics" who are not support contacts
    And "Eva Stone" is a support contact of "Acme Logistics"
    And "Omar Diaz" is a customer user of "Borealis Bank"
    And "Leo Marsh" is the requester of T-1234 and "Pia Holm" is the requester of T-1235
    And "Omar Diaz" is the requester of T-1300

  @AC-155-1
  Scenario: TS-155-1-1 Own tickets listed
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" opens the ticket list
    Then the Helpdesk shall show T-1234

  @AC-155-2
  Scenario: TS-155-2-1 Colleague's tickets not listed
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" opens the ticket list
    Then the Helpdesk shall not show T-1235

  @AC-156-1
  Scenario: TS-156-1-1 Support contact sees all of the customer's tickets
    Given "Tim Roe" is a deactivated customer user of "Acme Logistics" and the requester of T-1236
    When "Eva Stone" switches the ticket list to all tickets of "Acme Logistics"
    Then the Helpdesk shall show T-1234, T-1235 and T-1236

  @AC-156-2
  Scenario: TS-156-2-1 Support contact filters by requester
    Given "Eva Stone" is viewing all tickets of "Acme Logistics"
    When "Eva Stone" filters by the requester "Leo Marsh"
    Then the Helpdesk shall show T-1234
    And the Helpdesk shall not show T-1235

  @AC-156-3
  Scenario: TS-156-3-1 Support contact does not see other customers
    Given "Eva Stone" is signed in to the portal
    When "Eva Stone" switches the ticket list to all tickets of "Acme Logistics"
    Then the Helpdesk shall not show T-1300

  @AC-157-1
  Scenario: TS-157-1-1 Link to another customer's ticket
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" opens the link of T-1300
    Then the Helpdesk shall not show T-1300

  @AC-157-2
  Scenario: TS-157-2-1 Link to a colleague's ticket
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" opens the link of T-1235
    Then the Helpdesk shall not show T-1235

  @AC-158-1
  Scenario: TS-158-1-1 Open tickets filter
    Given "Leo Marsh" has tickets with the statuses New, In progress, Waiting for customer, Resolved and Closed
    When "Leo Marsh" filters the ticket list by open tickets
    Then the Helpdesk shall show the New, In progress, Waiting for customer and Resolved tickets
    And the Helpdesk shall not show the closed ticket

  @AC-158-2
  Scenario: TS-158-2-1 Single status filter
    Given "Leo Marsh" has tickets with the statuses In progress and Waiting for customer
    When "Leo Marsh" filters the ticket list by Waiting for customer
    Then the Helpdesk shall show only the ticket with the status Waiting for customer

  @AC-159-1
  Scenario: TS-159-1-1 Search by ticket number
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" searches for "T-1234"
    Then the Helpdesk shall show T-1234

  @AC-159-2
  Scenario: TS-159-2-1 Search by subject
    Given T-1234 has the subject "Export fails at 50%"
    When "Leo Marsh" searches for "export"
    Then the Helpdesk shall show T-1234

  @AC-159-3
  Scenario: TS-159-3-1 Search for a ticket not allowed
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" searches for "T-1300"
    Then the Helpdesk shall not show T-1300

  @AC-160-1
  Scenario: TS-160-1-1 Most recent activity first
    Given "Leo Marsh" is the requester of T-1 and T-2
    And T-1 got an agent reply today and T-2 was created yesterday without later activity
    When "Leo Marsh" opens the ticket list
    Then the Helpdesk shall list T-1 before T-2

  @AC-160-2
  Scenario: TS-160-2-1 Internal note does not count
    Given T-2 is listed below T-1 for "Leo Marsh"
    When an agent adds an internal note to T-2
    Then the Helpdesk shall still list T-1 before T-2

  @AC-161-1
  Scenario: TS-161-1-1 Old closed ticket still visible
    Given "Leo Marsh" is the requester of T-0900, which was closed two years ago
    When "Leo Marsh" filters the ticket list by closed tickets
    Then the Helpdesk shall show T-0900

  @AC-162-1
  Scenario: TS-162-1-1 Ticket details shown
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall show its ticket number, subject, description, product, priority and status

  @AC-162-2
  Scenario: TS-162-2-1 Conversation in order
    Given T-1234 has an agent reply followed by a customer reply with the attachment "trace.zip"
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall show the agent reply and then the customer reply with "trace.zip"

  @AC-163-1
  Scenario: TS-163-1-1 Assignee's first name
    Given "Raj Patel" is the assignee of T-1234
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall show "Raj" as the assignee

  @AC-163-2
  Scenario: TS-163-2-1 No assignee
    Given T-1234 has no assignee
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall not show an assignee

  @AC-163-3
  Scenario: TS-163-3-1 Author of an agent reply
    Given the team lead "Ann Lee" sent an agent reply on T-1234
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall show the reply as written by "Ann"
    And the Helpdesk shall not show "Lee"

  @AC-164-1
  Scenario: TS-164-1-1 Priority change with reason
    Given the assignee changed the priority of T-1234 from Normal to High with the reason "Production stopped"
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall show the change and "Production stopped"

  @AC-164-2
  Scenario: TS-164-2-1 Decline reason
    Given the team lead declined the uncovered ticket T-1237 of "Leo Marsh" with the reason "Your contract for this product ended in May"
    When "Leo Marsh" opens T-1237
    Then the Helpdesk shall show "Your contract for this product ended in May"

  @AC-164-3
  Scenario: TS-164-3-1 Status change
    Given T-1234 changed from In progress to Waiting for customer
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall show the change of status

  @AC-165-1
  Scenario: TS-165-1-1 Reopen deadline shown
    Given T-1234 became Resolved on Monday 1 March 2027 at 11:00 with a reopen period of 5 business days
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall show that T-1234 can be reopened until Monday 8 March 2027 at 11:00

  @AC-165-2
  Scenario: TS-165-2-1 Closed ticket cannot be reopened
    Given T-1234 is a closed ticket
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall not offer to reopen it

  @AC-166-1
  Scenario: TS-166-1-1 Escalation hidden
    Given the resolution target of T-1234 is an escalated target
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall not show the escalation, the deadline or the clock

  @AC-166-2
  Scenario: TS-166-2-1 Reassignments hidden
    Given T-1234 has been reassigned twice
    When "Leo Marsh" opens T-1234
    Then the Helpdesk shall not show the reassignments

  @AC-166-3
  Scenario: TS-166-3-1 Outcome hidden
    Given the first-response target of T-1234 is a breached target
    When "Eva Stone" opens T-1234
    Then the Helpdesk shall not show the outcome
