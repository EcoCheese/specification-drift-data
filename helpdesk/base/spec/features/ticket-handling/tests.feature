# feature: ticket-handling
# requirements: REQ-085, REQ-086, REQ-087, REQ-088, REQ-089, REQ-090, REQ-091, REQ-092, REQ-093, REQ-094, REQ-095, REQ-096, REQ-097, REQ-098, REQ-099, REQ-100, REQ-101, REQ-102, REQ-103, REQ-104, REQ-105, REQ-106, REQ-107, REQ-108, REQ-109, REQ-110, REQ-111, REQ-112, REQ-113, REQ-114, REQ-115, REQ-116, REQ-117, REQ-118, REQ-119, REQ-120, REQ-121, REQ-122, REQ-123, REQ-124, REQ-125, REQ-126, REQ-127, REQ-128

Feature: Ticket handling

  Background:
    Given "Billing Team" owns the product line of "Ledger" and "Payroll", has the team lead "Ann Lee" and the team members "Raj Patel" and "Tom Hale"
    And "Mobile Team" owns the product line of "Field App" and has the team lead "Ola Kim"
    And "Leo Marsh" is an active customer user of "Acme Logistics", "Eva Stone" is its support contact and "Pia Holm" is a customer user of it who is not a support contact
    And the active contract "Acme Gold" of "Acme Logistics" covers "Ledger" and "Payroll" with the business calendar "Berlin Office", which has a working period on Monday to Friday
    And "Mia Berg" holds only the manager role

  @AC-085-1
  Scenario: TS-085-1-1 One status per ticket
    Given the ticket T-2001 exists
    When a staff user opens T-2001
    Then the Helpdesk shall show exactly one of New, In progress, Waiting for customer, Resolved and Closed

  @AC-086-1
  Scenario: TS-086-1-1 New ticket
    Given "Leo Marsh" is signed in to the portal
    When the Helpdesk creates a ticket for "Ledger" from the portal
    Then the ticket shall have the status New and no assignee

  @AC-087-1
  Scenario: TS-087-1-1 Team lead assigns
    Given T-2002 is an unassigned ticket in the team queue of "Billing Team"
    When "Ann Lee" assigns T-2002 to "Raj Patel"
    Then "Raj Patel" shall be the assignee of T-2002

  @AC-087-2
  Scenario: TS-087-2-1 Team lead reassigns
    Given "Raj Patel" is the assignee of T-2003 in the team queue of "Billing Team"
    When "Ann Lee" reassigns T-2003 to "Tom Hale"
    Then "Tom Hale" shall be the assignee of T-2003

  @AC-087-3
  Scenario: TS-087-3-1 Agent cannot assign
    Given "Raj Patel" is the assignee of T-2003
    When "Tom Hale" tries to assign T-2003 to "Tom Hale"
    Then the assignee of T-2003 shall still be "Raj Patel"

  @AC-088-1
  Scenario: TS-088-1-1 Agent takes a ticket
    Given T-2004 is an unassigned ticket in the team queue of "Billing Team"
    When "Raj Patel" takes T-2004
    Then "Raj Patel" shall be the assignee of T-2004

  @AC-088-2
  Scenario: TS-088-2-1 Assigned ticket cannot be taken
    Given "Raj Patel" is the assignee of T-2005
    When "Tom Hale" tries to take T-2005
    Then the assignee of T-2005 shall still be "Raj Patel"

  @AC-088-3
  Scenario: TS-088-3-1 Ticket of another team cannot be taken
    Given T-2006 is an unassigned ticket in the team queue of "Mobile Team"
    When "Raj Patel" tries to take T-2006
    Then "Raj Patel" shall not be the assignee of T-2006

  @AC-089-1
  Scenario: TS-089-1-1 Assignee from another team
    Given T-2007 is in the team queue of "Billing Team"
    And "Ola Kim" is not a team member of "Billing Team"
    When "Ann Lee" tries to assign T-2007 to "Ola Kim"
    Then "Ola Kim" shall not be the assignee of T-2007

  @AC-089-2
  Scenario: TS-089-2-1 Deactivated staff user
    Given "Sam Ode" is a deactivated staff user
    When "Ann Lee" tries to assign T-2007 to "Sam Ode"
    Then "Sam Ode" shall not be the assignee of T-2007

  @AC-089-3
  Scenario: TS-089-3-1 Ticket in the triage queue
    Given T-2008 is in the triage queue
    When "Ann Lee" tries to assign T-2008 to "Raj Patel"
    Then T-2008 shall have no assignee

  @AC-090-1
  Scenario: TS-090-1-1 Assignment starts the work
    Given T-2009 has the status New
    When "Ann Lee" assigns T-2009 to "Raj Patel"
    Then T-2009 shall have the status In progress

  @AC-090-2
  Scenario: TS-090-2-1 Reassigning a waiting ticket
    Given T-2010 has the status Waiting for customer and the assignee "Raj Patel"
    When "Ann Lee" reassigns T-2010 to "Tom Hale"
    Then T-2010 shall still have the status Waiting for customer

  @AC-091-1
  Scenario: TS-091-1-1 In progress back to New
    Given T-2011 has the status In progress and the assignee "Tom Hale"
    When an administrator deactivates "Tom Hale"
    Then T-2011 shall have the status New

  @AC-091-2
  Scenario: TS-091-2-1 Waiting stays waiting
    Given T-2012 has the status Waiting for customer and the assignee "Tom Hale"
    When an administrator deactivates "Tom Hale"
    Then T-2012 shall have the status Waiting for customer and no assignee

  @AC-091-3
  Scenario: TS-091-3-1 Resolved stays resolved
    Given T-2013 has the status Resolved and the assignee "Tom Hale"
    When an administrator deactivates "Tom Hale"
    Then T-2013 shall have the status Resolved and no assignee

  @AC-092-1
  Scenario: TS-092-1-1 Assignee told
    Given T-2014 is an unassigned ticket
    When "Ann Lee" assigns T-2014 to "Raj Patel"
    Then the Helpdesk shall send "Raj Patel" a staff notice naming T-2014

  @AC-092-2
  Scenario: TS-092-2-1 No notice when taking
    Given T-2015 is an unassigned ticket
    When "Raj Patel" takes T-2015
    Then the Helpdesk shall not send "Raj Patel" a staff notice about the assignment

  @AC-093-1
  Scenario: TS-093-1-1 Assignee replies
    Given "Raj Patel" is the assignee of the open ticket T-2016
    When "Raj Patel" sends an agent reply on T-2016
    Then the Helpdesk shall add the agent reply to T-2016

  @AC-093-2
  Scenario: TS-093-2-1 Team lead replies on an unassigned ticket
    Given T-2017 is an unassigned ticket in the team queue of "Billing Team"
    When "Ann Lee" sends an agent reply on T-2017
    Then the Helpdesk shall add the agent reply to T-2017

  @AC-093-3
  Scenario: TS-093-3-1 Other team member cannot reply
    Given "Raj Patel" is the assignee of T-2016
    When "Tom Hale" tries to send an agent reply on T-2016
    Then the Helpdesk shall not add the agent reply

  @AC-094-1
  Scenario: TS-094-1-1 Agent reply emailed
    Given "Leo Marsh" is the requester of T-1234
    When the agent reply "Please send the log file" is added to T-1234
    Then the Helpdesk shall send "Leo Marsh" an email with "Please send the log file" and "[T-1234]" in its subject line

  @AC-094-2
  Scenario: TS-094-2-1 Support contacts not emailed
    Given "Leo Marsh" is the requester of T-1234
    When an agent reply is added to T-1234
    Then the Helpdesk shall not send the agent reply by email to "Eva Stone"

  @AC-095-1
  Scenario: TS-095-1-1 Team member adds a note
    Given "Raj Patel" is the assignee of the open ticket T-2018
    When "Tom Hale" adds an internal note to T-2018
    Then the Helpdesk shall add the internal note to T-2018

  @AC-095-2
  Scenario: TS-095-2-1 Agent of another team cannot add a note
    Given T-2018 is in the team queue of "Billing Team"
    When "Ola Kim" tries to add an internal note to T-2018
    Then the Helpdesk shall not add the internal note

  @AC-096-1
  Scenario: TS-096-1-1 Agent sees the team's tickets
    Given T-2019 is in the team queue of "Billing Team"
    When "Raj Patel" opens the tickets
    Then the Helpdesk shall show T-2019

  @AC-096-2
  Scenario: TS-096-2-1 Team lead sees the triage queue
    Given T-2020 is in the triage queue
    When "Ann Lee" opens the tickets
    Then the Helpdesk shall show T-2020 in the triage queue

  @AC-096-3
  Scenario: TS-096-3-1 Agent does not see other queues
    Given T-2020 is in the triage queue
    And T-2021 is in the team queue of "Mobile Team"
    When "Raj Patel" opens the tickets
    Then the Helpdesk shall not show T-2020 or T-2021

  @AC-097-1
  Scenario: TS-097-1-1 Manager reads any ticket
    Given T-2021 is in the team queue of "Mobile Team"
    When "Mia Berg" opens T-2021
    Then the Helpdesk shall show T-2021 with its ticket history

  @AC-097-2
  Scenario: TS-097-2-1 Manager cannot change a ticket
    Given T-2021 is an open ticket
    When "Mia Berg" tries to add an internal note to T-2021
    Then the Helpdesk shall not make the change

  @AC-098-1
  Scenario: TS-098-1-1 Assignee waits for the customer
    Given "Raj Patel" is the assignee of T-2022 with the status In progress
    When "Raj Patel" sets T-2022 to Waiting for customer
    Then T-2022 shall have the status Waiting for customer

  @AC-098-2
  Scenario: TS-098-2-1 New ticket cannot wait
    Given T-2023 has the status New
    When "Ann Lee" tries to set T-2023 to Waiting for customer
    Then T-2023 shall still have the status New

  @AC-099-1
  Scenario: TS-099-1-1 Reply ends the wait
    Given "Raj Patel" is the assignee of T-2024 with the status Waiting for customer
    When a customer reply of "Leo Marsh" is added to T-2024
    Then T-2024 shall have the status In progress

  @AC-099-2
  Scenario: TS-099-2-1 Reply to an unassigned waiting ticket
    Given T-2025 has the status Waiting for customer and no assignee
    When a customer reply of "Leo Marsh" is added to T-2025
    Then T-2025 shall have the status New

  @AC-099-3
  Scenario: TS-099-3-1 Agent reply keeps the wait
    Given "Raj Patel" is the assignee of T-2024 with the status Waiting for customer
    When "Raj Patel" sends an agent reply on T-2024
    Then T-2024 shall still have the status Waiting for customer

  @AC-100-1
  Scenario: TS-100-1-1 Reminder after 3 business days
    Given T-2026 became Waiting for customer on Monday 1 March 2027 at 15:00 Europe/Berlin
    And its reminder period is 3 business days
    When Thursday 4 March 2027 at 15:00 Europe/Berlin comes
    Then the Helpdesk shall send "Leo Marsh" a waiting reminder for T-2026

  @AC-100-2
  Scenario: TS-100-2-1 No reminder after a reply
    Given T-2026 became Waiting for customer on Monday 1 March 2027 at 15:00 Europe/Berlin
    And a customer reply was added to T-2026 on Wednesday 3 March 2027
    When Thursday 4 March 2027 at 15:00 Europe/Berlin comes
    Then the Helpdesk shall not send a waiting reminder for T-2026

  @AC-100-3
  Scenario: TS-100-3-1 No reminder before the reminder period
    Given T-2026 became Waiting for customer on Monday 1 March 2027 at 15:00 Europe/Berlin
    When Thursday 4 March 2027 at 14:59 Europe/Berlin comes
    Then the Helpdesk shall not have sent a waiting reminder for T-2026

  @AC-101-1
  Scenario: TS-101-1-1 Closed after 5 business days
    Given T-2027 became Waiting for customer on Monday 1 March 2027 at 15:00 Europe/Berlin
    And its waiting period is 5 business days
    When Monday 8 March 2027 at 15:00 Europe/Berlin comes
    Then T-2027 shall have the status Closed

  @AC-101-2
  Scenario: TS-101-2-1 Not closed after a reply
    Given T-2027 became Waiting for customer on Monday 1 March 2027 at 15:00 Europe/Berlin
    And a customer reply was added to T-2027 on Friday 5 March 2027
    When Monday 8 March 2027 at 15:00 Europe/Berlin comes
    Then T-2027 shall not be a closed ticket

  @AC-101-3
  Scenario: TS-101-3-1 Waiting counted from the last time
    Given T-2028 became Waiting for customer on Monday 1 March 2027 at 15:00 Europe/Berlin
    And T-2028 became In progress on Tuesday 2 March 2027
    And T-2028 became Waiting for customer again on Wednesday 3 March 2027 at 10:00 Europe/Berlin
    When Monday 8 March 2027 at 15:00 Europe/Berlin comes
    Then T-2028 shall not be a closed ticket
    And the Helpdesk shall close T-2028 on Wednesday 10 March 2027 at 10:00 Europe/Berlin

  @AC-102-1
  Scenario: TS-102-1-1 Assignee resolves
    Given "Raj Patel" is the assignee of T-2029 with the status In progress
    When "Raj Patel" resolves T-2029
    Then T-2029 shall have the status Resolved

  @AC-102-2
  Scenario: TS-102-2-1 Team lead resolves a new ticket
    Given T-2030 has the status New in the team queue of "Billing Team"
    When "Ann Lee" resolves T-2030
    Then T-2030 shall have the status Resolved

  @AC-102-3
  Scenario: TS-102-3-1 Other team member cannot resolve
    Given "Raj Patel" is the assignee of T-2029 with the status In progress
    When "Tom Hale" tries to resolve T-2029
    Then T-2029 shall still have the status In progress

  @AC-103-1
  Scenario: TS-103-1-1 Requester resolves
    Given "Leo Marsh" is the requester of T-2031 with the status In progress
    When "Leo Marsh" marks T-2031 as resolved in the portal
    Then T-2031 shall have the status Resolved

  @AC-103-2
  Scenario: TS-103-2-1 Support contact resolves
    Given "Leo Marsh" is the requester of T-2032 with the status Waiting for customer
    When "Eva Stone" marks T-2032 as resolved in the portal
    Then T-2032 shall have the status Resolved

  @AC-103-3
  Scenario: TS-103-3-1 Colleague cannot resolve
    Given "Leo Marsh" is the requester of T-2031 with the status In progress
    When "Pia Holm" tries to mark T-2031 as resolved
    Then T-2031 shall still have the status In progress

  @AC-104-1
  Scenario: TS-104-1-1 Resolution email
    Given the reopen period is 5 business days
    When T-2033 of "Leo Marsh" becomes Resolved on Monday 1 March 2027 at 11:00 Europe/Berlin
    Then the Helpdesk shall send "Leo Marsh" an email that T-2033 can be reopened until Monday 8 March 2027 at 11:00
    And the email shall link to T-2033 in the portal

  @AC-105-1
  Scenario: TS-105-1-1 Requester reopens
    Given T-2034 has the status Resolved, the assignee "Raj Patel" and its reopen period has not ended
    When "Leo Marsh" reopens T-2034 in the portal
    Then T-2034 shall have the status In progress

  @AC-105-2
  Scenario: TS-105-2-1 Support contact reopens an unassigned ticket
    Given T-2035 has the status Resolved, no assignee and its reopen period has not ended
    When "Eva Stone" reopens T-2035 in the portal
    Then T-2035 shall have the status New

  @AC-105-3
  Scenario: TS-105-3-1 Email reply reopens
    Given T-2036 of "Leo Marsh" has the status Resolved, the assignee "Raj Patel" and its reopen period has not ended
    When "Leo Marsh" sends an email with "[T-2036]" in its subject line
    Then T-2036 shall have the status In progress

  @AC-105-4
  Scenario: TS-105-4-1 Colleague cannot reopen
    Given T-2034 has the status Resolved and its reopen period has not ended
    When "Pia Holm" tries to reopen T-2034
    Then T-2034 shall still have the status Resolved

  @AC-106-1
  Scenario: TS-106-1-1 Closed after the reopen period
    Given T-2037 became Resolved on Monday 1 March 2027 at 11:00 Europe/Berlin
    And its reopen period is 5 business days
    When Monday 8 March 2027 at 11:00 Europe/Berlin comes
    Then T-2037 shall have the status Closed

  @AC-106-2
  Scenario: TS-106-2-1 Reopened ticket not closed
    Given T-2037 became Resolved on Monday 1 March 2027 at 11:00 Europe/Berlin
    And T-2037 was reopened on Friday 5 March 2027
    When Monday 8 March 2027 at 11:00 Europe/Berlin comes
    Then T-2037 shall not be a closed ticket

  @AC-107-1
  Scenario: TS-107-1-1 Closing email after waiting
    Given T-2027 of "Leo Marsh" is Waiting for customer
    When its waiting period ends
    Then the Helpdesk shall send "Leo Marsh" an email that T-2027 is closed

  @AC-107-2
  Scenario: TS-107-2-1 Closing email after the reopen period
    Given T-2037 of "Leo Marsh" is Resolved
    When its reopen period ends
    Then the Helpdesk shall send "Leo Marsh" an email that T-2037 is closed

  @AC-108-1
  Scenario: TS-108-1-1 No messages on a closed ticket
    Given T-2038 is a closed ticket for "Ledger"
    When "Ann Lee" tries to add an internal note to T-2038
    Then the Helpdesk shall not add it

  @AC-108-2
  Scenario: TS-108-2-1 No changes to a closed ticket
    Given T-2038 is a closed ticket
    When "Ann Lee" tries to change the priority of T-2038
    Then the Helpdesk shall not make the change

  @AC-108-3
  Scenario: TS-108-3-1 Closed ticket can be read
    Given T-2038 is a closed ticket
    When "Mia Berg" opens T-2038
    Then the Helpdesk shall show T-2038 with its ticket history

  @AC-109-1
  Scenario: TS-109-1-1 Three business days in one week
    Given a period of 3 business days in "Berlin Office" starts on Monday 1 March 2027 at 15:00
    When the Helpdesk counts the period
    Then the period shall end on Thursday 4 March 2027 at 15:00

  @AC-109-2
  Scenario: TS-109-2-1 Period over a weekend
    Given a period of 3 business days in "Berlin Office" starts on Thursday 4 March 2027 at 15:00
    When the Helpdesk counts the period
    Then the period shall end on Tuesday 9 March 2027 at 15:00

  @AC-109-3
  Scenario: TS-109-3-1 Period over a holiday
    Given Wednesday 3 March 2027 is a holiday of "Berlin Office"
    And a period of 1 business day in "Berlin Office" starts on Tuesday 2 March 2027 at 10:00
    When the Helpdesk counts the period
    Then the period shall end on Thursday 4 March 2027 at 10:00
    And the period shall not end on Wednesday 3 March 2027

  @AC-110-1
  Scenario: TS-110-1-1 Uncovered ticket uses the default calendar
    Given the default business calendar is "Head Office"
    And T-2039 is an accepted uncovered ticket
    When T-2039 becomes Waiting for customer
    Then the Helpdesk shall count its reminder period and waiting period in "Head Office"

  @AC-110-2
  Scenario: TS-110-2-1 Covered ticket uses its own calendar
    Given the default business calendar is "Head Office"
    And T-2040 has the covering contract "Acme Gold" and keeps "Berlin Office"
    When T-2040 becomes Waiting for customer
    Then the Helpdesk shall count its periods in "Berlin Office"

  @AC-111-1
  Scenario: TS-111-1-1 Administrator sets the reopen period
    Given an administrator is signed in
    When the administrator sets the reopen period to 10 business days
    Then the Helpdesk shall save the reopen period

  @AC-111-2
  Scenario: TS-111-2-1 Team lead cannot change a period
    Given "Ann Lee" holds only the agent role
    When "Ann Lee" tries to change the waiting period
    Then the Helpdesk shall not make the change

  @AC-112-1
  Scenario: TS-112-1-1 Reminder one day before closing
    Given the waiting period is 5 business days
    When an administrator sets the reminder period to 4 business days
    Then the Helpdesk shall save the reminder period

  @AC-112-2
  Scenario: TS-112-2-1 Reminder as long as the waiting period
    Given the waiting period is 5 business days
    When an administrator sets the reminder period to 5 business days
    Then the Helpdesk shall not save the reminder period

  @AC-113-1
  Scenario: TS-113-1-1 Running wait keeps its period
    Given T-2041 is Waiting for customer with a waiting period of 5 business days
    When an administrator changes the waiting period to 3 business days
    Then the Helpdesk shall still count 5 business days for T-2041

  @AC-113-2
  Scenario: TS-113-2-1 New resolution takes the new period
    Given an administrator has changed the reopen period to 10 business days
    When T-2042 becomes Resolved
    Then the Helpdesk shall count a reopen period of 10 business days for T-2042

  @AC-114-1
  Scenario: TS-114-1-1 Assignee raises the priority
    Given "Raj Patel" is the assignee of T-2043 with the priority Normal
    When "Raj Patel" changes the priority of T-2043 to High with the reason "Production stopped"
    Then T-2043 shall have the priority High

  @AC-114-2
  Scenario: TS-114-2-1 Priority change without a reason
    Given T-2043 is in the team queue of "Billing Team" with the priority Normal
    When "Ann Lee" tries to change the priority of T-2043 to Low without a reason
    Then T-2043 shall still have the priority Normal

  @AC-114-3
  Scenario: TS-114-3-1 Customer cannot change the priority
    Given "Leo Marsh" is the requester of T-2043 with the priority Normal
    When "Leo Marsh" tries to change the priority of T-2043 to Critical
    Then T-2043 shall still have the priority Normal

  @AC-115-1
  Scenario: TS-115-1-1 Priority change emailed
    Given "Leo Marsh" is the requester of T-2043 with the priority Normal
    When "Raj Patel" changes the priority of T-2043 to High with the reason "Production stopped"
    Then the Helpdesk shall send "Leo Marsh" an email with Normal, High and "Production stopped"

  @AC-116-1
  Scenario: TS-116-1-1 Assignee corrects the product
    Given "Raj Patel" is the assignee of T-2044 for "Ledger"
    When "Raj Patel" changes the product of T-2044 to "Payroll" with the reason "Wrong module chosen"
    Then T-2044 shall have the product "Payroll"

  @AC-116-2
  Scenario: TS-116-2-1 Product change without a reason
    Given T-2044 is in the team queue of "Billing Team" for "Ledger"
    When "Ann Lee" tries to change the product of T-2044 to "Payroll" without a reason
    Then T-2044 shall still have the product "Ledger"

  @AC-117-1
  Scenario: TS-117-1-1 Ticket moves to another team
    Given "Raj Patel" is the assignee of T-2045 for "Ledger"
    When "Raj Patel" changes the product of T-2045 to "Field App" with a reason
    Then T-2045 shall be an unassigned ticket in the team queue of "Mobile Team"

  @AC-117-2
  Scenario: TS-117-2-1 Ticket stays in the team
    Given "Raj Patel" is the assignee of T-2046 for "Ledger"
    When "Raj Patel" changes the product of T-2046 to "Payroll" with a reason
    Then "Raj Patel" shall still be the assignee of T-2046

  @AC-118-1
  Scenario: TS-118-1-1 Reassignment recorded
    Given "Raj Patel" is the assignee of T-2047
    When "Ann Lee" reassigns T-2047 to "Tom Hale" on 2 March 2027 at 09:30
    Then the ticket history of T-2047 shall show the reassignment by "Ann Lee" on 2 March 2027 at 09:30

  @AC-118-2
  Scenario: TS-118-2-1 Reason recorded
    Given "Raj Patel" is the assignee of T-2043
    When "Raj Patel" changes the priority of T-2043 with the reason "Production stopped"
    Then the ticket history of T-2043 shall show the reason "Production stopped"

  @AC-118-3
  Scenario: TS-118-3-1 History cannot be altered
    Given the ticket history of T-2047 has an entry for the reassignment
    When "Ann Lee" tries to remove that entry
    Then the Helpdesk shall not change the ticket history

  @AC-119-1
  Scenario: TS-119-1-1 Team lead told of an uncovered ticket
    Given no contract of "Acme Logistics" covers "Field App"
    When "Leo Marsh" raises a ticket for "Field App" in the portal
    Then the Helpdesk shall send "Ola Kim" a staff notice naming the ticket

  @AC-119-2
  Scenario: TS-119-2-1 No notice for a covered ticket
    Given "Acme Gold" covers "Ledger"
    When "Leo Marsh" raises a ticket for "Ledger" in the portal
    Then the Helpdesk shall not send a staff notice about an uncovered ticket

  @AC-120-1
  Scenario: TS-120-1-1 Undecided ticket cannot be assigned
    Given T-2048 is an uncovered ticket without an uncovered ticket decision in the team queue of "Mobile Team"
    When "Ola Kim" tries to assign T-2048
    Then T-2048 shall have no assignee

  @AC-120-1
  Scenario: TS-120-1-2 Undecided ticket cannot be taken
    Given T-2048 is an uncovered ticket without an uncovered ticket decision in the team queue of "Mobile Team"
    When a team member of "Mobile Team" tries to take T-2048
    Then T-2048 shall have no assignee

  @AC-120-2
  Scenario: TS-120-2-1 Accepted ticket can be assigned
    Given "Ola Kim" has accepted the uncovered ticket T-2048
    When "Ola Kim" assigns T-2048 to a team member of "Mobile Team"
    Then T-2048 shall have that assignee

  @AC-120-3
  Scenario: TS-120-3-1 Assignee kept when a ticket becomes uncovered
    Given "Raj Patel" is the assignee of T-2049 for "Ledger"
    And "Billing Team" also owns the product "Reports", which no contract of "Acme Logistics" covers
    When "Raj Patel" changes the product of T-2049 to "Reports" with a reason
    Then "Raj Patel" shall still be the assignee of T-2049

  @AC-121-1
  Scenario: TS-121-1-1 Uncovered ticket declined
    Given T-2050 is an uncovered ticket in the team queue of "Mobile Team"
    When "Ola Kim" declines T-2050 with the reason "Your contract for this product ended in May"
    Then T-2050 shall have the status Closed

  @AC-121-2
  Scenario: TS-121-2-1 Declining needs a reason
    Given T-2050 is an uncovered ticket in the team queue of "Mobile Team"
    When "Ola Kim" tries to decline T-2050 without a reason
    Then T-2050 shall not be a closed ticket

  @AC-121-3
  Scenario: TS-121-3-1 Only the team lead decides
    Given T-2050 is an uncovered ticket in the team queue of "Mobile Team"
    When "Ann Lee" tries to accept T-2050
    Then T-2050 shall have no uncovered ticket decision

  @AC-122-1
  Scenario: TS-122-1-1 Assignee told of a customer reply
    Given "Raj Patel" is the assignee of T-2051
    When a customer reply of "Leo Marsh" is added to T-2051
    Then the Helpdesk shall send "Raj Patel" a staff notice naming T-2051

  @AC-122-2
  Scenario: TS-122-2-1 Team lead told of a reopened unassigned ticket
    Given T-2052 in the team queue of "Billing Team" is Resolved and has no assignee
    When "Leo Marsh" reopens T-2052
    Then the Helpdesk shall send "Ann Lee" a staff notice naming T-2052

  @AC-122-3
  Scenario: TS-122-3-1 Team lead not told when there is an assignee
    Given "Raj Patel" is the assignee of T-2051
    When a customer reply of "Leo Marsh" is added to T-2051
    Then the Helpdesk shall not send "Ann Lee" a staff notice about it

  @AC-123-1
  Scenario: TS-123-1-1 No email to a deactivated requester
    Given "Tim Roe" is a deactivated customer user and the requester of the open ticket T-2053
    When an agent reply is added to T-2053
    Then the Helpdesk shall not send the agent reply by email to "Tim Roe"

  @AC-123-2
  Scenario: TS-123-2-1 Email to an active requester
    Given "Leo Marsh" is an active customer user and the requester of T-2037
    When T-2037 is closed
    Then the Helpdesk shall send "Leo Marsh" the closing email

  @AC-124-1
  Scenario: TS-124-1-1 Note hidden from the customer
    Given "Leo Marsh" is the requester of T-2018
    When "Tom Hale" adds an internal note to T-2018
    Then the Helpdesk shall not show the internal note to "Leo Marsh" or "Eva Stone" in the portal
    And the Helpdesk shall not send the internal note by email to any customer user

  @AC-124-2
  Scenario: TS-124-2-1 Note shown to staff
    Given T-2018 has an internal note
    When "Mia Berg" opens T-2018
    Then the Helpdesk shall show the internal note

  @AC-125-1
  Scenario: TS-125-1-1 Period of 1 business day
    Given an administrator is signed in
    When the administrator sets the reopen period to 1 business day
    Then the Helpdesk shall save the reopen period

  @AC-125-2
  Scenario: TS-125-2-1 Period of 0 business days
    Given an administrator is signed in
    When the administrator sets the waiting period to 0 business days
    Then the Helpdesk shall not save the period

  @AC-125-3
  Scenario: TS-125-3-1 Period of 2.5 business days
    Given an administrator is signed in
    When the administrator sets the reminder period to 2.5 business days
    Then the Helpdesk shall not save the period

  @AC-126-1
  Scenario: TS-126-1-1 Initial periods
    Given no administrator has set the periods
    When the Helpdesk counts the periods of a ticket
    Then the Helpdesk shall use a waiting period of 5, a reminder period of 3 and a reopen period of 5 business days

  @AC-127-1
  Scenario: TS-127-1-1 New team lead told
    Given "Raj Patel" is the assignee of T-2045 for "Ledger"
    When "Raj Patel" changes the product of T-2045 to "Field App" with a reason
    Then the Helpdesk shall send "Ola Kim" a staff notice naming T-2045

  @AC-127-2
  Scenario: TS-127-2-1 No notice within the team
    Given "Raj Patel" is the assignee of T-2046 for "Ledger"
    When "Raj Patel" changes the product of T-2046 to "Payroll" with a reason
    Then the Helpdesk shall not send a staff notice about the change

  @AC-128-1
  Scenario: TS-128-1-1 Reason emailed
    Given "Leo Marsh" is the requester of the uncovered ticket T-2050
    When "Ola Kim" declines T-2050 with the reason "Your contract for this product ended in May"
    Then the Helpdesk shall send "Leo Marsh" an email with "Your contract for this product ended in May"
