---
feature: ticket-intake
requirements: [REQ-059, REQ-060, REQ-061, REQ-062, REQ-063, REQ-064, REQ-065, REQ-066, REQ-067, REQ-068, REQ-069, REQ-070, REQ-071, REQ-072, REQ-073, REQ-074, REQ-075, REQ-076, REQ-077, REQ-078, REQ-079, REQ-080, REQ-081, REQ-082, REQ-083, REQ-084]
depends_on_features: [support-organization, customer-accounts, support-contracts]
---

# Ticket intake

Ticket intake turns what customer users send into tickets and customer replies. Customer users raise tickets in the portal or by email to the support address; emails that carry a ticket number are added to that ticket. Emails from unknown senders wait for an administrator, automatic emails are set aside, and email tickets whose product is unclear wait in the triage queue for a team lead.

### REQ-059: Ticket raised in the portal

**Statement:** When an active customer user submits a new ticket in the portal, the Helpdesk shall create a ticket with that customer user as its requester.
**Rationale:** The portal is one of the two ways customers ask for support.
**Depends on:** REQ-030, REQ-039

#### Acceptance criteria

- **AC-059-1:** WHEN an active customer user submits a subject, a description, a product and a priority in the portal THEN the Helpdesk SHALL create a ticket with that customer user as requester and with that product and priority
- **AC-059-2:** WHEN a customer user submits a new ticket in the portal without a product THEN the Helpdesk SHALL NOT create the ticket

### REQ-060: Products offered in the portal

**Statement:** The Helpdesk shall offer a customer user who raises a ticket in the portal first the covered products of the active contracts of the customer user's customer and then, under "Other products", every other product that is not a retired product.
**Rationale:** Customer users find their covered products at once and can still ask about any other product, which makes an uncovered ticket.
**Depends on:** REQ-020, REQ-041, REQ-043

#### Acceptance criteria

- **AC-060-1:** WHEN a customer user whose customer has an active contract covering a product raises a ticket in the portal THEN the Helpdesk SHALL offer that product among the covered products
- **AC-060-2:** WHEN a customer user raises a ticket in the portal AND a product is neither a retired product nor covered by an active contract of the customer user's customer THEN the Helpdesk SHALL offer that product under "Other products"
- **AC-060-3:** WHEN the only contract of a customer covering a product ended yesterday AND a customer user of that customer raises a ticket in the portal THEN the Helpdesk SHALL NOT offer that product among the covered products
- **AC-060-4:** WHEN a customer user raises a ticket in the portal THEN the Helpdesk SHALL NOT offer any retired product

### REQ-061: Subject of a portal ticket

**Statement:** The Helpdesk shall accept as the subject of a ticket raised in the portal only a text of 1 to 200 characters.
**Rationale:** Every ticket needs a short subject that fits in lists and email subject lines.
**Depends on:** REQ-059

#### Acceptance criteria

- **AC-061-1:** WHEN a customer user submits a new ticket in the portal with a subject of 200 characters THEN the Helpdesk SHALL create the ticket
- **AC-061-2:** WHEN a customer user submits a new ticket in the portal with a subject of 201 characters THEN the Helpdesk SHALL NOT create the ticket
- **AC-061-3:** WHEN a customer user submits a new ticket in the portal without a subject THEN the Helpdesk SHALL NOT create the ticket

### REQ-062: Description of a portal ticket

**Statement:** If a customer user submits a new ticket in the portal without a description, then the Helpdesk shall refuse to create the ticket.
**Rationale:** Agents need the customer's account of the problem to work on it.
**Depends on:** REQ-059

#### Acceptance criteria

- **AC-062-1:** WHEN a customer user submits a new ticket in the portal with a description THEN the Helpdesk SHALL create the ticket
- **AC-062-2:** WHEN a customer user submits a new ticket in the portal with an empty description THEN the Helpdesk SHALL NOT create the ticket

### REQ-063: Attachments in the portal

**Statement:** The Helpdesk shall accept in the portal at most 10 attachments of at most 25 MB each on a new ticket or a customer reply.
**Rationale:** Screenshots and logs help agents, within limits the Helpdesk can store.
**Depends on:** REQ-059

