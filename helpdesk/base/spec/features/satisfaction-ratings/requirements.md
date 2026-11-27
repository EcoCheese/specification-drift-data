---
feature: satisfaction-ratings
requirements: [REQ-167, REQ-168, REQ-169, REQ-170, REQ-171, REQ-172, REQ-173, REQ-174, REQ-175]
depends_on_features: [support-organization, customer-accounts, ticket-handling, customer-portal]
---

# Satisfaction ratings

Satisfaction ratings tell the company how its customers judged the support they got. When staff resolve a ticket, its requester is asked to rate it from 1 to 5 with an optional comment. A ticket has at most one rating, which the requester can change during the rating window; staff see it on the ticket, and a poor rating alerts the team lead.

### REQ-167: Rating request in the resolution email

**Statement:** When staff give a ticket the status Resolved, the Helpdesk shall include in the resolution email a link to rate the ticket in the portal.
**Rationale:** The requester is asked while the support is fresh in mind.
**Depends on:** REQ-102, REQ-104

#### Acceptance criteria

- **AC-167-1:** WHEN the assignee resolves a ticket THEN the Helpdesk SHALL include a link to rate the ticket in the resolution email to the requester
- **AC-167-2:** WHEN the requester marks a ticket as resolved THEN the Helpdesk SHALL NOT include a link to rate the ticket in the resolution email

### REQ-168: Only the requester rates

**Statement:** The Helpdesk shall allow only the requester of a ticket to give or change its rating.
**Rationale:** The rating reflects the experience of the person who asked for help.
**Depends on:** REQ-155

#### Acceptance criteria

- **AC-168-1:** WHEN the requester of a ticket rates it within its rating window THEN the Helpdesk SHALL save the rating
- **AC-168-2:** WHEN a support contact of the ticket's customer who is not its requester tries to rate the ticket THEN the Helpdesk SHALL NOT save a rating

### REQ-169: Content of a rating

**Statement:** The Helpdesk shall accept as a rating only a whole score from 1 to 5 together with an optional comment of at most 2000 characters.
**Rationale:** One simple scale is comparable across tickets and contracts, and the comment explains the score.
**Depends on:** none

#### Acceptance criteria

- **AC-169-1:** WHEN the requester rates a ticket with the score 1 or with the score 5 and no comment THEN the Helpdesk SHALL save the rating
- **AC-169-2:** WHEN the requester rates a ticket with the score 0 or 6 THEN the Helpdesk SHALL NOT save the rating
- **AC-169-3:** WHEN the requester rates a ticket with a comment of 2000 characters THEN the Helpdesk SHALL save the rating
- **AC-169-4:** WHEN the requester rates a ticket with a comment of 2001 characters THEN the Helpdesk SHALL NOT save the rating

### REQ-170: Tickets that can be rated

**Statement:** The Helpdesk shall allow a ticket to be rated only if staff have given it the status Resolved at least once.
**Rationale:** Only work that staff finished is judged; tickets the customer ended, that closed while waiting or that were declined are not.
**Depends on:** REQ-102

#### Acceptance criteria

- **AC-170-1:** WHEN a ticket was resolved by staff, reopened and then marked as resolved by the requester THEN the Helpdesk SHALL let the requester rate it
- **AC-170-2:** WHEN a ticket was closed at the end of its waiting period without ever being resolved by staff THEN the Helpdesk SHALL NOT let the requester rate it
- **AC-170-3:** WHEN an uncovered ticket was declined THEN the Helpdesk SHALL NOT let the requester rate it

### REQ-171: Rating window

**Statement:** The Helpdesk shall accept a rating or a change of rating only within the ticket's rating window.
**Rationale:** Ratings reach the monthly report soon after a ticket ends and do not change long after.
**Depends on:** REQ-109, REQ-170

#### Acceptance criteria

- **AC-171-1:** WHEN a ticket was closed on Monday at 11:00 AND the next 10 business days end two weeks later on Monday at 11:00 AND the requester rates it at 10:59 that day THEN the Helpdesk SHALL save the rating
- **AC-171-2:** WHEN a ticket was closed on Monday at 11:00 AND the next 10 business days end two weeks later on Monday at 11:00 AND the requester tries to rate it at 11:01 that day THEN the Helpdesk SHALL NOT save the rating
- **AC-171-3:** WHEN a ticket has the status Resolved after its first resolution by staff THEN the Helpdesk SHALL let the requester rate it

### REQ-172: One rating per ticket

**Statement:** The Helpdesk shall keep for a ticket only the latest rating given by its requester.
**Rationale:** The report counts each ticket once, with the requester's latest judgement.
**Depends on:** REQ-168, REQ-171

#### Acceptance criteria

- **AC-172-1:** WHEN the requester rated a ticket 2 AND the ticket is reopened and resolved again AND the requester rates it 4 THEN the Helpdesk SHALL keep only the rating 4 for the ticket
- **AC-172-2:** WHEN the requester has rated a ticket THEN the Helpdesk SHALL NOT keep a second rating for it

### REQ-173: Rating requires sign-in

**Statement:** The Helpdesk shall accept a rating only from a requester who is signed in to the portal.
**Rationale:** A forwarded email must not let someone else rate in the requester's name.
**Depends on:** REQ-030, REQ-168

#### Acceptance criteria

- **AC-173-1:** WHEN the requester opens the rating link without being signed in THEN the Helpdesk SHALL ask the requester to sign in AND then show the rating form for the ticket
- **AC-173-2:** WHEN someone who is not signed in tries to send a rating THEN the Helpdesk SHALL NOT save it

### REQ-174: Rating shown to staff

**Statement:** The Helpdesk shall show the rating of a ticket, with its comment, to staff users who can see the ticket.
**Rationale:** The team learns from how customers judged its work.
**Depends on:** REQ-096, REQ-097, REQ-172

#### Acceptance criteria

- **AC-174-1:** WHEN a team member of the ticket's team opens a rated ticket THEN the Helpdesk SHALL show its score and comment
- **AC-174-2:** WHEN a manager opens a rated ticket THEN the Helpdesk SHALL show its score and comment
- **AC-174-3:** WHEN an agent who cannot see a ticket looks for its rating THEN the Helpdesk SHALL NOT show it

### REQ-175: Team lead told of a poor rating

**Statement:** When the requester gives a ticket a poor rating, the Helpdesk shall send a staff notice to the team lead of the ticket's team.
**Rationale:** The team lead can follow up with the customer and the team quickly.
**Depends on:** REQ-021, REQ-172

#### Acceptance criteria

- **AC-175-1:** WHEN the requester rates a ticket of "Billing Team" with the score 2 THEN the Helpdesk SHALL send the team lead of "Billing Team" a staff notice naming the ticket and the score
- **AC-175-2:** WHEN the requester rates a ticket with the score 3 THEN the Helpdesk SHALL NOT send a staff notice about the rating
