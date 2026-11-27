---
feature: customer-accounts
requirements: [REQ-022, REQ-023, REQ-024, REQ-025, REQ-026, REQ-027, REQ-028, REQ-029, REQ-030, REQ-031, REQ-032, REQ-033, REQ-034, REQ-035, REQ-036, REQ-037, REQ-038]
depends_on_features: [support-organization]
---

# Customer accounts

Customer accounts are the customers' side of the Helpdesk: the customers, their customer users and the support contacts who oversee each customer's support. They decide who may sign in to the portal and which customer a ticket comes from.

### REQ-022: Customer user of one customer

**Statement:** The Helpdesk shall keep every customer user with exactly one customer.
**Rationale:** Every ticket a customer user raises must come from one known customer.
**Depends on:** none

#### Acceptance criteria

- **AC-022-1:** WHEN an administrator registers a customer user for one customer THEN the Helpdesk SHALL save the customer user with that customer
- **AC-022-2:** WHEN an administrator registers a customer user without a customer THEN the Helpdesk SHALL NOT save the customer user
- **AC-022-3:** WHEN an administrator tries to add a customer user to a second customer THEN the Helpdesk SHALL NOT save the change

### REQ-023: Unique customer user email address

**Statement:** The Helpdesk shall keep the email address of every customer user unique among customer users.
**Rationale:** An incoming email and a portal sign-in must each lead to exactly one customer user.
**Depends on:** REQ-022

#### Acceptance criteria

- **AC-023-1:** WHEN a customer user is registered with an email address no other customer user has THEN the Helpdesk SHALL save the customer user
- **AC-023-2:** WHEN a customer user is registered with an email address that another customer user already has, at the same or another customer THEN the Helpdesk SHALL NOT save the customer user

### REQ-024: Customers changed by administrators

**Statement:** If a staff user who is not an administrator tries to create, change or deactivate a customer or a customer user, then the Helpdesk shall refuse the change.
**Rationale:** Customer accounts decide who may raise tickets; among staff users only administrators may change them.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-024-1:** WHEN an administrator creates a customer THEN the Helpdesk SHALL save the customer
- **AC-024-2:** WHEN a staff user who holds only the agent role tries to register a customer user THEN the Helpdesk SHALL NOT register the customer user

### REQ-025: Support contacts manage their customer's users

**Statement:** The Helpdesk shall allow a support contact to manage the customer users of the support contact's own customer in the portal.
**Rationale:** Customers keep their own staff list current without asking the company: a support contact registers and deactivates customer users and names and removes support contacts.
**Depends on:** REQ-022

#### Acceptance criteria

- **AC-025-1:** WHEN a support contact registers a customer user in the portal THEN the Helpdesk SHALL save the customer user with the support contact's customer
- **AC-025-2:** WHEN a support contact names another customer user of the same customer a support contact THEN the Helpdesk SHALL make that customer user a support contact
- **AC-025-3:** WHEN a support contact tries to deactivate a customer user of another customer THEN the Helpdesk SHALL NOT deactivate the customer user
- **AC-025-4:** WHEN a customer user who is not a support contact tries to register a customer user THEN the Helpdesk SHALL NOT register the customer user

### REQ-026: At least one support contact

**Statement:** The Helpdesk shall keep at least one active customer user as support contact for every customer that is not a deactivated customer.
**Rationale:** Someone at the customer must always be able to see all its tickets and manage its customer users.
**Depends on:** REQ-025

#### Acceptance criteria

- **AC-026-1:** WHEN an administrator creates a customer with one support contact THEN the Helpdesk SHALL save the customer
- **AC-026-2:** WHEN an administrator creates a customer without a support contact THEN the Helpdesk SHALL NOT save the customer
- **AC-026-3:** WHEN a customer has two support contacts AND one of them is removed as support contact THEN the Helpdesk SHALL keep the other as support contact
- **AC-026-4:** WHEN anyone tries to remove or deactivate the only support contact of a customer THEN the Helpdesk SHALL NOT make the change