#### Acceptance criteria

- **AC-063-1:** WHEN a customer user submits a new ticket in the portal with 10 attachments of 25 MB each THEN the Helpdesk SHALL create the ticket with all 10 attachments
- **AC-063-2:** WHEN a customer user tries to add an 11th attachment to a new ticket or a customer reply in the portal THEN the Helpdesk SHALL NOT accept the attachment
- **AC-063-3:** WHEN a customer user tries to add an attachment of 25 MB and 1 byte in the portal THEN the Helpdesk SHALL NOT accept the attachment

### REQ-064: Ticket number

**Statement:** When the Helpdesk creates a ticket, the Helpdesk shall give it a ticket number that no other ticket has.
**Rationale:** Customers and staff refer to a ticket by its number, and emails are matched to tickets by it.
**Depends on:** none

#### Acceptance criteria

- **AC-064-1:** WHEN the Helpdesk creates two tickets at the same moment THEN the Helpdesk SHALL give them different ticket numbers
- **AC-064-2:** WHEN the Helpdesk creates a ticket THEN the Helpdesk SHALL NOT give it the ticket number of any earlier ticket, closed tickets included

### REQ-065: Receipt time

**Statement:** The Helpdesk shall take as the receipt time of a ticket the moment that the portal submission or the email that raised it reached the Helpdesk.
**Rationale:** The company's promises run from the moment the customer asked, not from when the Helpdesk got round to the request.
**Depends on:** REQ-059, REQ-066

#### Acceptance criteria

- **AC-065-1:** WHEN a customer user submits a new ticket in the portal at 10:15 THEN the Helpdesk SHALL give the ticket the receipt time 10:15
- **AC-065-2:** WHEN an email reaches the support address at 10:15 AND the Helpdesk creates a ticket from it THEN the Helpdesk SHALL give the ticket the receipt time 10:15
- **AC-065-3:** WHEN a held email reached the support address at 10:15 AND an administrator turns it into a ticket at 14:00 THEN the Helpdesk SHALL give the ticket the receipt time 10:15 AND SHALL NOT give it the receipt time 14:00

### REQ-066: Ticket raised by email

**Statement:** When an email from an active customer user reaches the support address and is not a customer reply, the Helpdesk shall create a ticket with the sender as its requester, the email's subject line as its subject, the email's body as its description and the email's attachments.
**Rationale:** Email is one of the two ways customers ask for support.
**Depends on:** REQ-023, REQ-076

#### Acceptance criteria

- **AC-066-1:** WHEN an email from an active customer user without a ticket number in its subject reaches the support address THEN the Helpdesk SHALL create a ticket with the sender as requester, the email's subject line as subject and the email's body as description
- **AC-066-2:** WHEN an email from an active customer user reaches the support address AND it is added to a ticket as a customer reply THEN the Helpdesk SHALL NOT create a ticket from it

### REQ-067: Priority of an email ticket

**Statement:** When the Helpdesk creates a ticket from an email, the Helpdesk shall give it the priority Normal.
**Rationale:** An email does not state a priority; staff change it when needed.
**Depends on:** REQ-039, REQ-066

#### Acceptance criteria

- **AC-067-1:** WHEN the Helpdesk creates a ticket from an email whose subject line contains the word "urgent" THEN the Helpdesk SHALL give the ticket the priority Normal

### REQ-068: Product of an email ticket

**Statement:** When the Helpdesk creates a ticket from an email, the Helpdesk shall set its product only if the active contracts of the ticket's customer cover exactly one product on the day of its receipt time.
**Rationale:** An email does not name a product; it is certain only when the customer has a single covered product, and otherwise the ticket waits in the triage queue.
**Depends on:** REQ-043, REQ-052, REQ-066

#### Acceptance criteria

