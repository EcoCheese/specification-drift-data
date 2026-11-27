---
feature: customer-portal
requirements: [REQ-155, REQ-156, REQ-157, REQ-158, REQ-159, REQ-160, REQ-161, REQ-162, REQ-163, REQ-164, REQ-165, REQ-166]
depends_on_features: [customer-accounts, ticket-intake, ticket-handling, sla-clocks, escalation]
---

# Customer portal

The customer portal lets customer users follow their tickets without asking. A customer user sees the tickets they raised; a support contact also sees every ticket of their customer. On a ticket, customers see the conversation and the events that concern them, but nothing of the company's internal work: internal notes, assignments, clocks, deadlines, escalations and outcomes stay hidden.

### REQ-155: Own tickets

**Statement:** The Helpdesk shall show a customer user in the portal every ticket of which the customer user is the requester.
**Rationale:** Customer users follow the requests they raised.
**Depends on:** REQ-030, REQ-059, REQ-066

#### Acceptance criteria

- **AC-155-1:** WHEN "Leo Marsh" opens the ticket list in the portal THEN the Helpdesk SHALL show every ticket whose requester is "Leo Marsh"
- **AC-155-2:** WHEN a customer user who is not a support contact opens the ticket list in the portal THEN the Helpdesk SHALL NOT show tickets of which another customer user is the requester

### REQ-156: All tickets for support contacts

**Statement:** The Helpdesk shall allow a support contact to see in the portal every ticket of the support contact's customer and to filter them by requester.
**Rationale:** Support contacts oversee all of their company's support requests.
**Depends on:** REQ-025, REQ-155

#### Acceptance criteria

- **AC-156-1:** WHEN a support contact switches the ticket list to all tickets of the customer THEN the Helpdesk SHALL show every ticket of the customer, including those of deactivated customer users
- **AC-156-2:** WHEN a support contact filters the ticket list by the requester "Leo Marsh" THEN the Helpdesk SHALL show only tickets whose requester is "Leo Marsh"
- **AC-156-3:** WHEN a support contact opens the ticket list THEN the Helpdesk SHALL NOT show tickets of any other customer

### REQ-157: No access to other tickets

**Statement:** If a customer user opens a ticket of which the customer user is neither the requester nor a support contact of the ticket's customer, then the Helpdesk shall refuse to show it.
**Rationale:** A link or ticket number alone must not reveal another person's or company's ticket.
**Depends on:** REQ-155, REQ-156

#### Acceptance criteria

- **AC-157-1:** WHEN a customer user of "Acme Logistics" opens the link of a ticket of "Borealis Bank" THEN the Helpdesk SHALL NOT show the ticket
- **AC-157-2:** WHEN a customer user who is not a support contact opens the link of a colleague's ticket THEN the Helpdesk SHALL NOT show the ticket

### REQ-158: Filter by status

**Statement:** The Helpdesk shall allow a customer user to filter the ticket list in the portal by open tickets, closed tickets or a single status.
**Rationale:** Customer users find what still needs their attention.
**Depends on:** REQ-085, REQ-155

#### Acceptance criteria

- **AC-158-1:** WHEN a customer user filters the ticket list by open tickets THEN the Helpdesk SHALL show the tickets with the statuses New, In progress, Waiting for customer and Resolved AND SHALL NOT show closed tickets
- **AC-158-2:** WHEN a customer user filters the ticket list by the status Waiting for customer THEN the Helpdesk SHALL show only tickets with that status

### REQ-159: Search by ticket number or subject

**Statement:** The Helpdesk shall allow a customer user to search the tickets they may see in the portal by ticket number or by words of the subject.
**Rationale:** Customer users find a ticket they refer to in a message or a meeting.
**Depends on:** REQ-155, REQ-156

#### Acceptance criteria

- **AC-159-1:** WHEN a customer user searches for "T-1234" THEN the Helpdesk SHALL show the ticket T-1234 if the customer user may see it
- **AC-159-2:** WHEN a customer user searches for "export" THEN the Helpdesk SHALL show the tickets they may see whose subject contains "export"
- **AC-159-3:** WHEN a customer user searches for the ticket number of a ticket they may not see THEN the Helpdesk SHALL NOT show that ticket

### REQ-160: Ordered by last activity

**Statement:** The Helpdesk shall order the ticket list in the portal by last activity, the most recent first.
**Rationale:** Tickets with news come to the top.
**Depends on:** REQ-155

#### Acceptance criteria