### REQ-027: Invitation of a new customer user

**Statement:** When a customer user is registered, the Helpdesk shall send an invitation to the customer user's email address.
**Rationale:** The customer user sets their own portal password; nobody else ever knows it.
**Depends on:** REQ-023

#### Acceptance criteria

- **AC-027-1:** WHEN a customer user is registered THEN the Helpdesk SHALL send an invitation with a link to set a password to the customer user's email address
- **AC-027-2:** WHEN a customer user is registered THEN the Helpdesk SHALL NOT let the person who registered the customer user set or see the customer user's password

### REQ-028: Invitation valid for 7 days

**Statement:** The Helpdesk shall accept the link of an invitation once, within 7 days after the invitation was sent.
**Rationale:** An unused link must not stay usable forever; a customer user whose invitation has expired asks for a password reset link instead.
**Depends on:** REQ-027

#### Acceptance criteria

- **AC-028-1:** WHEN a customer user opens the link of an invitation 6 days and 23 hours after it was sent THEN the Helpdesk SHALL let the customer user set a password
- **AC-028-2:** WHEN a customer user opens the link of an invitation 7 days and 1 minute after it was sent THEN the Helpdesk SHALL NOT let the customer user set a password
- **AC-028-3:** WHEN a customer user has already set a password with the link of an invitation AND opens the link again THEN the Helpdesk SHALL NOT let the customer user set a password

### REQ-029: Password of at least 12 characters

**Statement:** The Helpdesk shall accept as portal password only a password of at least 12 characters.
**Rationale:** Short passwords are easy to guess.
**Depends on:** none

#### Acceptance criteria

- **AC-029-1:** WHEN a customer user sets a password of 12 characters THEN the Helpdesk SHALL accept the password
- **AC-029-2:** WHEN a customer user sets a password of 11 characters THEN the Helpdesk SHALL NOT accept the password

### REQ-030: Portal sign-in

**Statement:** When an active customer user enters the customer user's email address and password in the portal, the Helpdesk shall sign the customer user in.
**Rationale:** Customer users follow and answer their tickets in the portal.
**Depends on:** REQ-023, REQ-029

#### Acceptance criteria

- **AC-030-1:** WHEN an active customer user enters the right email address and password THEN the Helpdesk SHALL sign the customer user in to the portal
- **AC-030-2:** WHEN a customer user enters a wrong password THEN the Helpdesk SHALL NOT sign the customer user in

### REQ-031: Deactivated customer users cannot sign in

**Statement:** If a deactivated customer user tries to sign in to the portal, then the Helpdesk shall refuse the sign-in.
**Rationale:** People who have left the customer, or whose customer has been deactivated, must lose access at once.
**Depends on:** REQ-030

#### Acceptance criteria

- **AC-031-1:** WHEN a deactivated customer user enters the right email address and password THEN the Helpdesk SHALL NOT sign the customer user in

### REQ-032: Password reset

**Statement:** When someone asks in the portal for a password reset for an email address, the Helpdesk shall send a password reset link to that address if it belongs to an active customer user.
**Rationale:** Customer users who forget their password, or whose invitation expired, regain access without help.
**Depends on:** REQ-023

#### Acceptance criteria

- **AC-032-1:** WHEN someone asks for a password reset for the email address of an active customer user THEN the Helpdesk SHALL send a password reset link to that address
- **AC-032-2:** WHEN someone asks for a password reset for an email address that belongs to no active customer user THEN the Helpdesk SHALL NOT send a password reset link
- **AC-032-3:** WHEN someone asks for a password reset THEN the Helpdesk SHALL show the same answer whether or not the email address belongs to an active customer user

### REQ-033: Password reset link valid for 1 hour