- **AC-068-1:** WHEN the Helpdesk creates a ticket from an email AND the active contracts of the ticket's customer cover only the product "Ledger" on the day of its receipt time THEN the Helpdesk SHALL set the product of the ticket to "Ledger"
- **AC-068-2:** WHEN the Helpdesk creates a ticket from an email AND the active contracts of the ticket's customer cover two products on the day of its receipt time THEN the Helpdesk SHALL NOT set the product of the ticket
- **AC-068-3:** WHEN the Helpdesk creates a ticket from an email AND no active contract of the ticket's customer covers any product on the day of its receipt time THEN the Helpdesk SHALL NOT set the product of the ticket

### REQ-069: Team leads told of tickets in the triage queue

**Statement:** When a ticket enters the triage queue, the Helpdesk shall send a staff notice to every team lead.
**Rationale:** A ticket in the triage queue belongs to no team until a team lead sets its product.
**Depends on:** REQ-021, REQ-068

#### Acceptance criteria

- **AC-069-1:** WHEN the Helpdesk creates a ticket without a product AND there are three team leads THEN the Helpdesk SHALL send a staff notice naming the ticket to each of the three team leads
- **AC-069-2:** WHEN the Helpdesk creates a ticket with a product THEN the Helpdesk SHALL NOT send a staff notice about the triage queue

### REQ-070: Product set in the triage queue

**Statement:** The Helpdesk shall allow only team leads to set the product of a ticket in the triage queue.
**Rationale:** Team leads know the products well enough to send the ticket to the right team queue.
**Depends on:** REQ-014, REQ-068

#### Acceptance criteria

- **AC-070-1:** WHEN a team lead sets the product of a ticket in the triage queue THEN the Helpdesk SHALL move the ticket into the team queue of the team that owns the product's product line
- **AC-070-2:** WHEN a team lead of one team sets the product of a ticket in the triage queue to a product of another team's product line THEN the Helpdesk SHALL move the ticket into the team queue of the other team
- **AC-070-3:** WHEN an agent who is not a team lead tries to set the product of a ticket in the triage queue THEN the Helpdesk SHALL NOT set the product

### REQ-071: Email without a subject

**Statement:** When the Helpdesk creates a ticket from an email with an empty subject line, the Helpdesk shall give the ticket the subject "(no subject)".
**Rationale:** Every ticket needs a subject, and an email is never refused for lacking one.
**Depends on:** REQ-066

#### Acceptance criteria

- **AC-071-1:** WHEN the Helpdesk creates a ticket from an email with an empty subject line THEN the Helpdesk SHALL give the ticket the subject "(no subject)"
- **AC-071-2:** WHEN the Helpdesk creates a ticket from an email with the subject line "Export fails" THEN the Helpdesk SHALL NOT give the ticket the subject "(no subject)"

### REQ-072: Attachments of an email

**Statement:** When the Helpdesk creates a ticket or a customer reply from an email, the Helpdesk shall keep, in the email's order, the first 10 attachments of at most 25 MB each and leave out the others.
**Rationale:** An email is never refused for its attachments, but the same limits apply as in the portal.
**Depends on:** REQ-066, REQ-076

#### Acceptance criteria

- **AC-072-1:** WHEN the Helpdesk creates a ticket from an email with 10 attachments of 25 MB each THEN the Helpdesk SHALL keep all 10 attachments
- **AC-072-2:** WHEN the Helpdesk creates a ticket from an email with 11 attachments of 1 MB each THEN the Helpdesk SHALL keep the first 10 AND SHALL leave out the 11th
- **AC-072-3:** WHEN the Helpdesk adds a customer reply from an email whose first attachment has 25 MB and 1 byte and whose second has 2 MB THEN the Helpdesk SHALL leave out the first attachment AND SHALL keep the second

### REQ-073: Acknowledgement of a new ticket

**Statement:** When the Helpdesk creates a ticket, the Helpdesk shall send an acknowledgement to the email address of its requester.
**Rationale:** The requester knows at once that the request has arrived and which ticket number it has.
**Depends on:** REQ-064

#### Acceptance criteria

- **AC-073-1:** WHEN the Helpdesk creates a ticket from the portal or from an email THEN the Helpdesk SHALL send an acknowledgement with the ticket number, subject and priority to the requester's email address
- **AC-073-2:** WHEN the Helpdesk sends an acknowledgement THEN the Helpdesk SHALL NOT count it as the first response of the ticket
- **AC-073-3:** WHEN the Helpdesk adds a customer reply to a ticket THEN the Helpdesk SHALL NOT send an acknowledgement

