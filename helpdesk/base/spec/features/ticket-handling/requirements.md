---
feature: ticket-handling
requirements: [REQ-085, REQ-086, REQ-087, REQ-088, REQ-089, REQ-090, REQ-091, REQ-092, REQ-093, REQ-094, REQ-095, REQ-096, REQ-097, REQ-098, REQ-099, REQ-100, REQ-101, REQ-102, REQ-103, REQ-104, REQ-105, REQ-106, REQ-107, REQ-108, REQ-109, REQ-110, REQ-111, REQ-112, REQ-113, REQ-114, REQ-115, REQ-116, REQ-117, REQ-118, REQ-119, REQ-120, REQ-121, REQ-122, REQ-123, REQ-124, REQ-125, REQ-126, REQ-127, REQ-128]
depends_on_features: [support-organization, customer-accounts, support-contracts, ticket-intake]
---

# Ticket handling

Ticket handling is the work on a ticket from its creation to its closing. Team leads assign tickets in their team queue and agents take unassigned ones; the assignee and the team lead answer the customer, ask for information, change the priority or product and resolve the ticket, while the whole team can add internal notes. A ticket that waits too long for the customer is closed, and a Resolved ticket is closed when its reopen period ends. Uncovered tickets wait for a team lead's decision.

### REQ-085: Ticket statuses

**Statement:** The Helpdesk shall give every ticket exactly one of the statuses New, In progress, Waiting for customer, Resolved and Closed.
**Rationale:** Everyone sees at a glance where a ticket stands.
**Depends on:** none

#### Acceptance criteria

- **AC-085-1:** WHEN anyone looks at a ticket THEN the Helpdesk SHALL show exactly one of the statuses New, In progress, Waiting for customer, Resolved and Closed

### REQ-086: New ticket

**Statement:** When the Helpdesk creates a ticket, the Helpdesk shall give it the status New.
**Rationale:** A ticket starts without an assignee.
**Depends on:** REQ-059, REQ-066, REQ-085

#### Acceptance criteria

- **AC-086-1:** WHEN the Helpdesk creates a ticket from the portal or from an email THEN the Helpdesk SHALL give it the status New AND no assignee

### REQ-087: Assignment by the team lead

**Statement:** The Helpdesk shall allow the team lead of a ticket's team to assign or reassign an open ticket to an agent.
**Rationale:** The team lead shares the team's work out.
**Depends on:** REQ-014

#### Acceptance criteria

- **AC-087-1:** WHEN the team lead of a ticket's team assigns an unassigned ticket to a team member THEN the Helpdesk SHALL make that team member its assignee
- **AC-087-2:** WHEN the team lead of a ticket's team reassigns a ticket from one team member to another THEN the Helpdesk SHALL make the other team member its assignee
- **AC-087-3:** WHEN an agent who is not the team lead of a ticket's team tries to assign the ticket to someone else THEN the Helpdesk SHALL NOT change its assignee

### REQ-088: Taking an unassigned ticket

**Statement:** The Helpdesk shall allow a team member to take an unassigned ticket from the team queue of the team member's team.
**Rationale:** Agents do not have to wait for the team lead when they have time.
**Depends on:** REQ-012

#### Acceptance criteria

- **AC-088-1:** WHEN a team member takes an unassigned ticket from the team queue THEN the Helpdesk SHALL make that team member its assignee
- **AC-088-2:** WHEN a team member tries to take a ticket that already has an assignee THEN the Helpdesk SHALL NOT change its assignee
- **AC-088-3:** WHEN an agent tries to take an unassigned ticket from the team queue of a team the agent does not belong to THEN the Helpdesk SHALL NOT make the agent its assignee

### REQ-089: Assignee is an active team member

**Statement:** The Helpdesk shall allow only an active staff user who is a team member of a ticket's team to become its assignee.
**Rationale:** A ticket is worked by the team that supports its product, and never by someone who can no longer sign in.
**Depends on:** REQ-007, REQ-012

#### Acceptance criteria

