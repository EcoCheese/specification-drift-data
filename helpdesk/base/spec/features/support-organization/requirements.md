---
feature: support-organization
requirements: [REQ-001, REQ-002, REQ-003, REQ-004, REQ-005, REQ-006, REQ-007, REQ-008, REQ-009, REQ-010, REQ-011, REQ-012, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018, REQ-019, REQ-020, REQ-021]
depends_on_features: [none]
---

# Support organization

The support organization is the company's side of the Helpdesk: its staff users and their roles, its products grouped into product lines, and the teams that own those product lines. It decides who may sign in, who may do what, and which team queue a ticket belongs to.

### REQ-001: Staff roles

**Statement:** The Helpdesk shall give every staff user one or more of the roles agent, manager and administrator.
**Rationale:** One person may both work tickets and configure the Helpdesk, or both oversee support and configure it, without a second account.
**Depends on:** none

#### Acceptance criteria

- **AC-001-1:** WHEN an administrator saves a staff user with the manager and administrator roles THEN the Helpdesk SHALL record both roles for that staff user
- **AC-001-2:** WHEN an administrator saves a staff user with no role THEN the Helpdesk SHALL NOT save the staff user

### REQ-002: Combined rights

**Statement:** The Helpdesk shall grant a staff user the rights of every role that the staff user holds.
**Rationale:** Roles combine; a staff user should not have to switch accounts to use the rights of another role.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-002-1:** WHEN a staff user holds the agent and administrator roles THEN the Helpdesk SHALL allow the staff user both to be a team member and to change teams
- **AC-002-2:** WHEN a staff user holds only the manager role THEN the Helpdesk SHALL NOT allow the staff user to change teams

### REQ-003: Organization changed by administrators only

**Statement:** If a staff user who is not an administrator tries to create or change a staff user, a product, a product line or a team, then the Helpdesk shall refuse the change.
**Rationale:** The support organization decides access and ticket routing; only administrators may change it.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-003-1:** WHEN an administrator creates a product THEN the Helpdesk SHALL save the product
- **AC-003-2:** WHEN a staff user who holds only the agent role tries to create a team THEN the Helpdesk SHALL NOT create the team

### REQ-004: Unique staff email address

**Statement:** The Helpdesk shall keep the email address of every staff user unique among staff users.
**Rationale:** The email address links the person authenticated by the identity provider to exactly one staff user.
**Depends on:** none

#### Acceptance criteria

- **AC-004-1:** WHEN an administrator saves a staff user with an email address no other staff user has THEN the Helpdesk SHALL save the staff user
- **AC-004-2:** WHEN an administrator saves a staff user with an email address that another staff user already has THEN the Helpdesk SHALL NOT save the staff user

### REQ-005: Sign-in through the identity provider

**Statement:** The Helpdesk shall sign in staff users only through the identity provider.
**Rationale:** The company manages staff credentials in one place; the Helpdesk keeps no staff passwords.
**Depends on:** none

#### Acceptance criteria

- **AC-005-1:** WHEN a staff user opens the Helpdesk without being signed in THEN the Helpdesk SHALL send the staff user to the identity provider to sign in
- **AC-005-2:** WHEN a person tries to sign in to the Helpdesk as a staff user with an email address and a password THEN the Helpdesk SHALL NOT sign the person in

### REQ-006: Only active staff users sign in

**Statement:** If the identity provider authenticates a person whose email address is not that of an active staff user, then the Helpdesk shall refuse to sign the person in.
**Rationale:** Being known to the company's identity provider does not by itself give access to the Helpdesk; deactivation must end access at once.
**Depends on:** REQ-004, REQ-005

#### Acceptance criteria

- **AC-006-1:** WHEN the identity provider authenticates a person whose email address is that of an active staff user THEN the Helpdesk SHALL sign the person in as that staff user
- **AC-006-2:** WHEN the identity provider authenticates a person whose email address is that of no staff user THEN the Helpdesk SHALL NOT sign the person in
- **AC-006-3:** WHEN the identity provider authenticates a person whose email address is that of a deactivated staff user THEN the Helpdesk SHALL NOT sign the person in

### REQ-007: Deactivation instead of deletion

**Statement:** The Helpdesk shall deactivate staff users instead of deleting them.
**Rationale:** Tickets keep a true history of who worked on them.
**Depends on:** none

#### Acceptance criteria

- **AC-007-1:** WHEN an administrator deactivates a staff user THEN the Helpdesk SHALL keep the staff user's record and show the staff user as deactivated
- **AC-007-2:** WHEN an administrator looks for a way to delete a staff user THEN the Helpdesk SHALL NOT offer one

