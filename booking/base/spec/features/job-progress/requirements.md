---
feature: job-progress
requirements: [REQ-118, REQ-119, REQ-120, REQ-121, REQ-122, REQ-123, REQ-124, REQ-125, REQ-126, REQ-127, REQ-128, REQ-129, REQ-130, REQ-131, REQ-132, REQ-133, REQ-134, REQ-135, REQ-136, REQ-137]
depends_on_features: [shop-setup, client-sign-in, booking, booking-confirmation, extra-work, shop-onboarding]
---

# Job progress

Once the car of a confirmed booking arrives, the booking moves through job statuses: arrived, in progress, waiting for parts and ready for pickup. A manager records the arrival and any cash deposit; the booking's mechanic records the work, and a manager may do so on the mechanic's behalf. Work starts only when the cost estimate is accepted and any cash deposit is paid. The client follows the status and its history; the mechanic sees the jobs assigned to them; a car that never arrives can be marked as a no-show.

### REQ-118: Job statuses

**Statement:** ShopWorks shall give a confirmed booking whose car has arrived exactly one job status out of arrived, in progress, waiting for parts and ready for pickup, until the booking is completed.
**Rationale:** Staff and client share one view of where the car is in the work.
**Depends on:** REQ-100, REQ-102

#### Acceptance criteria

- **AC-118-1:** WHEN the car of a confirmed booking has arrived THEN the booking SHALL have exactly one of the job statuses arrived, in progress, waiting for parts and ready for pickup
- **AC-118-2:** WHEN the car of a confirmed booking has not arrived THEN the booking SHALL have no job status

### REQ-119: Record the car's arrival

**Statement:** When a manager records the arrival of the car of a confirmed booking on its visit date, ShopWorks shall give the booking the job status arrived.
**Rationale:** Work is planned around cars that are actually at the shop.
**Depends on:** REQ-118

#### Acceptance criteria

- **AC-119-1:** WHEN a manager records the arrival of the car of a confirmed booking with the visit time 10:00 at 09:40 on the visit date THEN ShopWorks SHALL give it the job status arrived
- **AC-119-2:** WHEN a manager records the arrival of the car of a confirmed booking at 15:00 on the visit date AND the visit time was 10:00 THEN ShopWorks SHALL give it the job status arrived
- **AC-119-3:** WHEN a manager tries to record the arrival of a car on a day other than the visit date THEN ShopWorks SHALL refuse AND say that the booking must be rescheduled first
- **AC-119-4:** WHEN a manager tries to record the arrival of the car of a requested booking or a no-show booking THEN ShopWorks SHALL refuse

### REQ-120: Record a cash deposit

**Statement:** ShopWorks shall let a manager record the unpaid cash deposit of an open booking as paid.
**Rationale:** The client pays the cash deposit at the shop, and the work waits for it.
**Depends on:** REQ-090

#### Acceptance criteria

- **AC-120-1:** WHEN a manager records the unpaid cash deposit of £20.00 of an open booking as paid THEN ShopWorks SHALL record the deposit of £20.00 as paid with the time it was recorded
- **AC-120-2:** WHEN a booking's deposit is already paid THEN ShopWorks SHALL NOT offer to record it again

### REQ-121: Record work start

**Statement:** When the work start of a booking with the job status arrived is recorded, ShopWorks shall record the work start with its time and give the booking the job status in progress.
**Rationale:** Work start fixes the cost estimate and tells the client the work has begun.
**Depends on:** REQ-118, REQ-119

#### Acceptance criteria

- **AC-121-1:** WHEN the mechanic of a booking with the job status arrived records work start at 10:05 AND nothing listed in REQ-122 is missing THEN ShopWorks SHALL record the work start at 10:05 AND give the booking the job status in progress

### REQ-122: Conditions for work start

**Statement:** If the car of a booking has not arrived, its cost estimate is not an accepted cost estimate, or its cash deposit is unpaid, then ShopWorks shall refuse to record work start and name what is missing.
**Rationale:** No work is done before the client has agreed to the cost and paid what the shop asked for.
**Depends on:** REQ-113, REQ-120, REQ-121

#### Acceptance criteria

- **AC-122-1:** WHEN a booking has the job status arrived AND an accepted cost estimate AND no unpaid cash deposit THEN ShopWorks SHALL record work start
- **AC-122-2:** WHEN a booking has no cost estimate or a cost estimate the client has not answered THEN ShopWorks SHALL refuse work start AND say that an accepted cost estimate is missing
- **AC-122-3:** WHEN a booking has an unpaid cash deposit THEN ShopWorks SHALL refuse work start AND say that the cash deposit is unpaid
- **AC-122-4:** WHEN the car of a confirmed booking has not arrived THEN ShopWorks SHALL refuse work start AND say that the car has not arrived

### REQ-123: Who records the work

**Statement:** ShopWorks shall let only the booking's mechanic and the managers and shop owners of the shop record work start, waiting for parts, resuming work and ready for pickup.
**Rationale:** The mechanic doing the work reports on it; managers and shop owners can stand in for them.
**Depends on:** REQ-105, REQ-228