- **AC-089-1:** WHEN a team lead tries to assign a ticket to an agent who is not a team member of the ticket's team THEN the Helpdesk SHALL NOT make the agent its assignee
- **AC-089-2:** WHEN a team lead tries to assign a ticket to a deactivated staff user THEN the Helpdesk SHALL NOT make the staff user its assignee
- **AC-089-3:** WHEN a ticket is in the triage queue THEN the Helpdesk SHALL NOT allow it to be assigned

### REQ-090: Assignment starts the work

**Statement:** When a ticket with the status New gets an assignee, the Helpdesk shall give it the status In progress.
**Rationale:** The status shows that someone is working on the ticket.
**Depends on:** REQ-087, REQ-088

#### Acceptance criteria

- **AC-090-1:** WHEN a ticket with the status New gets an assignee THEN the Helpdesk SHALL give it the status In progress
- **AC-090-2:** WHEN a ticket with the status Waiting for customer is reassigned THEN the Helpdesk SHALL NOT change its status

### REQ-091: Ticket that loses its assignee

**Statement:** When a ticket with the status In progress becomes an unassigned ticket, the Helpdesk shall give it the status New.
**Rationale:** The status shows that nobody is working on the ticket any more, while a wait for the customer or a resolution still stands.
**Depends on:** REQ-008, REQ-016, REQ-017

#### Acceptance criteria

- **AC-091-1:** WHEN a ticket with the status In progress becomes an unassigned ticket THEN the Helpdesk SHALL give it the status New
- **AC-091-2:** WHEN a ticket with the status Waiting for customer becomes an unassigned ticket THEN the Helpdesk SHALL keep the status Waiting for customer
- **AC-091-3:** WHEN a ticket with the status Resolved becomes an unassigned ticket THEN the Helpdesk SHALL keep the status Resolved

### REQ-092: Assignee told of an assignment

**Statement:** When a staff user assigns a ticket to another agent, the Helpdesk shall send a staff notice to the new assignee.
**Rationale:** The agent learns of new work without watching the team queue.
**Depends on:** REQ-021, REQ-087

#### Acceptance criteria

- **AC-092-1:** WHEN a team lead assigns a ticket to an agent THEN the Helpdesk SHALL send the agent a staff notice naming the ticket
- **AC-092-2:** WHEN an agent takes a ticket THEN the Helpdesk SHALL NOT send that agent a staff notice about the assignment

### REQ-093: Agent replies by assignee and team lead only

**Statement:** The Helpdesk shall allow only the assignee and the team lead of a ticket's team to send an agent reply on an open ticket.
**Rationale:** The customer hears from one responsible person, backed by the team lead.
**Depends on:** REQ-087

#### Acceptance criteria

- **AC-093-1:** WHEN the assignee of an open ticket sends an agent reply THEN the Helpdesk SHALL add it to the ticket
- **AC-093-2:** WHEN the team lead of the ticket's team sends an agent reply on an unassigned ticket THEN the Helpdesk SHALL add it to the ticket
- **AC-093-3:** WHEN a team member who is neither the assignee nor the team lead tries to send an agent reply THEN the Helpdesk SHALL NOT add it to the ticket

### REQ-094: Agent reply emailed

**Statement:** When an agent reply is added to a ticket, the Helpdesk shall send it by email to the requester.
**Rationale:** The requester reads and answers agent replies from their mailbox.
**Depends on:** REQ-075, REQ-093

#### Acceptance criteria

- **AC-094-1:** WHEN an agent reply with the text "Please send the log file" is added to T-1234 THEN the Helpdesk SHALL send an email with that text and "[T-1234]" in its subject line to the requester
- **AC-094-2:** WHEN an agent reply is added to a ticket THEN the Helpdesk SHALL NOT send it by email to the support contacts of the ticket's customer

### REQ-095: Internal notes

**Statement:** The Helpdesk shall allow every team member of a ticket's team to add an internal note to an open ticket.
**Rationale:** Agents share findings and ask colleagues for help on a ticket.
**Depends on:** REQ-012

#### Acceptance criteria

