---
feature: booking-confirmation
requirements: [REQ-098, REQ-099, REQ-100, REQ-101, REQ-102, REQ-103, REQ-104, REQ-105, REQ-106, REQ-107, REQ-108, REQ-109, REQ-110, REQ-111, REQ-112, REQ-113, REQ-114, REQ-115, REQ-116, REQ-117]
depends_on_features: [shop-setup, client-sign-in, booking, shop-onboarding]
---

# Booking confirmation

A manager confirms each requested booking by giving it a mechanic and bay reservations, or rejects it with a reason; a booking still requested shortly before its visit time is rejected by ShopWorks. A manager gives the client a cost estimate, which the client accepts or declines before work starts; declining cancels the booking free of charge.

### REQ-098: Requested bookings for managers

**Statement:** ShopWorks shall show the managers of a shop its requested bookings, the earliest made first, marking as urgent those whose visit time is less than 24 hours away.
**Rationale:** Managers deal first with what waits longest and with what is soonest.
**Depends on:** REQ-091

#### Acceptance criteria

- **AC-098-1:** WHEN a shop has two requested bookings made at 09:00 and at 10:00 THEN ShopWorks SHALL show the one made at 09:00 first
- **AC-098-2:** WHEN a requested booking has its visit time 23 hours 59 minutes away THEN ShopWorks SHALL mark it as urgent
- **AC-098-3:** WHEN a requested booking has its visit time 24 hours away THEN ShopWorks SHALL NOT mark it as urgent

### REQ-099: Only managers and shop owners decide on bookings

**Statement:** ShopWorks shall let only the managers and shop owners of a shop confirm, reject, give mechanics and bay reservations to, and give cost estimates for the bookings of that shop.
**Rationale:** Managers run the shop's bookings day to day, and in a small shop the owner often does.
**Depends on:** REQ-228

#### Acceptance criteria

- **AC-099-1:** WHEN a manager of a shop confirms one of its requested bookings THEN ShopWorks SHALL accept it
- **AC-099-2:** WHEN a mechanic of a shop, or a manager of another shop, tries to confirm, reject or give a cost estimate for a booking of the shop THEN ShopWorks SHALL NOT accept it

### REQ-100: Confirm a timed booking

**Statement:** When a manager confirms a timed booking with a service bay and a mechanic, ShopWorks shall make it a confirmed booking with a bay reservation of that service bay for its booked period.
**Rationale:** A confirmed timed booking has its own bay and a mechanic who answers for the work.
**Depends on:** REQ-076, REQ-091

#### Acceptance criteria

- **AC-100-1:** WHEN a manager confirms a requested timed booking with the booked period from 10:00 to 11:15 with "Bay 1" and the mechanic Max THEN ShopWorks SHALL make it a confirmed booking with a bay reservation of "Bay 1" from 10:00 to 11:15 AND the mechanic Max
- **AC-100-2:** WHEN a manager tries to confirm a timed booking without a service bay or without a mechanic THEN ShopWorks SHALL refuse AND keep it a requested booking

### REQ-101: Service bay for a timed booking

**Statement:** If a manager gives a timed booking a service bay that cannot take all its services, already has a bay reservation overlapping its booked period, or leaves no bay plan for the other future timed bookings, then ShopWorks shall refuse that service bay.
**Rationale:** The bay must be able to do the work, and no other booking may lose its place.
**Depends on:** REQ-022, REQ-081, REQ-100

#### Acceptance criteria

- **AC-101-1:** WHEN a manager gives a timed booking for tyre fitting a service bay that cannot take tyre fitting THEN ShopWorks SHALL refuse the service bay
- **AC-101-2:** WHEN a manager gives a timed booking with the booked period from 10:00 to 11:00 a service bay with a bay reservation from 10:30 to 11:30 THEN ShopWorks SHALL refuse the service bay
- **AC-101-3:** WHEN a manager gives a timed booking with the booked period from 10:00 to 11:00 a service bay with a bay reservation from 11:00 to 12:00 THEN ShopWorks SHALL accept the service bay
- **AC-101-4:** WHEN only "Bay 1" can take a requested booking and "Bay 1" or "Bay 2" can take another booking with an overlapping booked period AND the manager gives the second booking "Bay 1" THEN ShopWorks SHALL refuse the service bay AND say that it would leave the first booking without a service bay

### REQ-102: Confirm a drop-off booking

**Statement:** When a manager confirms a drop-off booking with a mechanic and at least one bay reservation, ShopWorks shall make it a confirmed booking.
**Rationale:** The manager plans when the car will be in a bay during the days it stays at the shop.
**Depends on:** REQ-091

#### Acceptance criteria

