---
feature: notifications
requirements: [REQ-198, REQ-199, REQ-200, REQ-201, REQ-203, REQ-204, REQ-205, REQ-206, REQ-207, REQ-208, REQ-209, REQ-210, REQ-211, REQ-212, REQ-213]
depends_on_features: [shop-setup, client-sign-in, booking, booking-confirmation, job-progress, extra-work, pickup-payment, booking-changes, payment-provider]
---

# Notifications

ShopWorks tells clients by SMS and email about every decision on their bookings, every answer it needs from them, the progress of the job and every amount paid or refunded, and reminds them before the visit at the reminder lead time the shop has set. Urgent notices go to both contacts, others by email; SMS waits for the morning at night. Shop staff are told in ShopWorks what needs them, and managers also by email about new requested bookings.

### REQ-198: Notices about booking decisions

**Statement:** When a booking of a client is made, confirmed, rejected, or rescheduled or cancelled by a manager, ShopWorks shall send the client a notice saying so, with the reason of a rejection or a cancellation.
**Rationale:** The client learns of every decision on their booking without having to check.
**Depends on:** REQ-091, REQ-100, REQ-102, REQ-107, REQ-108, REQ-179, REQ-180

#### Acceptance criteria

- **AC-198-1:** WHEN a client makes a booking THEN ShopWorks SHALL send them a notice that the booking was received and waits for confirmation
- **AC-198-2:** WHEN a manager confirms a booking THEN ShopWorks SHALL send the client a notice that it is confirmed
- **AC-198-3:** WHEN a booking is rejected by a manager or at its confirmation deadline THEN ShopWorks SHALL send the client a notice with the reason
- **AC-198-4:** WHEN a manager reschedules a booking THEN ShopWorks SHALL send the client a notice with the new visit time
- **AC-198-5:** WHEN a manager cancels a booking THEN ShopWorks SHALL send the client a notice with the reason
- **AC-198-6:** WHEN the client reschedules or cancels a booking themselves THEN ShopWorks SHALL NOT send them a notice about the change itself

### REQ-199: Notices that need an answer

**Statement:** When a manager gives or revises a cost estimate or sends extra work, ShopWorks shall send the client a notice asking for their answer.
**Rationale:** The job waits for the client's answer, so they must hear of it at once.
**Depends on:** REQ-111, REQ-115, REQ-140

#### Acceptance criteria

- **AC-199-1:** WHEN a manager gives a booking a cost estimate THEN ShopWorks SHALL send the client a notice asking them to accept or decline it
- **AC-199-2:** WHEN a manager revises a cost estimate THEN ShopWorks SHALL send the client a notice asking them to answer the new one
- **AC-199-3:** WHEN a manager sends extra work THEN ShopWorks SHALL send the client a notice asking them to approve or decline it

### REQ-200: Notices about the job

**Statement:** When a booking gets the job status waiting for parts or ready for pickup, ShopWorks shall send the client a notice saying so, with the expected parts date if there is one.
**Rationale:** The client knows when the job is held up and when to collect the car.
**Depends on:** REQ-124, REQ-128

#### Acceptance criteria

- **AC-200-1:** WHEN a booking gets the job status waiting for parts with the expected parts date 18 December 2026 THEN ShopWorks SHALL send the client a notice with that date
- **AC-200-2:** WHEN a booking gets the job status ready for pickup THEN ShopWorks SHALL send the client a notice that the car is ready
- **AC-200-3:** WHEN a booking gets the job status arrived or in progress THEN ShopWorks SHALL NOT send the client a notice

### REQ-201: Notices about money

**Statement:** When ShopWorks puts a receipt on a client account, ShopWorks shall send the client a notice with the receipt.
**Rationale:** The client has every payment and refund in their inbox.
**Depends on:** REQ-097, REQ-168

#### Acceptance criteria

- **AC-201-1:** WHEN a client pays a balance of £245.00 online THEN ShopWorks SHALL send them a notice with the receipt for £245.00
- **AC-201-2:** WHEN ShopWorks refunds a deposit paid after the booking hold ended THEN ShopWorks SHALL send the client a notice with the receipt for the refund AND that the visit time was released

### REQ-203: Visit reminder