- **AC-095-1:** WHEN a team member of the ticket's team who is not its assignee adds an internal note THEN the Helpdesk SHALL add it to the ticket
- **AC-095-2:** WHEN an agent who is not a team member of the ticket's team tries to add an internal note THEN the Helpdesk SHALL NOT add it

### REQ-096: Tickets agents see

**Statement:** The Helpdesk shall show an agent only the tickets in the team queues of the agent's teams and, for a team lead, the triage queue.
**Rationale:** Agents see the work of their teams without being flooded by others'.
**Depends on:** REQ-012, REQ-068

#### Acceptance criteria

- **AC-096-1:** WHEN an agent opens the tickets THEN the Helpdesk SHALL show the tickets in the team queues of the agent's teams
- **AC-096-2:** WHEN a team lead opens the tickets THEN the Helpdesk SHALL also show the triage queue
- **AC-096-3:** WHEN an agent who is not a team lead opens the tickets THEN the Helpdesk SHALL NOT show the triage queue or the tickets of teams the agent does not belong to

### REQ-097: Managers read every ticket

**Statement:** The Helpdesk shall allow managers to read every ticket without changing it.
**Rationale:** Managers oversee support across all teams but do not work tickets.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-097-1:** WHEN a manager opens a ticket of any team or of the triage queue THEN the Helpdesk SHALL show the ticket with its ticket history
- **AC-097-2:** WHEN a staff user who holds only the manager role tries to reply, add an internal note, assign or change a ticket THEN the Helpdesk SHALL NOT make the change

### REQ-098: Waiting for the customer

**Statement:** The Helpdesk shall allow the assignee or the team lead of a ticket's team to give a ticket with the status In progress the status Waiting for customer.
**Rationale:** The company marks when the next step is the customer's.
**Depends on:** REQ-090

#### Acceptance criteria

- **AC-098-1:** WHEN the assignee of a ticket with the status In progress sets it to Waiting for customer THEN the Helpdesk SHALL give it the status Waiting for customer
- **AC-098-2:** WHEN anyone tries to set a ticket with the status New to Waiting for customer THEN the Helpdesk SHALL NOT change its status

### REQ-099: Customer reply ends the wait

**Statement:** When a customer reply is added to a ticket with the status Waiting for customer, the Helpdesk shall give the ticket the status In progress if it has an assignee and New if it has none.
**Rationale:** The customer has answered, so the next step is the company's again.
**Depends on:** REQ-076, REQ-078, REQ-098

#### Acceptance criteria

- **AC-099-1:** WHEN a customer reply is added to a ticket with the status Waiting for customer that has an assignee THEN the Helpdesk SHALL give it the status In progress
- **AC-099-2:** WHEN a customer reply is added to a ticket with the status Waiting for customer that has no assignee THEN the Helpdesk SHALL give it the status New
- **AC-099-3:** WHEN an agent reply is added to a ticket with the status Waiting for customer THEN the Helpdesk SHALL NOT change its status

### REQ-100: Waiting reminder

**Statement:** When a ticket has had the status Waiting for customer for its reminder period, the Helpdesk shall send a waiting reminder to its requester.
**Rationale:** The customer gets a chance to answer before the ticket is closed.
**Depends on:** REQ-098, REQ-109, REQ-111

#### Acceptance criteria

- **AC-100-1:** WHEN a ticket became Waiting for customer on Monday at 15:00 AND its reminder period is 3 business days AND Tuesday to Thursday are business days THEN the Helpdesk SHALL send the waiting reminder on Thursday at 15:00
- **AC-100-2:** WHEN a ticket became Waiting for customer on Monday at 15:00 AND a customer reply arrives on Wednesday THEN the Helpdesk SHALL NOT send the waiting reminder on Thursday at 15:00
- **AC-100-3:** WHEN a ticket became Waiting for customer AND its reminder period has not yet passed THEN the Helpdesk SHALL NOT send a waiting reminder

### REQ-101: Closing after the waiting period

