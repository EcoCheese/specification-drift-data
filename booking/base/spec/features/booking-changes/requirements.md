---
feature: booking-changes
requirements: [REQ-172, REQ-173, REQ-174, REQ-175, REQ-176, REQ-177, REQ-178, REQ-179, REQ-180, REQ-181, REQ-182, REQ-183, REQ-184]
depends_on_features: [shop-setup, booking, booking-confirmation, job-progress, pickup-payment]
---

# Booking changes

Up to the cancellation cut-off, a client can move their booking to another free visit time or cancel it with a full refund of a paid deposit; a requested booking can be cancelled at any time before its visit time. A rescheduled booking keeps everything but its visit time and waits for a manager's confirmation again. Until the car arrives, a manager can reschedule or cancel a booking regardless of the cut-off, and may keep the deposit only when the client asked to cancel after the cut-off; once the car has arrived, the booking is no longer cancelled by either side.

### REQ-172: Client reschedules

**Statement:** While a booking's car has not arrived and its visit time is at least its cancellation cut-off away, ShopWorks shall let the client move the booking to another free visit time.
**Rationale:** Clients change their plans without phoning the shop.
**Depends on:** REQ-033, REQ-077, REQ-078, REQ-079, REQ-080, REQ-081, REQ-082, REQ-083, REQ-155

#### Acceptance criteria

- **AC-172-1:** WHEN a confirmed booking has the cancellation cut-off 24 hours AND its visit time is exactly 24 hours away THEN ShopWorks SHALL let the client reschedule it
- **AC-172-2:** WHEN a confirmed booking has the cancellation cut-off 24 hours AND its visit time is 23 hours 59 minutes away THEN ShopWorks SHALL NOT let the client reschedule it
- **AC-172-3:** WHEN a client reschedules THEN ShopWorks SHALL offer only free visit times under the rules for making a booking
- **AC-172-4:** WHEN a booking is a cancelled, rejected, no-show or completed booking, or its car has arrived THEN ShopWorks SHALL NOT let the client reschedule it

### REQ-173: The booking does not block itself

**Statement:** When ShopWorks offers visit times for rescheduling a booking, ShopWorks shall leave that booking itself out of the bay plan, the daily drop-off limit and the check for overlapping bookings of the car.
**Rationale:** A client can move a booking by half an hour without its old time standing in the way.
**Depends on:** REQ-081, REQ-082, REQ-083, REQ-172

#### Acceptance criteria

- **AC-173-1:** WHEN a booking has the booked period from 10:00 to 11:00 AND only its own service bay could take it AND nothing else is booked THEN ShopWorks SHALL offer 10:30 on the same day for rescheduling it
- **AC-173-2:** WHEN a date has reached its daily drop-off limit including the drop-off booking being rescheduled THEN ShopWorks SHALL offer visit times on that date for rescheduling it

### REQ-174: What a reschedule keeps

**Statement:** When a booking is rescheduled, ShopWorks shall change only its visit time and booked period and keep its car, services, service prices, deposit and whether it is paid, cancellation cut-off, note, and cost estimate with the client's answer.
**Rationale:** Moving a visit does not change what was agreed; other changes are a new booking.
**Depends on:** REQ-172

#### Acceptance criteria

- **AC-174-1:** WHEN a booking with a paid deposit of £20.00 and an accepted cost estimate of £180.00 is rescheduled THEN ShopWorks SHALL keep the paid deposit of £20.00 AND the accepted cost estimate of £180.00
- **AC-174-2:** WHEN a client reschedules a booking THEN ShopWorks SHALL NOT offer to change its car or services
- **AC-174-3:** WHEN a booking is rescheduled THEN ShopWorks SHALL NOT ask for a deposit payment again

### REQ-175: Rescheduled booking confirmed again

**Statement:** When a confirmed booking is rescheduled, ShopWorks shall make it a requested booking again and release its bay reservations and its mechanic.
**Rationale:** The shop plans the new time afresh.
**Depends on:** REQ-091, REQ-100, REQ-102, REQ-172

#### Acceptance criteria

- **AC-175-1:** WHEN a confirmed booking with a bay reservation of "Bay 1" and the mechanic Max is rescheduled THEN it SHALL be a requested booking without a bay reservation or a mechanic
- **AC-175-2:** WHEN a requested booking is rescheduled THEN it SHALL stay a requested booking

### REQ-176: Client cancels before the cut-off

**Statement:** While a booking's car has not arrived and its visit time is at least its cancellation cut-off away, ShopWorks shall let the client cancel it, making it a cancelled booking, freeing its visit time and bay reservations and refunding a paid deposit in full.
**Rationale:** A client who cancels in time loses nothing.
**Depends on:** REQ-033

#### Acceptance criteria

- **AC-176-1:** WHEN a confirmed booking with the cancellation cut-off 24 hours and a paid online deposit of £20.00 is cancelled by the client exactly 24 hours before its visit time THEN ShopWorks SHALL make it a cancelled booking AND free its visit time and bay reservations AND refund £20.00
- **AC-176-2:** WHEN a confirmed booking with the cancellation cut-off 24 hours has its visit time 23 hours 59 minutes away THEN ShopWorks SHALL NOT let the client cancel it

### REQ-177: Client cancels a requested booking

**Statement:** While a booking is a requested booking and its visit time has not come, ShopWorks shall let the client cancel it and refund a paid deposit in full, whatever its cancellation cut-off.
**Rationale:** The shop has not yet committed to the booking.
**Depends on:** REQ-091

#### Acceptance criteria

- **AC-177-1:** WHEN a requested booking with a paid deposit of £20.00 has its visit time 1 hour away AND the client cancels it THEN ShopWorks SHALL make it a cancelled booking AND refund £20.00

