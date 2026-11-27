---
feature: sla-clocks
requirements: [REQ-129, REQ-130, REQ-131, REQ-132, REQ-133, REQ-134, REQ-135, REQ-136, REQ-137, REQ-138, REQ-139, REQ-140, REQ-141, REQ-142, REQ-143, REQ-144]
depends_on_features: [support-contracts, ticket-intake, ticket-handling]
---

# SLA clocks

SLA clocks measure each ticket against the targets of its covering contract. A first-response clock and a resolution clock count business hours of the ticket's business calendar from the ticket's receipt time; the resolution clock pauses while the company waits for the customer. Each running clock has a deadline, and each target ends as a met target, a breached target or an excluded target.

### REQ-129: Clocks count business hours

**Statement:** The Helpdesk shall count the clocks of a ticket in whole minutes of business hours of the ticket's business calendar, from the ticket's receipt time.
**Rationale:** Targets are promised in business minutes of the contract's business calendar, counted from when the customer asked.
**Depends on:** REQ-051, REQ-054, REQ-065

#### Acceptance criteria

- **AC-129-1:** WHEN a ticket's business calendar has a working period from 09:00 to 18:00 on Monday to Friday AND its receipt time is Monday at 10:00 THEN the Helpdesk SHALL count 3 business hours on its running clocks at Monday 13:00
- **AC-129-2:** WHEN a ticket's business calendar has a working period from 09:00 to 18:00 on Monday to Friday AND its receipt time is Friday at 17:00 THEN the Helpdesk SHALL count 1 business hour at Monday 09:00 AND SHALL NOT count any time on Saturday or Sunday
- **AC-129-3:** WHEN a ticket's receipt time is Saturday at 11:00 AND its business calendar has no working period on Saturday or Sunday THEN the Helpdesk SHALL start counting at the start of Monday's working period

### REQ-130: First-response clock

**Statement:** The Helpdesk shall run the first-response clock of a ticket while the ticket has no first response and its status is New, In progress or Waiting for customer.
**Rationale:** The company owes the customer an answer until it has given one, including while it waits for information; a customer who resolves the ticket first stops the clock.
**Depends on:** REQ-085, REQ-129

#### Acceptance criteria

- **AC-130-1:** WHEN a ticket without a first response has the status Waiting for customer THEN the Helpdesk SHALL keep its first-response clock running
- **AC-130-2:** WHEN the first agent reply is added to a ticket THEN the Helpdesk SHALL stop its first-response clock for good
- **AC-130-3:** WHEN a ticket without a first response becomes Resolved THEN the Helpdesk SHALL make its first-response clock a paused clock
- **AC-130-4:** WHEN a ticket without a first response is reopened THEN the Helpdesk SHALL run its first-response clock again from where it stopped

### REQ-131: Resolution clock

**Statement:** The Helpdesk shall run the resolution clock of a ticket while its status is New or In progress.
**Rationale:** Time while the company waits for the customer, and after the problem is solved, does not count towards the resolution target.
**Depends on:** REQ-085, REQ-129

#### Acceptance criteria

- **AC-131-1:** WHEN a ticket becomes Waiting for customer THEN the Helpdesk SHALL make its resolution clock a paused clock
- **AC-131-2:** WHEN a customer reply ends the wait of a ticket THEN the Helpdesk SHALL run its resolution clock again from where it stopped
- **AC-131-3:** WHEN a ticket with a resolution clock at 6 business hours becomes Resolved AND is reopened THEN the Helpdesk SHALL run its resolution clock again from 6 business hours
- **AC-131-4:** WHEN a ticket has the status Resolved or Closed THEN the Helpdesk SHALL NOT count time on its resolution clock

### REQ-132: Deadlines shown to staff

**Statement:** While a clock of a ticket runs, the Helpdesk shall show staff users who can see the ticket the clock's deadline, and while it is a paused clock, the business hours and minutes left to its target.
**Rationale:** Agents and team leads plan their work by when each target falls due.
**Depends on:** REQ-096, REQ-097, REQ-130, REQ-131

#### Acceptance criteria

- **AC-132-1:** WHEN a ticket with a resolution target of 480 business minutes has used 6 business hours on Tuesday at 15:00 AND its business calendar has a working period from 09:00 to 18:00 THEN the Helpdesk SHALL show the resolution deadline Tuesday at 17:00
- **AC-132-2:** WHEN the resolution clock of a ticket with a resolution target of 480 business minutes is a paused clock at 6 business hours THEN the Helpdesk SHALL show 2 business hours left AND SHALL NOT show a resolution deadline
- **AC-132-3:** WHEN a ticket's first-response clock has stopped for good THEN the Helpdesk SHALL NOT show a first-response deadline