**Statement:** When a ticket has had the status Waiting for customer for its waiting period, the Helpdesk shall give it the status Closed.
**Rationale:** A request the customer no longer follows up is not kept open for ever.
**Depends on:** REQ-098, REQ-109, REQ-111

#### Acceptance criteria

- **AC-101-1:** WHEN a ticket became Waiting for customer on Monday at 15:00 AND its waiting period is 5 business days AND Tuesday to Friday and the next Monday are business days THEN the Helpdesk SHALL give it the status Closed on the next Monday at 15:00
- **AC-101-2:** WHEN a ticket became Waiting for customer on Monday at 15:00 AND a customer reply arrived before the next Monday at 15:00 THEN the Helpdesk SHALL NOT close the ticket on the next Monday at 15:00
- **AC-101-3:** WHEN a ticket became Waiting for customer AND then In progress AND then Waiting for customer again THEN the Helpdesk SHALL count its waiting period from the last time it became Waiting for customer

### REQ-102: Resolution by staff

**Statement:** The Helpdesk shall allow the assignee or the team lead of a ticket's team to give a ticket with the status New, In progress or Waiting for customer the status Resolved.
**Rationale:** The company marks when it has solved the customer's problem.
**Depends on:** REQ-085, REQ-087

#### Acceptance criteria

- **AC-102-1:** WHEN the assignee of a ticket with the status In progress resolves it THEN the Helpdesk SHALL give it the status Resolved
- **AC-102-2:** WHEN the team lead of the ticket's team resolves a ticket with the status New THEN the Helpdesk SHALL give it the status Resolved
- **AC-102-3:** WHEN a team member who is neither the assignee nor the team lead tries to resolve a ticket THEN the Helpdesk SHALL NOT change its status

### REQ-103: Resolution by the customer

**Statement:** The Helpdesk shall allow the requester or a support contact of the ticket's customer to give a ticket with the status New, In progress or Waiting for customer the status Resolved in the portal.
**Rationale:** A customer who has solved the problem in another way ends the ticket without waiting for the company.
**Depends on:** REQ-025, REQ-085

#### Acceptance criteria

- **AC-103-1:** WHEN the requester marks a ticket with the status In progress as resolved in the portal THEN the Helpdesk SHALL give it the status Resolved
- **AC-103-2:** WHEN a support contact of the ticket's customer marks a ticket with the status Waiting for customer as resolved in the portal THEN the Helpdesk SHALL give it the status Resolved
- **AC-103-3:** WHEN a customer user who is neither the requester nor a support contact tries to mark a ticket as resolved THEN the Helpdesk SHALL NOT change its status

### REQ-104: Resolution email

**Statement:** When a ticket becomes Resolved, the Helpdesk shall send its requester an email that states until when the ticket can be reopened and links to the ticket in the portal.
**Rationale:** The requester knows the problem is considered solved and how long it can still be reopened.
**Depends on:** REQ-102, REQ-103, REQ-109

#### Acceptance criteria

- **AC-104-1:** WHEN a ticket becomes Resolved on Monday at 11:00 AND its reopen period is 5 business days AND Tuesday to Friday and the next Monday are business days THEN the Helpdesk SHALL send the requester an email stating that the ticket can be reopened until the next Monday at 11:00 AND linking to the ticket in the portal

### REQ-105: Reopening a resolved ticket

**Statement:** When the requester or a support contact of the ticket's customer reopens a Resolved ticket within its reopen period, in the portal or by adding a customer reply, the Helpdesk shall give the ticket the status In progress if it has an assignee and New if it has none.
**Rationale:** If the solution did not work, the same ticket is taken up again by whoever worked on it.
**Depends on:** REQ-025, REQ-102, REQ-103, REQ-109

#### Acceptance criteria

- **AC-105-1:** WHEN the requester reopens a Resolved ticket in the portal within its reopen period AND the ticket has an assignee THEN the Helpdesk SHALL give it the status In progress
- **AC-105-2:** WHEN a support contact of the ticket's customer reopens a Resolved ticket that has no assignee within its reopen period THEN the Helpdesk SHALL give it the status New
- **AC-105-3:** WHEN a customer reply is added to a Resolved ticket within its reopen period THEN the Helpdesk SHALL reopen the ticket
- **AC-105-4:** WHEN a customer user who is neither the requester nor a support contact tries to reopen a Resolved ticket THEN the Helpdesk SHALL NOT reopen it

