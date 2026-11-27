---
feature: shop-onboarding
requirements: [REQ-214, REQ-215, REQ-216, REQ-217, REQ-218, REQ-219, REQ-220, REQ-221, REQ-222, REQ-223, REQ-224, REQ-225, REQ-226, REQ-227, REQ-228, REQ-229, REQ-230, REQ-231]
depends_on_features: [shop-setup, client-sign-in, booking-confirmation, payment-provider, shop-subscription]
---

# Shop onboarding

The platform operator creates each shop with its booking page address and invites its first shop owner; shop owners then invite their managers and mechanics. Every staff account holds one role in one shop and signs in with a one-time code sent to its own email address. Shop owners can do everything a manager does, and remove staff, never the last shop owner nor a mechanic with open bookings. The platform operator works through operator accounts and sees shops but not their clients.

### REQ-214: Platform operator creates a shop

**Statement:** When the platform operator creates a shop with its name, address, phone number, booking page address, subscription plan, and the full name and email address of its first shop owner, ShopWorks shall create the shop and send the first shop owner a staff invitation.
**Rationale:** Every shop is set up by the platform operator, and its owner takes over from there.
**Depends on:** REQ-219, REQ-232

#### Acceptance criteria

- **AC-214-1:** WHEN the platform operator creates the shop "Kwik Garage" with the booking page address kwik-garage and the first shop owner Olivia THEN ShopWorks SHALL create the shop AND send Olivia a staff invitation as shop owner
- **AC-214-2:** WHEN the platform operator leaves out the name, address, phone number, booking page address, subscription plan or the first shop owner's full name or email address THEN ShopWorks SHALL refuse AND name what is missing
- **AC-214-3:** WHEN anyone other than the platform operator tries to create a shop THEN ShopWorks SHALL refuse

### REQ-215: Booking page address

**Statement:** ShopWorks shall accept as a booking page address only 3 to 40 lowercase letters, digits and hyphens that no other shop has, and shall not let anyone change it afterwards.
**Rationale:** The address is printed and shared by the shop, so it must be unique and stable.
**Depends on:** REQ-214

#### Acceptance criteria

- **AC-215-1:** WHEN the platform operator gives the booking page address kwk or one of 40 characters THEN ShopWorks SHALL accept it
- **AC-215-2:** WHEN the platform operator gives a booking page address of 2 or of 41 characters THEN ShopWorks SHALL refuse it and give the limits
- **AC-215-3:** WHEN the platform operator gives a booking page address with a capital letter, a space or another character THEN ShopWorks SHALL refuse it
- **AC-215-4:** WHEN the platform operator gives a booking page address that another shop has THEN ShopWorks SHALL refuse it
- **AC-215-5:** WHEN a shop has been created THEN ShopWorks SHALL NOT offer anyone a way to change its booking page address

### REQ-216: Booking page before the first bookable service

**Statement:** While a shop has no bookable service, ShopWorks shall show on its booking page the shop profile and that the shop is not taking bookings yet.
**Rationale:** A client who follows the link early is not left with an empty page.
**Depends on:** REQ-007, REQ-023

#### Acceptance criteria

- **AC-216-1:** WHEN a client opens the booking page of a shop with no bookable service THEN ShopWorks SHALL show its shop profile AND that it is not taking bookings yet
- **AC-216-2:** WHEN the shop gets its first bookable service THEN ShopWorks SHALL show the service AND SHALL NOT say that the shop is not taking bookings

### REQ-217: One role in one shop

**Statement:** ShopWorks shall give every staff account exactly one role, shop owner, manager or mechanic, in exactly one shop.
**Rationale:** Each account's rights are plain at a glance; a person with two roles uses two accounts.
**Depends on:** none

#### Acceptance criteria

- **AC-217-1:** WHEN a staff account is created THEN it SHALL have exactly one role in exactly one shop
- **AC-217-2:** WHEN a shop owner tries to give an existing staff account a second role or a second shop THEN ShopWorks SHALL refuse

### REQ-218: One staff account per email address

**Statement:** If a staff invitation is for an email address that another staff account or another open staff invitation already has, then ShopWorks shall refuse it.
**Rationale:** Sign-in by email must lead to exactly one staff account.
**Depends on:** REQ-219

#### Acceptance criteria

- **AC-218-1:** WHEN a shop owner invites mark@kwik.co.uk AND a staff account of any shop has that email address THEN ShopWorks SHALL refuse the staff invitation
- **AC-218-2:** WHEN a shop owner invites mark@kwik.co.uk AND an open staff invitation has that email address THEN ShopWorks SHALL refuse the staff invitation
- **AC-218-3:** WHEN a shop owner invites an email address that is a contact on a client account but on no staff account or open staff invitation THEN ShopWorks SHALL send the staff invitation