#### Acceptance criteria

- **AC-123-1:** WHEN the booking's mechanic records a job status change THEN ShopWorks SHALL accept it
- **AC-123-2:** WHEN a manager records a job status change on the mechanic's behalf THEN ShopWorks SHALL accept it AND record the manager as the one who made it
- **AC-123-3:** WHEN a mechanic who is not the booking's mechanic tries to record a job status change THEN ShopWorks SHALL refuse
- **AC-123-4:** WHEN a mechanic tries to record a car's arrival or a cash deposit THEN ShopWorks SHALL refuse

### REQ-124: Waiting for parts

**Statement:** When waiting for parts is recorded for a booking with the job status in progress, ShopWorks shall give it the job status waiting for parts, with an optional expected parts date and an optional parts note.
**Rationale:** The client knows why the job has stopped and roughly until when.
**Depends on:** REQ-121, REQ-123

#### Acceptance criteria

- **AC-124-1:** WHEN the mechanic records waiting for parts with the expected parts date 18 December 2026 and the parts note "Brake discs ordered from supplier" THEN ShopWorks SHALL give the booking the job status waiting for parts with that date and note
- **AC-124-2:** WHEN the mechanic records waiting for parts without a date or a note THEN ShopWorks SHALL give the booking the job status waiting for parts

### REQ-125: Expected parts date and parts note limits

**Statement:** If an expected parts date is before today or more than 90 days after today, or a parts note is longer than 200 characters, then ShopWorks shall refuse it.
**Rationale:** Keeps the client's information plausible and short.
**Depends on:** REQ-124

#### Acceptance criteria

- **AC-125-1:** WHEN the expected parts date is today or 90 days after today THEN ShopWorks SHALL accept it
- **AC-125-2:** WHEN the expected parts date is yesterday or 91 days after today THEN ShopWorks SHALL refuse it and give the limits
- **AC-125-3:** WHEN the parts note has 200 characters THEN ShopWorks SHALL accept it
- **AC-125-4:** WHEN the parts note has 201 characters THEN ShopWorks SHALL refuse it and give the limit

### REQ-126: Update the parts information

**Statement:** While a booking has the job status waiting for parts, ShopWorks shall let its mechanic and the managers change or remove the expected parts date and the parts note.
**Rationale:** Suppliers' dates move.
**Depends on:** REQ-124, REQ-125

#### Acceptance criteria

- **AC-126-1:** WHEN the expected parts date of a booking waiting for parts is changed to 21 December 2026 THEN ShopWorks SHALL show the client 21 December 2026

### REQ-127: Resume work

**Statement:** When resuming work is recorded for a booking with the job status waiting for parts, ShopWorks shall give it the job status in progress and remove its expected parts date and parts note.
**Rationale:** The parts have come and the work goes on.
**Depends on:** REQ-124

#### Acceptance criteria

- **AC-127-1:** WHEN the mechanic records resuming work on a booking waiting for parts THEN ShopWorks SHALL give it the job status in progress AND remove its expected parts date and parts note

### REQ-128: Ready for pickup

**Statement:** When ready for pickup is recorded for a booking with the job status in progress, no pending extra work and no approved extra work that has not been started, ShopWorks shall give it the job status ready for pickup.
**Rationale:** The car is handed back only when the client has answered every request for extra work and nothing approved has been forgotten.
**Depends on:** REQ-121, REQ-123, REQ-147

#### Acceptance criteria

- **AC-128-1:** WHEN the mechanic records ready for pickup on a booking in progress with no pending extra work and every approved extra work started THEN ShopWorks SHALL give it the job status ready for pickup
- **AC-128-2:** WHEN a booking in progress has pending extra work THEN ShopWorks SHALL refuse ready for pickup AND say that the client has not answered the extra work
- **AC-128-3:** WHEN a booking in progress has approved extra work that has not been started THEN ShopWorks SHALL refuse ready for pickup AND name that extra work

### REQ-129: Reopen a ready booking

**Statement:** ShopWorks shall let a manager give a booking with the job status ready for pickup the job status in progress again until the booking is completed.
**Rationale:** A problem found at handover can still be put right.
**Depends on:** REQ-128

#### Acceptance criteria

- **AC-129-1:** WHEN a manager reopens a booking that is ready for pickup THEN ShopWorks SHALL give it the job status in progress
- **AC-129-2:** WHEN a mechanic tries to reopen a booking that is ready for pickup THEN ShopWorks SHALL refuse

### REQ-130: Only the allowed status changes

**Statement:** ShopWorks shall allow only these job status changes: arrived to in progress, in progress to waiting for parts, waiting for parts to in progress, in progress to ready for pickup, and ready for pickup to in progress.
**Rationale:** The status always tells the truth about the work.
**Depends on:** REQ-119, REQ-121, REQ-124, REQ-127, REQ-128, REQ-129

#### Acceptance criteria

- **AC-130-1:** WHEN someone tries to record ready for pickup on a booking with the job status arrived or waiting for parts THEN ShopWorks SHALL refuse
- **AC-130-2:** WHEN someone tries to record waiting for parts on a booking with the job status arrived THEN ShopWorks SHALL refuse