- **AC-102-1:** WHEN a manager confirms a requested drop-off booking with the mechanic Max and a bay reservation of "Bay 2" on Tuesday from 08:00 to 12:00 THEN ShopWorks SHALL make it a confirmed booking with that mechanic and bay reservation
- **AC-102-2:** WHEN a manager tries to confirm a drop-off booking without a mechanic or without a bay reservation THEN ShopWorks SHALL refuse AND keep it a requested booking

### REQ-103: Bay reservations of a drop-off booking

**Statement:** If a manager gives a drop-off booking a bay reservation that does not start and end on the slot step within the opening hours of one working day inside the booked period, is in a service bay that cannot take all its services, overlaps another bay reservation of that service bay, or leaves no bay plan for the future timed bookings, then ShopWorks shall refuse the bay reservation.
**Rationale:** Bay time for a long repair is planned like any other bay time, within the days the car is at the shop.
**Depends on:** REQ-022, REQ-027, REQ-076, REQ-081, REQ-102

#### Acceptance criteria

- **AC-103-1:** WHEN a drop-off booking has the booked period from Monday 08:30 to Wednesday 18:00 AND a manager gives it a bay reservation on Tuesday from 08:00 to 18:00 in a service bay that can take its services and has no other bay reservation then THEN ShopWorks SHALL accept it
- **AC-103-2:** WHEN a manager gives a drop-off booking a bay reservation from 08:00 to 12:15 AND the slot step is 30 minutes THEN ShopWorks SHALL refuse it
- **AC-103-3:** WHEN a manager gives a drop-off booking a bay reservation that ends after the closing time or runs into the next day THEN ShopWorks SHALL refuse it
- **AC-103-4:** WHEN a drop-off booking's booked period ends on Wednesday AND a manager gives it a bay reservation on Thursday THEN ShopWorks SHALL refuse it
- **AC-103-5:** WHEN a manager gives a drop-off booking a bay reservation on Monday from 08:00 to 10:00 AND its visit time is Monday 08:30 THEN ShopWorks SHALL refuse it
- **AC-103-6:** WHEN a manager gives a drop-off booking a bay reservation in a service bay that cannot take all its services THEN ShopWorks SHALL refuse it
- **AC-103-7:** WHEN a manager gives a drop-off booking a bay reservation that overlaps another bay reservation of the same service bay THEN ShopWorks SHALL refuse it
- **AC-103-8:** WHEN a bay reservation for a drop-off booking would leave no bay plan for the future timed bookings THEN ShopWorks SHALL refuse it AND name the timed booking that would have no service bay

### REQ-104: Change bay reservations

**Statement:** While a booking is a confirmed booking and an open booking, ShopWorks shall let a manager move its bay reservations to other service bays and times, and for a drop-off booking add and remove bay reservations, under the same rules as when confirming it.
**Rationale:** Plans change during the day and during a long repair.
**Depends on:** REQ-100, REQ-101, REQ-102, REQ-103

#### Acceptance criteria

- **AC-104-1:** WHEN a manager moves the bay reservation of a confirmed timed booking to another service bay that can take its services and is free for its booked period THEN ShopWorks SHALL move it
- **AC-104-2:** WHEN a manager adds a second bay reservation to a confirmed drop-off booking under the rules of REQ-103 THEN ShopWorks SHALL add it
- **AC-104-3:** WHEN a confirmed drop-off booking has one bay reservation AND a manager tries to remove it THEN ShopWorks SHALL refuse AND say that at least one is needed
- **AC-104-4:** WHEN a manager moves a bay reservation against the rules of REQ-101 or REQ-103 THEN ShopWorks SHALL refuse AND keep the bay reservation as it was
- **AC-104-5:** WHEN a manager tries to move the bay reservation of a timed booking to another time THEN ShopWorks SHALL refuse AND say that the visit time is changed by rescheduling

### REQ-105: One mechanic per booking

**Statement:** ShopWorks shall give each confirmed booking one mechanic, whom a manager can replace with another mechanic of the shop while the booking is an open booking.
**Rationale:** One person answers for the work on a car.
**Depends on:** REQ-100, REQ-102

#### Acceptance criteria

- **AC-105-1:** WHEN a manager replaces the mechanic Max of an open confirmed booking with the mechanic Mia THEN ShopWorks SHALL make Mia its only mechanic
- **AC-105-2:** WHEN a manager tries to give a booking a second mechanic THEN ShopWorks SHALL NOT add a second one
- **AC-105-3:** WHEN a manager tries to give a booking someone who is not a mechanic of the shop THEN ShopWorks SHALL refuse

### REQ-106: Warning on a busy mechanic