### REQ-008: Tickets of a deactivated staff user

**Statement:** When an administrator deactivates a staff user, the Helpdesk shall make every open ticket whose assignee is that staff user an unassigned ticket.
**Rationale:** No open ticket may stay with someone who can no longer work on it.
**Depends on:** REQ-007

#### Acceptance criteria

- **AC-008-1:** WHEN an administrator deactivates a staff user who is the assignee of two open tickets THEN the Helpdesk SHALL make both tickets unassigned tickets
- **AC-008-2:** WHEN an administrator deactivates a staff user AND another agent is the assignee of an open ticket THEN the Helpdesk SHALL NOT change the assignee of that ticket

### REQ-009: Team lead cannot be deactivated

**Statement:** If an administrator tries to deactivate a staff user who is the team lead of a team, then the Helpdesk shall refuse the deactivation.
**Rationale:** Every team must keep a team lead; the administrator first names another one.
**Depends on:** REQ-007, REQ-014

#### Acceptance criteria

- **AC-009-1:** WHEN an administrator tries to deactivate a staff user who is the team lead of a team THEN the Helpdesk SHALL NOT deactivate the staff user
- **AC-009-2:** WHEN an administrator deactivates a staff user who was the team lead of a team AND another team member has since been made its team lead THEN the Helpdesk SHALL deactivate the staff user

### REQ-010: Product in one product line

**Statement:** The Helpdesk shall keep every product in exactly one product line.
**Rationale:** The product line decides which team supports the product.
**Depends on:** none

#### Acceptance criteria

- **AC-010-1:** WHEN an administrator saves a product in one product line THEN the Helpdesk SHALL save the product
- **AC-010-2:** WHEN an administrator saves a product without a product line THEN the Helpdesk SHALL NOT save the product
- **AC-010-3:** WHEN an administrator tries to put a product in a second product line THEN the Helpdesk SHALL NOT save the change

### REQ-011: Product line owned by one team

**Statement:** The Helpdesk shall keep every product line owned by exactly one team.
**Rationale:** Every ticket with a product belongs to exactly one team queue; one team may own several product lines.
**Depends on:** none

#### Acceptance criteria

- **AC-011-1:** WHEN an administrator gives a team a second product line THEN the Helpdesk SHALL record that the team owns both product lines
- **AC-011-2:** WHEN an administrator saves a product line without an owning team THEN the Helpdesk SHALL NOT save the product line
- **AC-011-3:** WHEN an administrator tries to give a product line to a second team while it keeps its first THEN the Helpdesk SHALL NOT save the change

### REQ-012: Team members are agents

**Statement:** The Helpdesk shall allow only staff users who hold the agent role to be team members.
**Rationale:** Team members work the team's tickets, which is the right of the agent role.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-012-1:** WHEN an administrator adds a staff user who holds the agent role to a team THEN the Helpdesk SHALL make the staff user a team member
- **AC-012-2:** WHEN an administrator tries to add a staff user who does not hold the agent role to a team THEN the Helpdesk SHALL NOT make the staff user a team member
- **AC-012-3:** WHEN an administrator tries to remove the agent role from a staff user who is a team member THEN the Helpdesk SHALL NOT remove the role

### REQ-013: Membership of several teams

**Statement:** The Helpdesk shall allow an agent to be a team member of more than one team.
**Rationale:** Specialists may cover the product lines of several teams.
**Depends on:** REQ-012

#### Acceptance criteria

- **AC-013-1:** WHEN an administrator adds an agent who is a team member of one team to a second team THEN the Helpdesk SHALL make the agent a team member of both teams

### REQ-014: One team lead per team

**Statement:** The Helpdesk shall keep exactly one team lead for every team.
**Rationale:** Someone must always assign the team's tickets and receive the staff notices about them.
**Depends on:** none

#### Acceptance criteria

- **AC-014-1:** WHEN an administrator creates a team with one team lead THEN the Helpdesk SHALL save the team
- **AC-014-2:** WHEN an administrator creates a team without a team lead THEN the Helpdesk SHALL NOT save the team
- **AC-014-3:** WHEN an administrator makes another team member the team lead of a team THEN the Helpdesk SHALL make that team member its only team lead
- **AC-014-4:** WHEN an administrator makes a staff user the team lead of a second team THEN the Helpdesk SHALL keep the staff user as team lead of both teams

### REQ-015: Team lead is a team member