### REQ-074: Left-out attachments in the acknowledgement

**Statement:** If the Helpdesk left out attachments of the email that raised a ticket, then the Helpdesk shall name them in the acknowledgement.
**Rationale:** The requester learns which files did not arrive and can send them in another way.
**Depends on:** REQ-072, REQ-073

#### Acceptance criteria

- **AC-074-1:** WHEN the Helpdesk left out the attachment "trace.zip" of the email that raised a ticket THEN the Helpdesk SHALL name "trace.zip" in the acknowledgement
- **AC-074-2:** WHEN the Helpdesk left out no attachment of the email that raised a ticket THEN the Helpdesk SHALL NOT name any attachment as left out in the acknowledgement

### REQ-075: Ticket number in email subjects

**Statement:** The Helpdesk shall put the ticket number in the subject line of every email it sends about a ticket.
**Rationale:** A customer user who answers such an email adds a customer reply to the right ticket.
**Depends on:** REQ-064

#### Acceptance criteria

- **AC-075-1:** WHEN the Helpdesk sends an acknowledgement for the ticket T-1234 THEN the Helpdesk SHALL put "[T-1234]" in its subject line

### REQ-076: Customer reply by email

**Statement:** When an email reaches the support address whose subject line holds the ticket number of an open ticket and whose sender is the ticket's requester or an active support contact of the ticket's customer, the Helpdesk shall add the email to that ticket as a customer reply.
**Rationale:** Customers answer agents by replying to the Helpdesk's emails, and the conversation stays in one ticket.
**Depends on:** REQ-025, REQ-075

#### Acceptance criteria

- **AC-076-1:** WHEN the requester of the open ticket T-1234 sends an email with "[T-1234]" in its subject line THEN the Helpdesk SHALL add the email to T-1234 as a customer reply
- **AC-076-2:** WHEN an active support contact of the ticket's customer sends an email with "[T-1234]" in its subject line AND T-1234 is an open ticket THEN the Helpdesk SHALL add the email to T-1234 as a customer reply
- **AC-076-3:** WHEN a customer user of the ticket's customer who is neither the requester nor a support contact sends an email with "[T-1234]" in its subject line THEN the Helpdesk SHALL NOT add the email to T-1234
- **AC-076-4:** WHEN a customer user of another customer sends an email with "[T-1234]" in its subject line THEN the Helpdesk SHALL NOT add the email to T-1234

### REQ-077: Email to a closed ticket

**Statement:** When the requester of a closed ticket or an active support contact of its customer sends an email whose subject line holds the ticket number of that closed ticket, the Helpdesk shall create a new ticket from the email that refers to the closed ticket.
**Rationale:** A closed ticket can no longer change, but the customer's message must not be lost.
**Depends on:** REQ-066, REQ-076

#### Acceptance criteria

- **AC-077-1:** WHEN the requester of the closed ticket T-1234 sends an email with "[T-1234]" in its subject line THEN the Helpdesk SHALL create a new ticket that refers to T-1234
- **AC-077-2:** WHEN the requester of the closed ticket T-1234 sends an email with "[T-1234]" in its subject line THEN the Helpdesk SHALL NOT change T-1234

### REQ-078: Customer replies from requester and support contacts only

**Statement:** If a customer user who is neither the requester of a ticket nor a support contact of the ticket's customer tries to add a customer reply to it in the portal, then the Helpdesk shall refuse the customer reply.
**Rationale:** A ticket is the requester's conversation with support, overseen by the customer's support contacts.
**Depends on:** REQ-025

#### Acceptance criteria

- **AC-078-1:** WHEN the requester of an open ticket adds a customer reply to it in the portal THEN the Helpdesk SHALL add the customer reply
- **AC-078-2:** WHEN a support contact of the ticket's customer adds a customer reply to an open ticket in the portal THEN the Helpdesk SHALL add the customer reply
- **AC-078-3:** WHEN a customer user who is neither the requester nor a support contact tries to add a customer reply to a ticket in the portal THEN the Helpdesk SHALL NOT add the customer reply