### REQ-106: Closing after the reopen period

**Statement:** When a ticket has had the status Resolved for its reopen period, the Helpdesk shall give it the status Closed.
**Rationale:** After the reopen period the matter is finished; a new problem needs a new ticket.
**Depends on:** REQ-102, REQ-103, REQ-109, REQ-111

#### Acceptance criteria

- **AC-106-1:** WHEN a ticket became Resolved on Monday at 11:00 AND its reopen period is 5 business days AND Tuesday to Friday and the next Monday are business days THEN the Helpdesk SHALL give it the status Closed on the next Monday at 11:00
- **AC-106-2:** WHEN a ticket became Resolved on Monday at 11:00 AND it was reopened on Friday THEN the Helpdesk SHALL NOT close it on the next Monday at 11:00

### REQ-107: Closing email

**Statement:** When a ticket becomes Closed, the Helpdesk shall send its requester an email that the ticket is closed.
**Rationale:** The requester knows that a further message about the problem needs a new ticket.
**Depends on:** REQ-101, REQ-106, REQ-121

#### Acceptance criteria

- **AC-107-1:** WHEN a ticket is closed at the end of its waiting period THEN the Helpdesk SHALL send its requester an email that the ticket is closed
- **AC-107-2:** WHEN a ticket is closed at the end of its reopen period THEN the Helpdesk SHALL send its requester an email that the ticket is closed

### REQ-108: Closed tickets do not change

**Statement:** The Helpdesk shall not allow any change to a closed ticket.
**Rationale:** A closed ticket is the final record of what happened.
**Depends on:** REQ-085

#### Acceptance criteria

- **AC-108-1:** WHEN anyone tries to add an agent reply, a customer reply or an internal note to a closed ticket THEN the Helpdesk SHALL NOT add it
- **AC-108-2:** WHEN anyone tries to change the status, assignee, priority or product of a closed ticket THEN the Helpdesk SHALL NOT make the change
- **AC-108-3:** WHEN a staff user opens a closed ticket they may see THEN the Helpdesk SHALL show it with its ticket history

### REQ-109: Counting business days

**Statement:** The Helpdesk shall count a period of N business days from a moment as ending at the same time of day on the Nth business day after the day of that moment, in the time zone of the ticket's business calendar.
**Rationale:** Waiting and reopen periods follow the customer's working days, not the weekend or holidays.
**Depends on:** REQ-051, REQ-054, REQ-110

#### Acceptance criteria

- **AC-109-1:** WHEN a period of 3 business days starts on Monday at 15:00 AND Tuesday to Thursday are business days THEN the Helpdesk SHALL end it on Thursday at 15:00
- **AC-109-2:** WHEN a period of 3 business days starts on Thursday at 15:00 AND Saturday and Sunday are not business days THEN the Helpdesk SHALL end it on the next Tuesday at 15:00
- **AC-109-3:** WHEN a period of 1 business day starts on Tuesday at 10:00 AND Wednesday is a holiday of the ticket's business calendar THEN the Helpdesk SHALL end it on Thursday at 10:00 AND SHALL NOT end it on Wednesday

### REQ-110: Default business calendar

**Statement:** Where a ticket has no covering contract, the Helpdesk shall count its periods in the default business calendar.
**Rationale:** Uncovered tickets and tickets in the triage queue are also reminded and closed on working days.
**Depends on:** REQ-049, REQ-055

#### Acceptance criteria

- **AC-110-1:** WHEN an uncovered ticket becomes Waiting for customer THEN the Helpdesk SHALL count its reminder period and waiting period in the default business calendar
- **AC-110-2:** WHEN a ticket with a covering contract becomes Waiting for customer THEN the Helpdesk SHALL count its periods in the business calendar it keeps from its covering contract