**Statement:** When the visit time of a confirmed booking is the reminder lead time away, ShopWorks shall send the client one reminder of the visit.
**Rationale:** Reminders cut the number of clients who forget their visit.
**Depends on:** REQ-100, REQ-102, REQ-202

#### Acceptance criteria

- **AC-203-1:** WHEN the reminder lead time is 24 hours AND a confirmed booking has the visit time 16 December 2026 10:00 THEN ShopWorks SHALL send the client a reminder at 10:00 on 15 December 2026
- **AC-203-2:** WHEN a booking is still a requested booking at the time its reminder is due THEN ShopWorks SHALL NOT send a reminder for it
- **AC-203-3:** WHEN a booking is confirmed later than the reminder lead time before its visit time THEN ShopWorks SHALL NOT send a reminder for it
- **AC-203-4:** WHEN a reminded booking is rescheduled and confirmed again more than the reminder lead time before its new visit time THEN ShopWorks SHALL send one reminder for the new visit time
- **AC-203-5:** WHEN ShopWorks has sent the reminder for a visit time THEN ShopWorks SHALL NOT send another reminder for the same visit time

### REQ-204: Channels of client notices

**Statement:** ShopWorks shall send notices that need an answer, ready-for-pickup notices, reminders, and rejections, reschedules and cancellations by a manager by SMS and by email, and all other client notices by email only, to the contacts on the client account.
**Rationale:** Urgent notices reach the client wherever they look; the rest do not cost SMS.
**Depends on:** REQ-053, REQ-198, REQ-199, REQ-200, REQ-201, REQ-203

#### Acceptance criteria

- **AC-204-1:** WHEN a client account has a UK mobile number and an email address AND a manager sends extra work THEN ShopWorks SHALL send the notice by SMS and by email
- **AC-204-2:** WHEN a client account has a UK mobile number and an email address AND a booking is confirmed THEN ShopWorks SHALL send the notice by email only
- **AC-204-3:** WHEN a client account has only a UK mobile number THEN ShopWorks SHALL send every client notice by SMS
- **AC-204-4:** WHEN a client account has only an email address THEN ShopWorks SHALL send every client notice by email

### REQ-205: Content of a client notice

**Statement:** ShopWorks shall put in every client notice the shop's name, the car's registration number, the visit time, what happened, and a link to the booking in ShopWorks that opens after sign-in.
**Rationale:** The client sees at a glance which booking it is about and can act on it.
**Depends on:** REQ-068

#### Acceptance criteria

- **AC-205-1:** WHEN ShopWorks sends a notice about a booking at "Kwik Garage" for AB12CDE on 16 December 2026 at 10:00 THEN the notice SHALL contain "Kwik Garage", AB12CDE, 16 December 2026 10:00, what happened and a link to the booking
- **AC-205-2:** WHEN someone who is not signed in opens the link THEN ShopWorks SHALL ask them to sign in before showing the booking

### REQ-206: Notices on the client account

**Statement:** ShopWorks shall show every notice sent to a client on their client account, whether or not it was delivered.
**Rationale:** A notice the client missed in their inbox is still there in ShopWorks.
**Depends on:** REQ-198

#### Acceptance criteria

- **AC-206-1:** WHEN ShopWorks has sent a client three notices THEN ShopWorks SHALL show all three on the client account with their times
- **AC-206-2:** WHEN a notice could not be delivered THEN ShopWorks SHALL still show it on the client account

### REQ-207: No other messages to clients

**Statement:** ShopWorks shall send clients no messages other than one-time codes and notices about their bookings and payments.
**Rationale:** Booking notices are part of the service and cannot be turned off; ShopWorks sends no marketing.
**Depends on:** REQ-037, REQ-198

#### Acceptance criteria

- **AC-207-1:** WHEN ShopWorks sends a client a message THEN it SHALL be a one-time code the client asked for or a notice about one of their bookings or payments
- **AC-207-2:** WHEN nothing has happened to any booking or payment of a client AND they have asked for no one-time code THEN ShopWorks SHALL NOT send them any message

### REQ-208: SMS quiet hours

**Statement:** If a notice SMS would be sent between 21:00 and 08:00 UK time, then ShopWorks shall send it at 08:00 instead, except a one-time code and a reminder that would then arrive no earlier than its visit time.
**Rationale:** Clients are not woken by booking texts.
**Depends on:** REQ-204

#### Acceptance criteria