### REQ-178: After the cut-off the client calls the shop

**Statement:** If a confirmed booking's visit time is less than its cancellation cut-off away, then ShopWorks shall offer the client no way to reschedule or cancel it and shall show the shop's phone number instead.
**Rationale:** Late changes are agreed with the shop, which decides on the deposit.
**Depends on:** REQ-172, REQ-176

#### Acceptance criteria

- **AC-178-1:** WHEN a confirmed booking's visit time is less than its cancellation cut-off away THEN ShopWorks SHALL show the client the shop's phone number AND SHALL NOT offer to reschedule or cancel

### REQ-179: Manager reschedules

**Statement:** While a booking's car has not arrived, ShopWorks shall let a manager reschedule it to a free visit time, whatever its cancellation cut-off.
**Rationale:** The shop can move a booking when the client calls or when its own plans change.
**Depends on:** REQ-172, REQ-173, REQ-174, REQ-175

#### Acceptance criteria

- **AC-179-1:** WHEN a confirmed booking with the cancellation cut-off 24 hours has its visit time 3 hours away AND a manager reschedules it to a free visit time THEN ShopWorks SHALL move it AND make it a requested booking again
- **AC-179-2:** WHEN a manager reschedules a booking THEN ShopWorks SHALL offer only free visit times under the rules for making a booking, including the minimum notice and the booking horizon
- **AC-179-3:** WHEN a booking's car has arrived THEN ShopWorks SHALL NOT let a manager reschedule it

### REQ-180: Manager cancels

**Statement:** While a booking's car has not arrived, ShopWorks shall let a manager cancel it with a reason of 1 to 500 characters that the client sees.
**Rationale:** The shop can cancel when the client asks by phone or when it cannot do the work.
**Depends on:** none

#### Acceptance criteria

- **AC-180-1:** WHEN a manager cancels a booking with the reason "Client asked by phone" THEN ShopWorks SHALL make it a cancelled booking AND free its visit time and bay reservations AND show the client the reason
- **AC-180-2:** WHEN a manager tries to cancel a booking without a reason or with one of 501 characters THEN ShopWorks SHALL refuse
- **AC-180-3:** WHEN a mechanic tries to cancel a booking THEN ShopWorks SHALL refuse

### REQ-181: Deposit on a manager's cancellation

**Statement:** When a manager cancels a booking with a paid deposit, ShopWorks shall refund the deposit in full unless the manager records that the client asked to cancel after the cancellation cut-off had passed and chooses to keep the deposit.
**Rationale:** The shop keeps the deposit only for a client's late cancellation; when the shop itself cancels, the client loses nothing.
**Depends on:** REQ-180

#### Acceptance criteria

- **AC-181-1:** WHEN a manager cancels a booking whose visit time is at least its cancellation cut-off away THEN ShopWorks SHALL refund a paid deposit in full AND SHALL NOT offer to keep it
- **AC-181-2:** WHEN a manager cancels a booking whose visit time is less than its cancellation cut-off away AND records that the client asked to cancel AND chooses to keep the deposit THEN ShopWorks SHALL NOT refund it
- **AC-181-3:** WHEN a manager cancels a booking whose visit time is less than its cancellation cut-off away AND records that the client asked to cancel AND chooses to refund the deposit THEN ShopWorks SHALL refund it in full
- **AC-181-4:** WHEN a manager cancels a booking whose visit time is less than its cancellation cut-off away AND records that the shop is cancelling THEN ShopWorks SHALL refund a paid deposit in full AND SHALL NOT offer to keep it
- **AC-181-5:** WHEN a manager cancels a booking with a paid deposit without recording whether the client asked to cancel or the shop is cancelling THEN ShopWorks SHALL refuse the cancellation

### REQ-182: No cancellation after arrival

**Statement:** ShopWorks shall not let the client or a manager cancel a booking once its car has arrived.
**Rationale:** Once the car is at the shop, the job runs until pickup; the client can still decline the cost estimate before work start.
**Depends on:** REQ-114, REQ-119

#### Acceptance criteria

- **AC-182-1:** WHEN a booking's car has arrived THEN ShopWorks SHALL NOT offer the client or a manager a way to cancel it
- **AC-182-2:** WHEN a booking's car has arrived AND work start has not been recorded AND the client declines the cost estimate THEN ShopWorks SHALL still make it a cancelled booking

### REQ-183: Refund of a cash deposit

**Statement:** When a booking with a paid cash deposit is cancelled with a refund, ShopWorks shall show the managers a cash refund of the deposit to be recorded.
**Rationale:** A cash deposit is refunded in cash at the shop.
**Depends on:** REQ-120, REQ-176, REQ-177, REQ-181

#### Acceptance criteria

- **AC-183-1:** WHEN a booking with a paid cash deposit of £20.00 is cancelled by the client before the cut-off THEN ShopWorks SHALL show the managers a cash refund of £20.00 to be recorded
- **AC-183-2:** WHEN a manager records that cash refund THEN ShopWorks SHALL put a receipt for it on the client account

### REQ-184: Client sees the change

**Statement:** When a booking is rescheduled or cancelled, ShopWorks shall show the client the new visit time or the cancellation with its reason, any refund, and that a rescheduled booking waits for confirmation again.
**Rationale:** The client always knows the current state of their booking, whoever changed it.
**Depends on:** REQ-174, REQ-175, REQ-180

#### Acceptance criteria

- **AC-184-1:** WHEN a manager reschedules a booking to 16 December 2026 at 14:00 THEN ShopWorks SHALL show the client the new visit time AND that it is a requested booking
- **AC-184-2:** WHEN a manager cancels a booking with a refund of £20.00 THEN ShopWorks SHALL show the client the cancellation, its reason and the refund of £20.00