### REQ-111: Period settings

**Statement:** The Helpdesk shall allow only administrators to set the waiting period, the reminder period, the reopen period and the default business calendar.
**Rationale:** The company tunes how long it waits for customers and how long they may reopen tickets.
**Depends on:** REQ-001, REQ-049

#### Acceptance criteria

- **AC-111-1:** WHEN an administrator sets the reopen period to 10 business days THEN the Helpdesk SHALL save the reopen period
- **AC-111-2:** WHEN a staff user who is not an administrator tries to change a period or the default business calendar THEN the Helpdesk SHALL NOT make the change

### REQ-112: Reminder before closing

**Statement:** If an administrator sets a reminder period that is not shorter than the waiting period, then the Helpdesk shall refuse the setting.
**Rationale:** The reminder must reach the customer before the ticket is closed.
**Depends on:** REQ-111

#### Acceptance criteria

- **AC-112-1:** WHEN the waiting period is 5 business days AND an administrator sets the reminder period to 4 business days THEN the Helpdesk SHALL save the reminder period
- **AC-112-2:** WHEN the waiting period is 5 business days AND an administrator sets the reminder period to 5 business days THEN the Helpdesk SHALL NOT save the reminder period

### REQ-113: Periods fixed when they start

**Statement:** The Helpdesk shall keep for a ticket the waiting, reminder and reopen periods that applied when the ticket last became Waiting for customer or Resolved.
**Rationale:** A customer is not surprised by a closing earlier than announced.
**Depends on:** REQ-111

#### Acceptance criteria

- **AC-113-1:** WHEN a ticket is Waiting for customer with a waiting period of 5 business days AND an administrator changes the waiting period to 3 business days THEN the Helpdesk SHALL keep counting 5 business days for that ticket
- **AC-113-2:** WHEN an administrator has changed the reopen period to 10 business days AND a ticket then becomes Resolved THEN the Helpdesk SHALL count a reopen period of 10 business days for that ticket

### REQ-114: Priority changed by staff

**Statement:** The Helpdesk shall allow the assignee or the team lead of a ticket's team to change the priority of an open ticket only together with a reason.
**Rationale:** Staff correct a priority that does not fit the problem, and everyone can see why.
**Depends on:** REQ-039, REQ-087

#### Acceptance criteria

- **AC-114-1:** WHEN the assignee changes the priority of an open ticket from Normal to High with the reason "Production stopped" THEN the Helpdesk SHALL give the ticket the priority High
- **AC-114-2:** WHEN the team lead tries to change the priority of a ticket without a reason THEN the Helpdesk SHALL NOT change the priority
- **AC-114-3:** WHEN a customer user tries to change the priority of a ticket after it was created THEN the Helpdesk SHALL NOT change the priority

### REQ-115: Priority change emailed

**Statement:** When staff change the priority of a ticket, the Helpdesk shall send its requester an email with the earlier priority, the new priority and the reason.
**Rationale:** The customer learns that, and why, the ticket will be handled with another urgency.
**Depends on:** REQ-114

#### Acceptance criteria

- **AC-115-1:** WHEN the assignee changes the priority of a ticket from Normal to High with the reason "Production stopped" THEN the Helpdesk SHALL send the requester an email with Normal, High and "Production stopped"

### REQ-116: Product changed by staff

**Statement:** The Helpdesk shall allow the assignee or the team lead of a ticket's team to change the product of an open ticket only together with a reason.
**Rationale:** A wrong product chosen by the customer sends the ticket to the wrong team and contract.
**Depends on:** REQ-020, REQ-052, REQ-087

#### Acceptance criteria

- **AC-116-1:** WHEN the assignee changes the product of an open ticket with a reason THEN the Helpdesk SHALL give the ticket the new product
- **AC-116-2:** WHEN the team lead tries to change the product of a ticket without a reason THEN the Helpdesk SHALL NOT change the product

### REQ-117: Product of another team