**Statement:** When a manager gives a booking a mechanic who has another open booking with an overlapping work period, ShopWorks shall warn the manager and name that booking, and still accept the mechanic if the manager goes on.
**Rationale:** ShopWorks keeps no staff rota, so the manager decides whether a mechanic can handle both.
**Depends on:** REQ-105

#### Acceptance criteria

- **AC-106-1:** WHEN the mechanic Max has an open booking with the work period from 10:00 to 11:00 AND a manager gives Max a booking with the work period from 10:30 to 11:30 THEN ShopWorks SHALL warn the manager AND name the other booking
- **AC-106-2:** WHEN a manager goes on after the warning THEN ShopWorks SHALL give the booking the mechanic Max
- **AC-106-3:** WHEN the mechanic Max has an open booking with the work period from 10:00 to 11:00 AND a manager gives Max a booking with the work period from 11:00 to 12:00 THEN ShopWorks SHALL NOT warn the manager

### REQ-107: Reject a requested booking

**Statement:** When a manager rejects a requested booking with a reason of 1 to 500 characters, ShopWorks shall make it a rejected booking, free its visit time and refund a paid deposit in full.
**Rationale:** A shop that cannot take a booking says why, and the client loses nothing.
**Depends on:** REQ-087, REQ-091

#### Acceptance criteria

- **AC-107-1:** WHEN a manager rejects a requested booking with a paid deposit of £20.00 and the reason "No diagnostics equipment that day" THEN ShopWorks SHALL make it a rejected booking AND free its visit time AND refund £20.00
- **AC-107-2:** WHEN a manager rejects a requested booking with an unpaid cash deposit THEN ShopWorks SHALL make it a rejected booking AND refund nothing
- **AC-107-3:** WHEN a manager tries to reject a booking without a reason or with a reason of 501 characters THEN ShopWorks SHALL refuse AND keep it a requested booking
- **AC-107-4:** WHEN a manager tries to reject a confirmed booking THEN ShopWorks SHALL refuse

### REQ-108: Rejection when not confirmed in time

**Statement:** If a booking is still a requested booking at its confirmation deadline, then ShopWorks shall reject it with the reason "not confirmed in time", free its visit time and refund a paid deposit in full.
**Rationale:** No client arrives for a booking the shop never accepted.
**Depends on:** REQ-107

#### Acceptance criteria

- **AC-108-1:** WHEN a booking made 2 days before its visit time of 10:00 is still a requested booking at 09:00 on the visit date THEN ShopWorks SHALL reject it with the reason "not confirmed in time" AND refund a paid deposit in full
- **AC-108-2:** WHEN a booking made 2 days before its visit time of 10:00 is still a requested booking at 08:59 on the visit date THEN ShopWorks SHALL NOT reject it
- **AC-108-3:** WHEN a booking was made at 09:30 for the visit time 10:00 AND is still a requested booking at 09:59 THEN ShopWorks SHALL NOT reject it
- **AC-108-4:** WHEN a booking was made at 09:30 for the visit time 10:00 AND is still a requested booking at 10:00 THEN ShopWorks SHALL reject it with the reason "not confirmed in time"
- **AC-108-5:** WHEN a booking was made less than 1 hour before its visit time THEN ShopWorks SHALL mark it as urgent from the start

### REQ-109: Manager confirms their own booking at once

**Statement:** When a manager makes a booking for a client and gives it at the same time what confirming it needs, ShopWorks shall make it a confirmed booking at once.
**Rationale:** A booking made by the shop itself needs no second step.
**Depends on:** REQ-093, REQ-100, REQ-102

#### Acceptance criteria

- **AC-109-1:** WHEN a manager books a timed booking for a client and gives it a service bay and a mechanic in the same step THEN ShopWorks SHALL make it a confirmed booking
- **AC-109-2:** WHEN a manager books for a client without giving a mechanic THEN ShopWorks SHALL make it a requested booking

### REQ-110: Client sees the decision

**Statement:** When a booking becomes a confirmed booking or a rejected booking, ShopWorks shall show the client the new state on their client account, with the reason of a rejection.
**Rationale:** The client knows whether to come.
**Depends on:** REQ-092

#### Acceptance criteria

- **AC-110-1:** WHEN a manager confirms a booking THEN ShopWorks SHALL show it to the client as a confirmed booking
- **AC-110-2:** WHEN a booking is rejected THEN ShopWorks SHALL show it to the client as a rejected booking with the reason
- **AC-110-3:** WHEN a manager confirms a booking THEN ShopWorks SHALL NOT show the client its service bay

### REQ-111: Give a cost estimate

**Statement:** ShopWorks shall let a manager give a requested or confirmed open booking a cost estimate of one amount in GBP, including VAT, with an optional comment, until work start.
**Rationale:** The client learns what the job will cost before agreeing to it.
**Depends on:** REQ-091

