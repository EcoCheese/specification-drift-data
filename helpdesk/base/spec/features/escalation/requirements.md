---
feature: escalation
requirements: [REQ-145, REQ-146, REQ-147, REQ-148, REQ-149, REQ-150, REQ-151, REQ-152, REQ-153, REQ-154]
depends_on_features: [support-organization, ticket-handling, sla-clocks]
---

# Escalation

Escalation warns the people responsible for a ticket before a target is breached, and tells managers when it is. A target whose clock has used the escalation threshold becomes an escalated target: the ticket is marked and its assignee and team lead are told. When a target is breached, every manager is told as well.

### REQ-145: Escalation threshold set by administrators

**Statement:** The Helpdesk shall allow only administrators to set the escalation threshold.
**Rationale:** One company-wide rule decides how early staff are warned.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-145-1:** WHEN an administrator sets the escalation threshold to 70% THEN the Helpdesk SHALL save the escalation threshold
- **AC-145-2:** WHEN a staff user who holds only the manager role tries to change the escalation threshold THEN the Helpdesk SHALL NOT change it

### REQ-146: Range of the escalation threshold

**Statement:** The Helpdesk shall accept as escalation threshold only a whole percentage from 50% to 99%.
**Rationale:** A warning earlier than half the target is noise, and one at 100% comes too late.
**Depends on:** REQ-145

#### Acceptance criteria

- **AC-146-1:** WHEN an administrator sets the escalation threshold to 50% or to 99% THEN the Helpdesk SHALL save it
- **AC-146-2:** WHEN an administrator sets the escalation threshold to 49% or to 100% THEN the Helpdesk SHALL NOT save it
- **AC-146-3:** WHEN an administrator sets the escalation threshold to 80.5% THEN the Helpdesk SHALL NOT save it

### REQ-147: Initial escalation threshold

**Statement:** Until an administrator sets it, the Helpdesk shall use an escalation threshold of 80%.
**Rationale:** Escalation works from the start.
**Depends on:** REQ-145

#### Acceptance criteria

- **AC-147-1:** WHEN no administrator has set the escalation threshold THEN the Helpdesk SHALL use 80%

### REQ-148: Target escalated

**Statement:** When the clock of a target that has no outcome has used at least the escalation threshold of the target, the Helpdesk shall make the target an escalated target.
**Rationale:** The team must act while the target can still be met.
**Depends on:** REQ-130, REQ-131, REQ-147

#### Acceptance criteria

- **AC-148-1:** WHEN the escalation threshold is 80% AND the resolution clock of a ticket with a resolution target of 480 business minutes reaches 6 business hours 24 minutes THEN the Helpdesk SHALL make the resolution target an escalated target
- **AC-148-2:** WHEN the escalation threshold is 80% AND the resolution clock of a ticket with a resolution target of 480 business minutes stands at 6 business hours 23 minutes THEN the Helpdesk SHALL NOT make the resolution target an escalated target
- **AC-148-3:** WHEN the priority of a ticket changes so that its resolution clock has used 90% of the new resolution target AND the escalation threshold is 80% THEN the Helpdesk SHALL make the resolution target an escalated target at once
- **AC-148-4:** WHEN the first-response target of a ticket is a met target THEN the Helpdesk SHALL NOT make it an escalated target
- **AC-148-5:** WHEN a ticket has no covering contract THEN the Helpdesk SHALL NOT escalate it
- **AC-148-6:** WHEN the escalation threshold is 80% AND the first-response clock of a ticket with a first-response target of 17 business minutes reaches 14 business minutes THEN the Helpdesk SHALL make the first-response target an escalated target
- **AC-148-7:** WHEN the escalation threshold is 80% AND the first-response clock of a ticket with a first-response target of 17 business minutes stands at 13 business minutes THEN the Helpdesk SHALL NOT make the first-response target an escalated target

### REQ-149: Escalation notices

**Statement:** When a target of a ticket becomes an escalated target, the Helpdesk shall send one staff notice each to the ticket's assignee and to the team lead of the ticket's team.
**Rationale:** The person working on the ticket and the person who can reassign it both learn that a target is close.
**Depends on:** REQ-021, REQ-148

#### Acceptance criteria