**Statement:** The Helpdesk shall accept a password reset link once and for 1 hour after it was sent.
**Rationale:** A reset link in a forgotten or forwarded email must not give access later.
**Depends on:** REQ-032

#### Acceptance criteria

- **AC-033-1:** WHEN a customer user opens a password reset link 59 minutes after it was sent THEN the Helpdesk SHALL let the customer user set a new password
- **AC-033-2:** WHEN a customer user opens a password reset link 61 minutes after it was sent THEN the Helpdesk SHALL NOT let the customer user set a new password
- **AC-033-3:** WHEN a customer user opens a password reset link that has already been used THEN the Helpdesk SHALL NOT let the customer user set a new password

### REQ-034: Lock after 5 failed sign-ins

**Statement:** When a customer user fails to sign in to the portal 5 times in a row, the Helpdesk shall make the customer user a locked customer user for 15 minutes.
**Rationale:** Guessing a password by many tries must be impractical.
**Depends on:** REQ-030

#### Acceptance criteria

- **AC-034-1:** WHEN a customer user has failed to sign in 4 times in a row AND then enters the right password THEN the Helpdesk SHALL sign the customer user in
- **AC-034-2:** WHEN a customer user fails to sign in for the 5th time in a row AND then enters the right password within 15 minutes THEN the Helpdesk SHALL NOT sign the customer user in
- **AC-034-3:** WHEN a customer user has been a locked customer user for 15 minutes AND enters the right password THEN the Helpdesk SHALL sign the customer user in
- **AC-034-4:** WHEN a customer user fails to sign in 4 times AND signs in successfully AND fails once more THEN the Helpdesk SHALL NOT make the customer user a locked customer user

### REQ-035: Deactivation instead of deletion

**Statement:** The Helpdesk shall deactivate customers and customer users instead of deleting them.
**Rationale:** Tickets keep a true history of who raised them and for which customer.
**Depends on:** none

#### Acceptance criteria

- **AC-035-1:** WHEN a customer user is deactivated THEN the Helpdesk SHALL keep the customer user's record and show the customer user as a deactivated customer user
- **AC-035-2:** WHEN an administrator opens a customer or a customer user THEN the Helpdesk SHALL NOT offer a way to delete it

### REQ-036: Open tickets of a deactivated customer user

**Statement:** When a customer user is deactivated, the Helpdesk shall keep every open ticket that the customer user raised.
**Rationale:** The problem the customer user reported still matters to the customer; its support contacts follow the ticket to the end.
**Depends on:** REQ-035

#### Acceptance criteria

- **AC-036-1:** WHEN a customer user who raised an open ticket is deactivated THEN the Helpdesk SHALL keep the ticket as an open ticket
- **AC-036-2:** WHEN a customer user who raised an open ticket is deactivated THEN the Helpdesk SHALL NOT close the ticket

### REQ-037: Customer users of a deactivated customer

**Statement:** When an administrator deactivates a customer, the Helpdesk shall deactivate every customer user of that customer.
**Rationale:** When the business relationship ends, nobody at the customer keeps access to the portal.
**Depends on:** REQ-035

#### Acceptance criteria

- **AC-037-1:** WHEN an administrator deactivates a customer with three active customer users THEN the Helpdesk SHALL make all three deactivated customer users
- **AC-037-2:** WHEN an administrator deactivates a customer THEN the Helpdesk SHALL NOT change the customer users of any other customer

### REQ-038: Tickets of a deactivated customer

**Statement:** When an administrator deactivates a customer, the Helpdesk shall close every open ticket of that customer.
**Rationale:** When the business relationship ends, no work is left open for the customer.
**Depends on:** REQ-035

#### Acceptance criteria

- **AC-038-1:** WHEN an administrator deactivates a customer with two open tickets THEN the Helpdesk SHALL make both closed tickets
- **AC-038-2:** WHEN an administrator deactivates a customer THEN the Helpdesk SHALL NOT close the tickets of any other customer