### REQ-131: More bay time after work start

**Statement:** After work start, ShopWorks shall let a manager add bay reservations to a timed or a drop-off booking under the rules for bay reservations of a drop-off booking, except that they may lie after the booked period.
**Rationale:** A job that waits for parts or takes longer than planned needs more bay time.
**Depends on:** REQ-103, REQ-121

#### Acceptance criteria

- **AC-131-1:** WHEN work start has been recorded for a timed booking whose booked period ended on Monday AND a manager adds a bay reservation on Wednesday from 08:00 to 10:00 that keeps the other rules THEN ShopWorks SHALL add it
- **AC-131-2:** WHEN a manager adds a bay reservation after work start that overlaps another bay reservation of the same service bay THEN ShopWorks SHALL refuse it
- **AC-131-3:** WHEN work start has not been recorded for a timed booking AND a manager tries to add a second bay reservation THEN ShopWorks SHALL refuse

### REQ-132: No-show

**Statement:** When a manager marks as a no-show a confirmed booking whose car has not arrived, at least 30 minutes after its visit time, ShopWorks shall make it a no-show booking, free its bay reservations and keep a paid deposit unrefunded.
**Rationale:** The deposit compensates the shop for the bay and mechanic time the client did not use.
**Depends on:** REQ-100, REQ-102, REQ-119

#### Acceptance criteria

- **AC-132-1:** WHEN a confirmed booking with the visit time 10:00 and a paid deposit of £20.00 has no recorded arrival AND a manager marks it as a no-show at 10:30 THEN ShopWorks SHALL make it a no-show booking AND free its bay reservations AND SHALL NOT refund the £20.00
- **AC-132-2:** WHEN a manager tries to mark a booking with the visit time 10:00 as a no-show at 10:29 THEN ShopWorks SHALL refuse
- **AC-132-3:** WHEN the car of a booking has arrived THEN ShopWorks SHALL NOT let a manager mark it as a no-show
- **AC-132-4:** WHEN a confirmed booking's car has not arrived by the end of the visit date AND no manager has marked it THEN ShopWorks SHALL keep it a confirmed booking

### REQ-133: Mechanic's jobs

**Statement:** ShopWorks shall show each mechanic their open confirmed bookings in the order of their work periods, each with the car's registration number, vehicle type, make, model and year, the client's full name, the services, the client's note, the bay reservations, the job status and the approved extra work.
**Rationale:** The mechanic sees what to do, on which car, where and when.
**Depends on:** REQ-105

#### Acceptance criteria

- **AC-133-1:** WHEN the mechanic Max has open confirmed bookings with work periods starting at 14:00 and at 09:00 THEN ShopWorks SHALL show Max the one starting at 09:00 first
- **AC-133-2:** WHEN Max opens one of the open confirmed bookings assigned to Max THEN ShopWorks SHALL show the details listed in the statement
- **AC-133-3:** WHEN a booking's mechanic is Mia THEN ShopWorks SHALL NOT show it among Max's jobs

### REQ-134: What a mechanic does not see

**Statement:** ShopWorks shall not show a mechanic the client's contacts, the service prices, the booking price, the cost estimate, the prices of extra work or the deposit.
**Rationale:** The mechanic needs only what the work needs.
**Depends on:** REQ-133

#### Acceptance criteria

- **AC-134-1:** WHEN a mechanic opens one of their jobs THEN ShopWorks SHALL NOT show the client's contacts, any price, the cost estimate or the deposit

### REQ-135: Client follows the job

**Statement:** ShopWorks shall show the client the current job status of their booking and every earlier job status change with its date and time, and, while the job is waiting for parts, the expected parts date and the parts note.
**Rationale:** The client can follow their car without phoning the shop.
**Depends on:** REQ-118, REQ-124

#### Acceptance criteria

- **AC-135-1:** WHEN a booking went to arrived at 09:40 and to in progress at 10:05 THEN ShopWorks SHALL show the client the job status in progress AND both changes with their times
- **AC-135-2:** WHEN a booking is waiting for parts with the expected parts date 18 December 2026 and a parts note THEN ShopWorks SHALL show the client that date and note

### REQ-136: What the client does not see of the job

**Statement:** ShopWorks shall not show the client the mechanic or the service bays of their booking.
**Rationale:** Internal planning stays with the shop.
**Depends on:** REQ-135

#### Acceptance criteria

- **AC-136-1:** WHEN a client follows their booking THEN ShopWorks SHALL NOT show the mechanic's name or any service bay

### REQ-137: Job history for the shop

**Statement:** ShopWorks shall record every job status change with its time and the person who made it, and show this history to the managers of the shop.
**Rationale:** The shop can see who did what and when.
**Depends on:** REQ-123

#### Acceptance criteria

- **AC-137-1:** WHEN the manager Mark records ready for pickup at 15:20 on Max's behalf THEN ShopWorks SHALL show the managers that change at 15:20 made by Mark