**Statement:** When the product of a ticket is changed to a product of a product line that another team owns, the Helpdesk shall make the ticket an unassigned ticket.
**Rationale:** The ticket moves to the team queue of the team that supports the new product, whose team lead assigns it.
**Depends on:** REQ-011, REQ-116

#### Acceptance criteria

- **AC-117-1:** WHEN the assignee changes the product of a ticket to a product owned by another team THEN the Helpdesk SHALL make the ticket an unassigned ticket in the team queue of the other team
- **AC-117-2:** WHEN the assignee changes the product of a ticket to another product of a product line that the same team owns THEN the Helpdesk SHALL NOT change the assignee

### REQ-118: Ticket history

**Statement:** The Helpdesk shall record in the ticket history every agent reply, customer reply, internal note, change of status, assignee, priority or product, and uncovered ticket decision, with who made it, when, and any reason given.
**Rationale:** Anyone working on or overseeing a ticket can see what happened and why.
**Depends on:** none

#### Acceptance criteria

- **AC-118-1:** WHEN the team lead reassigns a ticket from "Raj Patel" to "Ann Lee" THEN the Helpdesk SHALL record in the ticket history the change, the team lead and the moment
- **AC-118-2:** WHEN the assignee changes the priority of a ticket with the reason "Production stopped" THEN the Helpdesk SHALL record the reason in the ticket history
- **AC-118-3:** WHEN anyone tries to change or remove an entry of a ticket history THEN the Helpdesk SHALL NOT change it

### REQ-119: Team lead told of an uncovered ticket

**Statement:** When a ticket becomes an uncovered ticket, the Helpdesk shall send a staff notice to the team lead of the ticket's team.
**Rationale:** The team lead must decide whether the company works on a ticket that no contract covers.
**Depends on:** REQ-021, REQ-055

#### Acceptance criteria

- **AC-119-1:** WHEN a ticket for a product of a product line that "Billing Team" owns becomes an uncovered ticket THEN the Helpdesk SHALL send a staff notice naming the ticket to the team lead of "Billing Team"
- **AC-119-2:** WHEN a ticket gets a covering contract THEN the Helpdesk SHALL NOT send a staff notice about an uncovered ticket

### REQ-120: No assignment before the decision

**Statement:** While an uncovered ticket has no uncovered ticket decision, the Helpdesk shall not allow it to get an assignee.
**Rationale:** Nobody works on a ticket that no contract covers before the team lead has accepted it.
**Depends on:** REQ-055, REQ-087, REQ-088

#### Acceptance criteria

- **AC-120-1:** WHEN an uncovered ticket has no uncovered ticket decision THEN the Helpdesk SHALL NOT let the team lead assign it AND SHALL NOT let an agent take it
- **AC-120-2:** WHEN an uncovered ticket has been accepted THEN the Helpdesk SHALL let the team lead assign it
- **AC-120-3:** WHEN a ticket with an assignee becomes an uncovered ticket THEN the Helpdesk SHALL keep its assignee

### REQ-121: Uncovered ticket declined

**Statement:** When the team lead of an uncovered ticket's team declines it with a reason, the Helpdesk shall give the ticket the status Closed.
**Rationale:** The company does not work on a request that no contract covers unless a team lead accepts it.
**Depends on:** REQ-055

#### Acceptance criteria

- **AC-121-1:** WHEN the team lead declines an uncovered ticket with a reason THEN the Helpdesk SHALL give the ticket the status Closed
- **AC-121-2:** WHEN the team lead tries to decline an uncovered ticket without a reason THEN the Helpdesk SHALL NOT decline it
- **AC-121-3:** WHEN an agent who is not the team lead of the ticket's team tries to accept or decline an uncovered ticket THEN the Helpdesk SHALL NOT record an uncovered ticket decision

### REQ-122: Assignee told of customer replies and reopening

**Statement:** When a customer reply is added to a ticket or a ticket is reopened, the Helpdesk shall send a staff notice to its assignee or, if it has none, to the team lead of the ticket's team.
**Rationale:** The customer's answer is acted on promptly.
**Depends on:** REQ-021, REQ-076, REQ-078, REQ-105