- **AC-160-1:** WHEN ticket T-1 got an agent reply today AND ticket T-2 was created yesterday without later activity THEN the Helpdesk SHALL list T-1 before T-2
- **AC-160-2:** WHEN an internal note is added to a ticket THEN the Helpdesk SHALL NOT move the ticket up the list

### REQ-161: Closed tickets stay visible

**Statement:** The Helpdesk shall keep showing closed tickets in the portal to the customer users who may see them.
**Rationale:** Customers look up past answers and how earlier problems were solved.
**Depends on:** REQ-155, REQ-156

#### Acceptance criteria

- **AC-161-1:** WHEN a ticket was closed two years ago THEN the Helpdesk SHALL still show it to its requester when the requester filters by closed tickets

### REQ-162: Ticket content shown

**Statement:** The Helpdesk shall show a customer user who may see a ticket its ticket number, subject, description, product, priority, status, and every agent reply and customer reply with their attachments, in the order they were added.
**Rationale:** The customer has the whole conversation in one place.
**Depends on:** REQ-155, REQ-156

#### Acceptance criteria

- **AC-162-1:** WHEN the requester opens a ticket THEN the Helpdesk SHALL show its ticket number, subject, description, product, priority and status
- **AC-162-2:** WHEN a ticket has an agent reply followed by a customer reply with an attachment THEN the Helpdesk SHALL show both in that order with the attachment

### REQ-163: First names of staff users

**Statement:** The Helpdesk shall show customer users the first name of a ticket's assignee and of the staff user who wrote each agent reply.
**Rationale:** Customers know who is helping them, without the company sharing more about its staff.
**Depends on:** REQ-087, REQ-093, REQ-162

#### Acceptance criteria

- **AC-163-1:** WHEN "Raj Patel" is the assignee of a ticket THEN the Helpdesk SHALL show "Raj" as the assignee to the requester
- **AC-163-2:** WHEN a ticket has no assignee THEN the Helpdesk SHALL NOT show an assignee
- **AC-163-3:** WHEN the team lead "Ann Lee" sends an agent reply THEN the Helpdesk SHALL show the reply as written by "Ann" AND SHALL NOT show the surname "Lee"

### REQ-164: Events customers see

**Statement:** The Helpdesk shall show customer users on a ticket every change of status, every change of priority or product with its reason, and the reason for declining an uncovered ticket.
**Rationale:** The customer sees what was decided about their request and why.
**Depends on:** REQ-114, REQ-116, REQ-121, REQ-162

#### Acceptance criteria

- **AC-164-1:** WHEN staff change the priority of a ticket from Normal to High with the reason "Production stopped" THEN the Helpdesk SHALL show the change and "Production stopped" on the ticket in the portal
- **AC-164-2:** WHEN the team lead declines an uncovered ticket with a reason THEN the Helpdesk SHALL show the reason on the ticket in the portal
- **AC-164-3:** WHEN a ticket's status changes from In progress to Waiting for customer THEN the Helpdesk SHALL show the change on the ticket in the portal

### REQ-165: Reopen period shown

**Statement:** While a ticket has the status Resolved, the Helpdesk shall show customer users who may reopen it until when it can be reopened.
**Rationale:** The customer knows how long the reopen button will be there.
**Depends on:** REQ-105, REQ-109

#### Acceptance criteria

- **AC-165-1:** WHEN a ticket became Resolved on Monday at 11:00 with a reopen period of 5 business days AND Tuesday to Friday and the next Monday are business days THEN the Helpdesk SHALL show the requester that it can be reopened until the next Monday at 11:00
- **AC-165-2:** WHEN a ticket has the status Closed THEN the Helpdesk SHALL NOT offer to reopen it

### REQ-166: Internal work hidden

**Statement:** The Helpdesk shall not show customer users the clocks, deadlines, outcomes, escalations or assignment history of a ticket.
**Rationale:** These serve the company's own management; SLA results are reported to managers.
**Depends on:** REQ-118, REQ-132, REQ-143, REQ-150

#### Acceptance criteria

- **AC-166-1:** WHEN a ticket's resolution target is an escalated target AND the requester opens it in the portal THEN the Helpdesk SHALL NOT show the escalation, the deadline or the clock
- **AC-166-2:** WHEN a ticket has been reassigned twice THEN the Helpdesk SHALL NOT show the reassignments in the portal
- **AC-166-3:** WHEN a ticket's first-response target is a breached target THEN the Helpdesk SHALL NOT show the outcome in the portal