### REQ-133: First-response target met

**Statement:** When the first response is added to a ticket before its first-response clock passes the first-response target, the Helpdesk shall make the first-response target a met target.
**Rationale:** The company kept its promise to answer in time.
**Depends on:** REQ-130

#### Acceptance criteria

- **AC-133-1:** WHEN the first response is added to a ticket whose first-response clock is at exactly 30 business minutes AND its first-response target is 30 business minutes THEN the Helpdesk SHALL make the first-response target a met target
- **AC-133-2:** WHEN the first response is added to a ticket after its first-response target became a breached target THEN the Helpdesk SHALL NOT make it a met target

### REQ-134: Target breached

**Statement:** When a clock of a ticket passes its target, the Helpdesk shall make that target a breached target.
**Rationale:** The company has broken a promise as soon as more than the promised business minutes have been used.
**Depends on:** REQ-130, REQ-131

#### Acceptance criteria

- **AC-134-1:** WHEN the first-response clock of a ticket without a first response reaches 31 business minutes AND its first-response target is 30 business minutes THEN the Helpdesk SHALL make the first-response target a breached target
- **AC-134-2:** WHEN the resolution clock of a ticket passes its resolution target THEN the Helpdesk SHALL make the resolution target a breached target
- **AC-134-3:** WHEN the resolution clock of a ticket stands at exactly its target THEN the Helpdesk SHALL NOT make the resolution target a breached target

### REQ-135: Resolution target met

**Statement:** When a ticket becomes Closed after it was Resolved or after its waiting period ended, and its resolution target is not a breached target, the Helpdesk shall make the resolution target a met target.
**Rationale:** Whether the resolution was in time is known only once the ticket can no longer be reopened; a customer who stops answering does not count against the company.
**Depends on:** REQ-101, REQ-106, REQ-131, REQ-134

#### Acceptance criteria

- **AC-135-1:** WHEN a ticket that was resolved by staff with a resolution clock below its target is closed at the end of its reopen period THEN the Helpdesk SHALL make the resolution target a met target
- **AC-135-2:** WHEN a ticket that the requester marked as resolved with a resolution clock below its target is closed THEN the Helpdesk SHALL make the resolution target a met target
- **AC-135-3:** WHEN a ticket is closed at the end of its waiting period AND its resolution target is not a breached target THEN the Helpdesk SHALL make the resolution target a met target
- **AC-135-4:** WHEN a ticket resolved in time is reopened AND its resolution clock then passes the target before it is resolved again THEN the Helpdesk SHALL NOT make the resolution target a met target

### REQ-136: Target excluded

**Statement:** When a ticket becomes Closed, the Helpdesk shall make every target of the ticket that is neither a met target nor a breached target an excluded target.
**Rationale:** Tickets that end without the company's work being judged, such as those of a deactivated customer, must not distort SLA compliance.
**Depends on:** REQ-133, REQ-134, REQ-135

#### Acceptance criteria

- **AC-136-1:** WHEN the ticket of a deactivated customer is closed AND neither of its targets is met or breached THEN the Helpdesk SHALL make both targets excluded targets
- **AC-136-2:** WHEN a ticket that the requester marked as resolved before any first response is closed AND its first-response target is not a breached target THEN the Helpdesk SHALL make the first-response target an excluded target
- **AC-136-3:** WHEN a ticket with a breached first-response target is closed THEN the Helpdesk SHALL NOT make the first-response target an excluded target

### REQ-137: Outcomes do not change

**Statement:** The Helpdesk shall not change the outcome of a target once the target is a met target, a breached target or an excluded target.
**Rationale:** Compliance must not shift with later corrections to the ticket.
**Depends on:** REQ-133, REQ-134, REQ-135, REQ-136

#### Acceptance criteria

- **AC-137-1:** WHEN staff lower the priority of a ticket whose resolution target is a breached target THEN the Helpdesk SHALL keep the resolution target a breached target
- **AC-137-2:** WHEN the product of a ticket with a met first-response target is changed so that the ticket becomes an uncovered ticket THEN the Helpdesk SHALL keep the first-response target a met target

### REQ-138: Priority change

**Statement:** When the priority of a ticket with a covering contract changes, the Helpdesk shall measure the ticket against the targets for the new priority that it keeps from its covering contract and keep the business hours already counted on its clocks.
**Rationale:** The new urgency applies to the whole ticket, counted from when the customer asked.
**Depends on:** REQ-053, REQ-114

#### Acceptance criteria