**Statement:** The Helpdesk shall allow only a team member of a team to be its team lead.
**Rationale:** The team lead also takes and works the team's tickets.
**Depends on:** REQ-012, REQ-014

#### Acceptance criteria

- **AC-015-1:** WHEN an administrator tries to make a staff user who is not a team member of a team its team lead THEN the Helpdesk SHALL NOT make the staff user team lead
- **AC-015-2:** WHEN an administrator tries to remove the team lead of a team from its team members THEN the Helpdesk SHALL NOT remove the team lead

### REQ-016: Tickets of an agent removed from a team

**Statement:** When an administrator removes an agent from a team, the Helpdesk shall make every ticket in that team queue whose assignee is that agent an unassigned ticket.
**Rationale:** An agent works only on the tickets of the teams the agent belongs to.
**Depends on:** REQ-012

#### Acceptance criteria

- **AC-016-1:** WHEN an administrator removes an agent from a team AND the agent is the assignee of a ticket in that team queue THEN the Helpdesk SHALL make the ticket an unassigned ticket
- **AC-016-2:** WHEN an administrator removes an agent from one team AND the agent is the assignee of a ticket in the team queue of another team the agent belongs to THEN the Helpdesk SHALL NOT change the assignee of that ticket

### REQ-017: Product line moved to another team

**Statement:** When an administrator moves a product line to another team, the Helpdesk shall make every open ticket for a product of that product line an unassigned ticket.
**Rationale:** The tickets move to the team queue of the new team, whose team lead decides who works on them.
**Depends on:** REQ-011

#### Acceptance criteria

- **AC-017-1:** WHEN an administrator moves a product line to another team AND an open ticket for a product of that product line has an assignee THEN the Helpdesk SHALL make the ticket an unassigned ticket in the team queue of the new team
- **AC-017-2:** WHEN an administrator moves a product line to another team THEN the Helpdesk SHALL NOT change the tickets for products of other product lines

### REQ-018: Team lead told of tickets back in the queue

**Statement:** When a ticket becomes an unassigned ticket because a staff user is deactivated, an agent is removed from a team or a product line is moved, the Helpdesk shall send a staff notice to the team lead of the team queue that holds the ticket.
**Rationale:** The team lead must give the ticket a new assignee without delay.
**Depends on:** REQ-008, REQ-016, REQ-017

#### Acceptance criteria

- **AC-018-1:** WHEN a ticket becomes an unassigned ticket because its assignee is deactivated THEN the Helpdesk SHALL send a staff notice naming the ticket to the team lead of its team queue
- **AC-018-2:** WHEN a ticket becomes an unassigned ticket because its product line is moved THEN the Helpdesk SHALL send the staff notice to the team lead of the new team
- **AC-018-3:** WHEN an administrator removes an agent who is the assignee of no ticket from a team THEN the Helpdesk SHALL NOT send a staff notice

### REQ-019: Retirement instead of deletion

**Statement:** The Helpdesk shall retire products instead of deleting them.
**Rationale:** Tickets keep referring to products that are no longer supported.
**Depends on:** none

#### Acceptance criteria

- **AC-019-1:** WHEN an administrator retires a product THEN the Helpdesk SHALL keep the product and show it as a retired product
- **AC-019-2:** WHEN an administrator looks for a way to delete a product THEN the Helpdesk SHALL NOT offer one

### REQ-020: Retired product not set on tickets

**Statement:** The Helpdesk shall not allow a retired product to be set as the product of a ticket.
**Rationale:** New support requests about a retired product are not accepted, while existing tickets about it are worked to the end.
**Depends on:** REQ-019

#### Acceptance criteria

- **AC-020-1:** WHEN anyone chooses the product of a ticket THEN the Helpdesk SHALL NOT offer retired products
- **AC-020-2:** WHEN an administrator retires a product AND an open ticket has that product THEN the Helpdesk SHALL keep the product of the ticket unchanged

### REQ-021: Staff notice delivery

**Statement:** When the Helpdesk sends a staff notice, the Helpdesk shall put it in the staff user's notification list and send it to the staff user's email address.
**Rationale:** Staff see notices whether or not they are signed in to the Helpdesk.
**Depends on:** REQ-004

#### Acceptance criteria

- **AC-021-1:** WHEN the Helpdesk sends a staff notice to a staff user THEN the Helpdesk SHALL add it to the staff user's notification list AND send it to the staff user's email address
- **AC-021-2:** WHEN the Helpdesk sends a staff notice to one staff user THEN the Helpdesk SHALL NOT add it to the notification list of any other staff user