- **AC-208-1:** WHEN a notice SMS falls due at 20:59 THEN ShopWorks SHALL send it at once
- **AC-208-2:** WHEN a notice SMS falls due at 21:00 THEN ShopWorks SHALL send it at 08:00 the next morning
- **AC-208-3:** WHEN a notice SMS falls due at 07:59 THEN ShopWorks SHALL send it at 08:00
- **AC-208-4:** WHEN a notice falls due at 23:00 THEN ShopWorks SHALL send its email at once
- **AC-208-5:** WHEN a one-time code is asked for at 23:00 THEN ShopWorks SHALL send it at once
- **AC-208-6:** WHEN a reminder SMS falls due at 06:00 for a visit time of 08:00 THEN ShopWorks SHALL send it at once
- **AC-208-7:** WHEN a reminder SMS falls due at 06:30 for a visit time of 08:30 THEN ShopWorks SHALL send it at 08:00

### REQ-209: Undelivered notice

**Statement:** If a client notice cannot be delivered for 1 hour after it was first sent, then ShopWorks shall mark it as undelivered on the booking and show it to the managers of the shop.
**Rationale:** A manager can phone a client who did not get an important notice.
**Depends on:** REQ-204

#### Acceptance criteria

- **AC-209-1:** WHEN an SMS notice fails at first AND is delivered 50 minutes later THEN ShopWorks SHALL NOT mark it as undelivered
- **AC-209-2:** WHEN an SMS notice has still not been delivered 1 hour after it was first sent THEN ShopWorks SHALL mark it as undelivered on the booking AND show it to the managers
- **AC-209-3:** WHEN a notice is sent by SMS and email AND only the email is delivered THEN ShopWorks SHALL mark the SMS as undelivered

### REQ-210: Managers' list of things to act on

**Statement:** ShopWorks shall show the managers of a shop, in ShopWorks, an action list of new requested bookings, urgent requested bookings, clients' answers to cost estimates and extra work, reschedules and cancellations by clients, refunds to settle and undelivered notices.
**Rationale:** Managers see in one place everything that needs them.
**Depends on:** REQ-098, REQ-113, REQ-144, REQ-172, REQ-176, REQ-197, REQ-209

#### Acceptance criteria

- **AC-210-1:** WHEN a client declines extra work THEN ShopWorks SHALL add the answer to the managers' list of things to act on
- **AC-210-2:** WHEN a client cancels a booking THEN ShopWorks SHALL add the cancellation to the managers' list of things to act on
- **AC-210-3:** WHEN a refund to settle arises THEN ShopWorks SHALL add it to the managers' list of things to act on

### REQ-211: Emails to managers

**Statement:** When a requested booking is made or becomes urgent, ShopWorks shall send an email about it to every manager of the shop.
**Rationale:** Managers confirm bookings in time even when they are not looking at ShopWorks.
**Depends on:** REQ-098

#### Acceptance criteria

- **AC-211-1:** WHEN a client makes a booking at a shop with two managers THEN ShopWorks SHALL send an email to both managers
- **AC-211-2:** WHEN a requested booking's visit time comes within 24 hours THEN ShopWorks SHALL send every manager an email that it is urgent
- **AC-211-3:** WHEN a booking is urgent from the moment it is made THEN ShopWorks SHALL send each manager one email only

### REQ-212: Notices to mechanics

**Statement:** When a mechanic is given a booking or extra work they reported is answered, ShopWorks shall show the mechanic a notice in ShopWorks.
**Rationale:** Mechanics learn of new work and of the client's decisions without asking.
**Depends on:** REQ-105, REQ-144

#### Acceptance criteria

- **AC-212-1:** WHEN a manager gives the mechanic Max a booking THEN ShopWorks SHALL show Max a notice about it
- **AC-212-2:** WHEN a client approves extra work that Max reported THEN ShopWorks SHALL show Max a notice that it was approved

### REQ-213: No SMS to staff

**Statement:** ShopWorks shall not send notices to shop staff by SMS.
**Rationale:** Staff work in ShopWorks; SMS is kept for clients.
**Depends on:** REQ-210, REQ-211, REQ-212

#### Acceptance criteria

- **AC-213-1:** WHEN ShopWorks tells a manager or a mechanic about anything THEN ShopWorks SHALL NOT use SMS