- **AC-138-1:** WHEN a ticket's resolution clock is at 5 business hours AND its priority changes from Normal with a resolution target of 960 to High with a resolution target of 480 business minutes THEN the Helpdesk SHALL show 3 business hours left to the resolution target
- **AC-138-2:** WHEN a ticket's resolution clock is at 10 business hours AND its priority changes to one with a resolution target of 480 business minutes THEN the Helpdesk SHALL make the resolution target a breached target at once
- **AC-138-3:** WHEN the priority of a ticket changes THEN the Helpdesk SHALL NOT reset its clocks to zero

### REQ-139: Product set or changed

**Statement:** When the product of a ticket is set or changed and the ticket has a covering contract, the Helpdesk shall count its clocks again from its receipt time with the targets and business calendar it keeps from that covering contract.
**Rationale:** Time spent in the triage queue or with a wrong product counts against the contract that actually applies.
**Depends on:** REQ-052, REQ-053, REQ-054, REQ-116

#### Acceptance criteria

- **AC-139-1:** WHEN a ticket received on Monday at 09:00 has been in the triage queue for 3 business hours AND a team lead sets its product THEN the Helpdesk SHALL count 3 business hours on its clocks
- **AC-139-2:** WHEN the product of a ticket is changed to one whose covering contract has a round-the-clock business calendar THEN the Helpdesk SHALL count its clocks from its receipt time in that business calendar
- **AC-139-3:** WHEN the product of a ticket is changed AND a target of the ticket is already a breached target THEN the Helpdesk SHALL keep that target a breached target

### REQ-140: No clocks without a covering contract

**Statement:** While a ticket has no covering contract, the Helpdesk shall run no clocks for it and show no deadlines.
**Rationale:** Tickets in the triage queue have no targets yet, and uncovered tickets have none at all.
**Depends on:** REQ-055, REQ-068

#### Acceptance criteria

- **AC-140-1:** WHEN a ticket is in the triage queue THEN the Helpdesk SHALL NOT show a deadline for it
- **AC-140-2:** WHEN a team lead accepts an uncovered ticket THEN the Helpdesk SHALL NOT give it clocks or deadlines
- **AC-140-3:** WHEN a ticket with a covering contract becomes an uncovered ticket THEN the Helpdesk SHALL stop showing its deadlines

### REQ-141: Business calendar edited

**Statement:** When an administrator edits a business calendar, the Helpdesk shall count the clocks of the tickets that keep it with the edited business calendar only from the moment of the edit on.
**Rationale:** New holidays apply to running tickets, while time already counted stays as it was.
**Depends on:** REQ-054, REQ-129

#### Acceptance criteria

- **AC-141-1:** WHEN an administrator adds next Friday as a holiday to a ticket's business calendar THEN the Helpdesk SHALL NOT count next Friday on the ticket's clocks
- **AC-141-2:** WHEN an administrator adds last Monday as a holiday to a ticket's business calendar AND the ticket's clocks counted last Monday THEN the Helpdesk SHALL keep the business hours already counted on last Monday

### REQ-142: Team and assignee changes do not touch clocks

**Statement:** The Helpdesk shall not change the clocks or deadlines of a ticket when its assignee or its team changes without a change of its product.
**Rationale:** Moving work between agents or teams is the company's own affair and changes no promise.
**Depends on:** REQ-017, REQ-087, REQ-131

#### Acceptance criteria

- **AC-142-1:** WHEN an administrator moves the product line of an open ticket's product to another team THEN the Helpdesk SHALL NOT change the ticket's deadlines
- **AC-142-2:** WHEN a team lead reassigns a ticket THEN the Helpdesk SHALL NOT change the ticket's clocks

### REQ-143: Outcomes shown on the ticket

**Statement:** The Helpdesk shall show staff users who can see a ticket the outcome of each of its targets as soon as it has one.
**Rationale:** Staff and managers see at once which promises were kept on a ticket.
**Depends on:** REQ-133, REQ-134, REQ-135, REQ-136

#### Acceptance criteria

- **AC-143-1:** WHEN the first-response target of a ticket becomes a breached target THEN the Helpdesk SHALL show the first-response target as breached on the ticket
- **AC-143-2:** WHEN the resolution target of a ticket has no outcome yet THEN the Helpdesk SHALL NOT show it as met, breached or excluded

### REQ-144: Clocks recorded in the ticket history

**Statement:** The Helpdesk shall record in the ticket history every outcome of a target and every change of a target caused by a change of priority or product.
**Rationale:** Anyone can later trace why a ticket was judged as it was.
**Depends on:** REQ-118, REQ-138, REQ-139

#### Acceptance criteria

- **AC-144-1:** WHEN the resolution target of a ticket becomes a breached target THEN the Helpdesk SHALL record the breach and its moment in the ticket history
- **AC-144-2:** WHEN the priority of a ticket changes from Normal to High THEN the Helpdesk SHALL record the earlier and the new targets in the ticket history