### REQ-219: Invite staff

**Statement:** ShopWorks shall let a shop owner invite a person to their shop with a full name, an email address and one role, by sending a staff invitation to that email address.
**Rationale:** Shop owners build their own team.
**Depends on:** REQ-217

#### Acceptance criteria

- **AC-219-1:** WHEN a shop owner invites Mark with the email address mark@kwik.co.uk as a manager THEN ShopWorks SHALL send a staff invitation to mark@kwik.co.uk
- **AC-219-2:** WHEN a manager or a mechanic tries to invite someone THEN ShopWorks SHALL refuse

### REQ-220: Accept a staff invitation

**Statement:** When a person opens a staff invitation link within 7 days of its sending and confirms a one-time code sent to its email address, ShopWorks shall create the staff account with the invitation's full name, email address, role and shop.
**Rationale:** Only the holder of the email address can take up the invitation.
**Depends on:** REQ-040, REQ-219

#### Acceptance criteria

- **AC-220-1:** WHEN Mark opens the staff invitation link sent to Mark 6 days 23 hours after it was sent AND confirms the one-time code THEN ShopWorks SHALL create Mark's staff account as a manager of the shop
- **AC-220-2:** WHEN a staff invitation link is opened 7 days after it was sent THEN ShopWorks SHALL refuse it AND say that the shop owner can send a new one
- **AC-220-3:** WHEN a staff invitation has been accepted AND its link is opened again THEN ShopWorks SHALL refuse it
- **AC-220-4:** WHEN a person opens a staff invitation link but does not confirm the one-time code THEN ShopWorks SHALL NOT create the staff account

### REQ-221: Cancel or resend a staff invitation

**Statement:** ShopWorks shall let the sender of an open staff invitation, or any shop owner of the shop, cancel it or send it again with a new link.
**Rationale:** Invitations go astray or are sent to the wrong person.
**Depends on:** REQ-214, REQ-219

#### Acceptance criteria

- **AC-221-1:** WHEN a shop owner cancels an open staff invitation THEN ShopWorks SHALL refuse its link from then on
- **AC-221-2:** WHEN a shop owner sends a staff invitation again THEN ShopWorks SHALL send a new link valid for 7 days AND refuse the earlier link
- **AC-221-3:** WHEN the platform operator sends the first shop owner's staff invitation again THEN ShopWorks SHALL send a new link valid for 7 days

### REQ-222: Staff and operator sign-in

**Statement:** ShopWorks shall let staff and the platform operator sign in only with their email address and a one-time code sent to it, under the same rules for one-time codes as clients.
**Rationale:** No passwords to forget or leak, and one set of rules for all sign-ins.
**Depends on:** REQ-040, REQ-041, REQ-042, REQ-043, REQ-044, REQ-045, REQ-046

#### Acceptance criteria

- **AC-222-1:** WHEN a manager signs in with their email address and the correct one-time code THEN ShopWorks SHALL sign them in to their staff account
- **AC-222-2:** WHEN a mechanic enters a one-time code 10 minutes 1 second after it was sent THEN ShopWorks SHALL refuse it
- **AC-222-3:** WHEN someone asks to sign in as staff with an email address that has no staff account THEN ShopWorks SHALL NOT sign them in

### REQ-223: Staff session length

**Statement:** ShopWorks shall end a staff or operator session 12 hours after sign-in, when the browser closes, or after 60 minutes without activity, whichever comes first.
**Rationale:** Garage computers are shared, but a working day needs no repeated sign-in.
**Depends on:** REQ-222

#### Acceptance criteria

- **AC-223-1:** WHEN a manager signed in at 07:00 and has kept working THEN ShopWorks SHALL keep the session at 18:59 AND end it at 19:00
- **AC-223-2:** WHEN a mechanic does nothing for 60 minutes THEN ShopWorks SHALL end the session
- **AC-223-3:** WHEN a mechanic acts 59 minutes after their last action THEN ShopWorks SHALL keep the session
- **AC-223-4:** WHEN a manager closes the browser THEN ShopWorks SHALL end the session

### REQ-224: Remove a staff account

**Statement:** When a shop owner removes a staff account of their shop, ShopWorks shall remove it and end its sessions at once.
**Rationale:** Someone who has left the shop loses access immediately.
**Depends on:** REQ-217

#### Acceptance criteria