#### Acceptance criteria

- **AC-111-1:** WHEN a manager gives a confirmed booking a cost estimate of £180.00 with the comment "Includes front brake pads" THEN ShopWorks SHALL show the client the cost estimate £180.00 including VAT with that comment
- **AC-111-2:** WHEN a manager gives a requested booking a cost estimate THEN ShopWorks SHALL save it
- **AC-111-3:** WHEN work start has been recorded for a booking AND a manager tries to give it a cost estimate THEN ShopWorks SHALL refuse

### REQ-112: Cost estimate limits

**Statement:** If a manager gives a cost estimate below £0.00, above £50,000.00 or not in whole pence, or with a comment longer than 500 characters, then ShopWorks shall refuse it.
**Rationale:** Catches typing mistakes in an amount the client must accept.
**Depends on:** REQ-111

#### Acceptance criteria

- **AC-112-1:** WHEN a manager gives a cost estimate of £0.00 or of £50,000.00 THEN ShopWorks SHALL save it
- **AC-112-2:** WHEN a manager gives a cost estimate of £50,000.01 THEN ShopWorks SHALL refuse it and give the limits
- **AC-112-3:** WHEN a manager gives a cost estimate of £99.999 THEN ShopWorks SHALL refuse it and say that it must be in whole pence
- **AC-112-4:** WHEN a manager gives a cost estimate with a comment of 500 characters THEN ShopWorks SHALL save it
- **AC-112-5:** WHEN a manager gives a cost estimate with a comment of 501 characters THEN ShopWorks SHALL refuse it and give the limit

### REQ-113: Client accepts or declines the cost estimate

**Statement:** When a booking has a cost estimate that the client has not answered, ShopWorks shall let the client accept or decline it.
**Rationale:** No work is done on a car at a cost the client has not agreed to.
**Depends on:** REQ-111

#### Acceptance criteria

- **AC-113-1:** WHEN a client accepts the cost estimate of their booking THEN ShopWorks SHALL record it as an accepted cost estimate with the time of acceptance
- **AC-113-2:** WHEN a booking has no cost estimate THEN ShopWorks SHALL NOT offer the client anything to accept

### REQ-114: Declining the cost estimate cancels the booking

**Statement:** When a client declines the cost estimate of a booking, ShopWorks shall make it a cancelled booking without charge, free its visit time and bay reservations, and refund a paid deposit in full.
**Rationale:** A client who does not agree to the cost does not pay for a booking they cannot go ahead with.
**Depends on:** REQ-113

#### Acceptance criteria

- **AC-114-1:** WHEN a client declines the cost estimate of a confirmed booking with a paid deposit of £20.00 THEN ShopWorks SHALL make it a cancelled booking AND free its visit time and bay reservations AND refund £20.00
- **AC-114-2:** WHEN a client declines the cost estimate less than the cancellation cut-off before the visit time THEN ShopWorks SHALL still refund the paid deposit in full

### REQ-115: Revise the cost estimate

**Statement:** When a manager revises the cost estimate of a booking before work start, ShopWorks shall replace the earlier cost estimate and require the client to accept or decline the new one.
**Rationale:** An earlier acceptance does not cover a different amount.
**Depends on:** REQ-111, REQ-113

#### Acceptance criteria

- **AC-115-1:** WHEN a client has accepted a cost estimate of £180.00 AND a manager revises it to £220.00 THEN ShopWorks SHALL show the client £220.00 as a cost estimate they have not answered
- **AC-115-2:** WHEN a manager has revised a cost estimate THEN ShopWorks SHALL NOT treat the acceptance of the earlier one as acceptance of the new one

### REQ-116: Cost estimate fixed after work start

**Statement:** ShopWorks shall not let anyone change the cost estimate of a booking after work start.
**Rationale:** Once the work has begun, only extra work the client approves changes the cost.
**Depends on:** REQ-111

#### Acceptance criteria

- **AC-116-1:** WHEN work start has been recorded for a booking AND a manager tries to revise its cost estimate THEN ShopWorks SHALL refuse AND say that extra work is the way to change the cost

### REQ-117: Client sees the cost estimate

**Statement:** ShopWorks shall show the client the cost estimate of their booking and whether they have accepted it.
**Rationale:** The client always knows the agreed cost.
**Depends on:** REQ-111, REQ-113

#### Acceptance criteria

- **AC-117-1:** WHEN a booking has an accepted cost estimate of £180.00 THEN ShopWorks SHALL show the client £180.00 including VAT as accepted
- **AC-117-2:** WHEN a booking has a cost estimate the client has not answered THEN ShopWorks SHALL show it as waiting for their answer