### REQ-079: Email from an unknown sender

**Statement:** When an email from an unknown sender reaches the support address, the Helpdesk shall keep it as a held email without creating a ticket.
**Rationale:** Only registered customer users may raise tickets, but an email from a new member of a customer's staff must not be lost.
**Depends on:** REQ-023

#### Acceptance criteria

- **AC-079-1:** WHEN an email from an address that belongs to no customer user reaches the support address THEN the Helpdesk SHALL keep it as a held email AND SHALL NOT create a ticket
- **AC-079-2:** WHEN an email from the address of a deactivated customer user reaches the support address THEN the Helpdesk SHALL keep it as a held email
- **AC-079-3:** WHEN the Helpdesk keeps an email as a held email THEN the Helpdesk SHALL NOT send an acknowledgement or any other email to its sender

### REQ-080: Held emails reviewed by administrators

**Statement:** The Helpdesk shall allow only administrators to see and act on held emails.
**Rationale:** Deciding who may raise tickets for a customer is an administrator's work.
**Depends on:** REQ-001, REQ-079

#### Acceptance criteria

- **AC-080-1:** WHEN an administrator opens the list of held emails THEN the Helpdesk SHALL show every held email with its sender, subject line and the moment it reached the support address
- **AC-080-2:** WHEN a staff user who is not an administrator tries to open the list of held emails THEN the Helpdesk SHALL NOT show it

### REQ-081: Sender of a held email registered

**Statement:** When an administrator registers the sender of a held email as a customer user of a customer, the Helpdesk shall create a ticket from the held email with the new customer user as its requester.
**Rationale:** The new customer user's request is handled as if the sender had been registered when the email arrived.
**Depends on:** REQ-027, REQ-065, REQ-066, REQ-080

#### Acceptance criteria

- **AC-081-1:** WHEN an administrator registers the sender of a held email as a customer user of "Acme Logistics" THEN the Helpdesk SHALL create a ticket of "Acme Logistics" from the email with the new customer user as requester AND SHALL remove the email from the held emails
- **AC-081-2:** WHEN an administrator registers the sender of a held email THEN the Helpdesk SHALL send the new customer user an invitation and an acknowledgement

### REQ-082: Held email discarded

**Statement:** When an administrator discards a held email, the Helpdesk shall delete it without telling its sender.
**Rationale:** Spam and misdirected emails are removed without answering them.
**Depends on:** REQ-080

#### Acceptance criteria

- **AC-082-1:** WHEN an administrator discards a held email THEN the Helpdesk SHALL remove it from the held emails AND SHALL NOT create a ticket from it
- **AC-082-2:** WHEN an administrator discards a held email THEN the Helpdesk SHALL NOT send any email to its sender

### REQ-083: Automatic emails set aside

**Statement:** When an automatic email reaches the support address, the Helpdesk shall neither create a ticket, a customer reply nor a held email from it nor answer it.
**Rationale:** Out-of-office replies and delivery failures must not make junk tickets or start mail loops.
**Depends on:** none

#### Acceptance criteria

- **AC-083-1:** WHEN an automatic email from an active customer user with "[T-1234]" in its subject line reaches the support address THEN the Helpdesk SHALL NOT add it to T-1234 AND SHALL NOT send any email in answer
- **AC-083-2:** WHEN an automatic email from an unknown sender reaches the support address THEN the Helpdesk SHALL NOT keep it as a held email AND SHALL NOT create a ticket

### REQ-084: Log of automatic emails

**Statement:** The Helpdesk shall keep every automatic email that reaches the support address in a log that only administrators can read.
**Rationale:** An administrator can check that no real request was mistaken for an automatic email.
**Depends on:** REQ-083

#### Acceptance criteria

- **AC-084-1:** WHEN an automatic email reaches the support address THEN the Helpdesk SHALL add it to the log of automatic emails
- **AC-084-2:** WHEN a staff user who is not an administrator tries to read the log of automatic emails THEN the Helpdesk SHALL NOT show it