- **AC-224-1:** WHEN a shop owner removes the staff account of a manager who is signed in THEN ShopWorks SHALL remove it AND end the manager's session at once
- **AC-224-2:** WHEN a manager or a mechanic tries to remove a staff account THEN ShopWorks SHALL refuse

### REQ-225: Last shop owner

**Statement:** ShopWorks shall not let anyone remove the last shop owner of a shop.
**Rationale:** Every shop must keep someone who can manage it.
**Depends on:** REQ-224

#### Acceptance criteria

- **AC-225-1:** WHEN a shop has two shop owners AND one removes the other THEN ShopWorks SHALL remove that staff account
- **AC-225-2:** WHEN a shop has one shop owner AND someone tries to remove that staff account THEN ShopWorks SHALL refuse

### REQ-226: Mechanic with open bookings

**Statement:** If a shop owner removes a mechanic who is the mechanic of an open booking, then ShopWorks shall refuse and list those bookings.
**Rationale:** No open booking may be left without a mechanic; a manager gives them to another mechanic first.
**Depends on:** REQ-105, REQ-224

#### Acceptance criteria

- **AC-226-1:** WHEN the mechanic Max is the mechanic of two open bookings AND a shop owner removes Max THEN ShopWorks SHALL refuse AND list both bookings
- **AC-226-2:** WHEN the mechanic Max is the mechanic of no open booking THEN ShopWorks SHALL let a shop owner remove Max

### REQ-227: Removed staff on past records

**Statement:** When a staff account is removed, ShopWorks shall keep its full name on the records it made.
**Rationale:** The shop's history still shows who did what.
**Depends on:** REQ-137, REQ-224

#### Acceptance criteria

- **AC-227-1:** WHEN the manager Mark recorded a job status change and Mark's staff account is later removed THEN ShopWorks SHALL still show the change as made by Mark

### REQ-228: Shop owners act as managers

**Statement:** ShopWorks shall let a shop owner see and do everything that ShopWorks lets the managers of their shop see and do.
**Rationale:** In a small shop the owner often runs the bookings.
**Depends on:** REQ-067

#### Acceptance criteria

- **AC-228-1:** WHEN a shop owner opens a booking of their shop THEN ShopWorks SHALL show the same details, client contacts and amounts that it shows a manager
- **AC-228-2:** WHEN a shop owner confirms a booking or records a counter payment THEN ShopWorks SHALL accept it as it would from a manager

### REQ-229: What the platform operator sees

**Statement:** ShopWorks shall show the platform operator the list of shops with their shop setup, staff accounts and whether they have a payment account, and shall not show the platform operator clients or bookings beyond what moving a car needs.
**Rationale:** The operator supports shops without access to their clients' personal details.
**Depends on:** REQ-060, REQ-187

#### Acceptance criteria

- **AC-229-1:** WHEN the platform operator opens a shop THEN ShopWorks SHALL show its shop setup, staff accounts and whether it has a payment account
- **AC-229-2:** WHEN the platform operator opens a shop THEN ShopWorks SHALL NOT show its bookings or its clients' details
- **AC-229-3:** WHEN the platform operator moves a car THEN ShopWorks SHALL show only the car's registration number, whether it has an open booking, and the full names of the two client accounts

### REQ-230: Operator accounts

**Statement:** ShopWorks shall let an operator account add and remove other operator accounts, and shall not let anyone remove the last operator account.
**Rationale:** The platform operator's team changes, but the platform always keeps someone in charge.
**Depends on:** REQ-222

#### Acceptance criteria

- **AC-230-1:** WHEN an operator account adds an operator account with an email address THEN ShopWorks SHALL let that email address sign in as the platform operator
- **AC-230-2:** WHEN there are two operator accounts AND one removes the other THEN ShopWorks SHALL remove it AND end its sessions
- **AC-230-3:** WHEN there is one operator account AND someone tries to remove it THEN ShopWorks SHALL refuse

### REQ-231: Separate kinds of account

**Statement:** ShopWorks shall keep client accounts, staff accounts and operator accounts separate, even when they use the same email address.
**Rationale:** A mechanic who also books their own car keeps their private bookings apart from their work.
**Depends on:** REQ-047, REQ-217, REQ-230

#### Acceptance criteria

- **AC-231-1:** WHEN mark@kwik.co.uk is both a contact of a client account and the email address of a staff account AND Mark signs in as staff THEN ShopWorks SHALL show the staff account only
- **AC-231-2:** WHEN Mark signs in as a client with mark@kwik.co.uk THEN ShopWorks SHALL show the client account only