- **AC-149-1:** WHEN a target of a ticket with the assignee "Raj Patel" in the team queue of "Billing Team" becomes an escalated target THEN the Helpdesk SHALL send a staff notice naming the ticket and the target to "Raj Patel" and to the team lead of "Billing Team"
- **AC-149-2:** WHEN a target of an unassigned ticket becomes an escalated target THEN the Helpdesk SHALL send the staff notice only to the team lead of the ticket's team
- **AC-149-3:** WHEN the team lead of the ticket's team is also its assignee AND a target becomes an escalated target THEN the Helpdesk SHALL NOT send the team lead two staff notices about it

### REQ-150: Escalated tickets marked

**Statement:** The Helpdesk shall mark every escalated ticket, with its escalated targets, wherever it shows the ticket to staff users.
**Rationale:** Staff see at a glance which tickets need attention first.
**Depends on:** REQ-148

#### Acceptance criteria

- **AC-150-1:** WHEN a ticket's resolution target is an escalated target THEN the Helpdesk SHALL mark the ticket as escalated, naming the resolution target, in the team queue and on the ticket
- **AC-150-2:** WHEN a ticket has no escalated target THEN the Helpdesk SHALL NOT mark it as escalated

### REQ-151: End of an escalation

**Statement:** When an escalated target becomes a met target or an excluded target, or a change of priority takes its clock below the escalation threshold, the Helpdesk shall make it no longer an escalated target.
**Rationale:** The mark shows only targets that still need attention or were breached.
**Depends on:** REQ-133, REQ-135, REQ-136, REQ-138, REQ-148

#### Acceptance criteria

- **AC-151-1:** WHEN an escalated first-response target becomes a met target THEN the Helpdesk SHALL make it no longer an escalated target
- **AC-151-2:** WHEN the priority of a ticket is lowered so that its resolution clock has used 50% of the new resolution target AND the escalation threshold is 80% THEN the Helpdesk SHALL make the resolution target no longer an escalated target
- **AC-151-3:** WHEN an escalated target becomes a breached target THEN the Helpdesk SHALL keep it an escalated target

### REQ-152: Threshold change applies at once

**Statement:** When an administrator lowers the escalation threshold, the Helpdesk shall make every target without an outcome whose clock has used at least the new threshold an escalated target.
**Rationale:** A stricter warning rule should catch the tickets already at risk.
**Depends on:** REQ-145, REQ-148

#### Acceptance criteria

- **AC-152-1:** WHEN a ticket's resolution clock has used 75% of its target AND an administrator lowers the escalation threshold from 80% to 70% THEN the Helpdesk SHALL make the resolution target an escalated target
- **AC-152-2:** WHEN a ticket's resolution target is an escalated target at 85% AND an administrator raises the escalation threshold from 80% to 90% THEN the Helpdesk SHALL keep it an escalated target

### REQ-153: Breach notices

**Statement:** When a target of a ticket becomes a breached target, the Helpdesk shall send one staff notice each to every manager, to the ticket's assignee and to the team lead of the ticket's team.
**Rationale:** Managers learn of every broken promise, and those responsible know it has happened.
**Depends on:** REQ-021, REQ-134

#### Acceptance criteria

- **AC-153-1:** WHEN the resolution target of a ticket with the assignee "Raj Patel" becomes a breached target AND "Mia Berg" and "Karl Wendt" are managers THEN the Helpdesk SHALL send a staff notice naming the ticket and the target to "Mia Berg", "Karl Wendt", "Raj Patel" and the team lead of the ticket's team
- **AC-153-2:** WHEN a target of a ticket becomes an escalated target without being breached THEN the Helpdesk SHALL NOT send a staff notice to any manager
- **AC-153-3:** WHEN a staff user is both a manager and the team lead of the ticket's team AND a target becomes a breached target THEN the Helpdesk SHALL NOT send that staff user two staff notices about it

### REQ-154: Escalation in the ticket history

**Statement:** The Helpdesk shall record in the ticket history every moment a target becomes or stops being an escalated target.
**Rationale:** Managers can see how early a ticket was flagged and what happened after.
**Depends on:** REQ-118, REQ-148, REQ-151

#### Acceptance criteria

- **AC-154-1:** WHEN the resolution target of a ticket becomes an escalated target on Tuesday at 14:24 THEN the Helpdesk SHALL record the escalation and its moment in the ticket history
- **AC-154-2:** WHEN an escalated target stops being an escalated target THEN the Helpdesk SHALL record the end of the escalation in the ticket history