#### Acceptance criteria

- **AC-122-1:** WHEN a customer reply is added to a ticket with an assignee THEN the Helpdesk SHALL send the assignee a staff notice naming the ticket
- **AC-122-2:** WHEN a ticket without an assignee is reopened THEN the Helpdesk SHALL send the team lead of the ticket's team a staff notice naming the ticket
- **AC-122-3:** WHEN a customer reply is added to a ticket with an assignee THEN the Helpdesk SHALL NOT send the team lead a staff notice about it

### REQ-123: No emails to deactivated customer users

**Statement:** The Helpdesk shall not send any email about a ticket to a deactivated customer user.
**Rationale:** People who have left the customer must not keep receiving its support correspondence.
**Depends on:** REQ-035

#### Acceptance criteria

- **AC-123-1:** WHEN an agent reply is added to a ticket whose requester is a deactivated customer user THEN the Helpdesk SHALL NOT send it by email to the requester
- **AC-123-2:** WHEN a ticket whose requester is an active customer user is closed THEN the Helpdesk SHALL send the requester the closing email

### REQ-124: Internal notes hidden from customers

**Statement:** The Helpdesk shall not show an internal note to any customer user.
**Rationale:** Internal notes may hold remarks that are not meant for the customer.
**Depends on:** REQ-095

#### Acceptance criteria

- **AC-124-1:** WHEN an internal note is added to a ticket THEN the Helpdesk SHALL NOT show it in the portal AND SHALL NOT send it by email to any customer user
- **AC-124-2:** WHEN a staff user opens a ticket with an internal note THEN the Helpdesk SHALL show the internal note to the staff user

### REQ-125: Periods in whole business days

**Statement:** The Helpdesk shall accept as the waiting period, the reminder period or the reopen period only a whole number of business days that is at least 1.
**Rationale:** The periods are counted in business days, and a period of no time would close tickets at once.
**Depends on:** REQ-111

#### Acceptance criteria

- **AC-125-1:** WHEN an administrator sets the reopen period to 1 business day THEN the Helpdesk SHALL save the reopen period
- **AC-125-2:** WHEN an administrator sets a period to 0 business days THEN the Helpdesk SHALL NOT save the period
- **AC-125-3:** WHEN an administrator sets a period to 2.5 business days THEN the Helpdesk SHALL NOT save the period

### REQ-126: Initial periods

**Statement:** Until an administrator sets them, the Helpdesk shall use a waiting period of 5 business days, a reminder period of 3 business days and a reopen period of 5 business days.
**Rationale:** The Helpdesk works sensibly from the start.
**Depends on:** REQ-111

#### Acceptance criteria

- **AC-126-1:** WHEN no administrator has set the periods THEN the Helpdesk SHALL use a waiting period of 5, a reminder period of 3 and a reopen period of 5 business days

### REQ-127: Team lead told of a ticket with a changed product

**Statement:** When a ticket becomes an unassigned ticket because its product is changed to a product that another team owns, the Helpdesk shall send a staff notice to the team lead of the other team.
**Rationale:** The team lead of the new team must give the ticket an assignee without delay.
**Depends on:** REQ-021, REQ-117

#### Acceptance criteria

- **AC-127-1:** WHEN the assignee changes the product of a ticket to a product owned by "Mobile Team" THEN the Helpdesk SHALL send the team lead of "Mobile Team" a staff notice naming the ticket
- **AC-127-2:** WHEN the assignee changes the product of a ticket to another product owned by the same team THEN the Helpdesk SHALL NOT send a staff notice about the change

### REQ-128: Reason for declining sent to the requester

**Statement:** When the team lead declines an uncovered ticket, the Helpdesk shall send the reason to its requester by email.
**Rationale:** The customer learns why the company does not work on the request.
**Depends on:** REQ-075, REQ-121

#### Acceptance criteria

- **AC-128-1:** WHEN the team lead declines an uncovered ticket with the reason "Your contract for this product ended in May" THEN the Helpdesk SHALL send the requester an email with that reason
