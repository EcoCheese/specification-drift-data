---
feature: booking
requirements: [REQ-070, REQ-071, REQ-072, REQ-073, REQ-074, REQ-075, REQ-076, REQ-077, REQ-078, REQ-079, REQ-080, REQ-081, REQ-082, REQ-083, REQ-084, REQ-085, REQ-086, REQ-087, REQ-088, REQ-089, REQ-090, REQ-091, REQ-092, REQ-093, REQ-094, REQ-095, REQ-096, REQ-097, REQ-155]
depends_on_features: [shop-setup, client-sign-in, payment-provider]
---

# Booking

A client opens a shop's booking page, signs in, chooses one of their cars and one to five services, and books a free visit time; a manager can also book for a client who phones or walks in. A timed booking needs a service bay that can take all its services for its whole booked period, without a specific bay being reserved yet; a drop-off booking counts against the daily drop-off limit. Where the booking needs a deposit, the client pays it online while ShopWorks holds the visit time, or, where every service allows it, chooses to pay a cash deposit at the visit. Every new booking is a requested booking that waits for a manager's confirmation.

### REQ-070: Services before a car is chosen

**Statement:** While no car is chosen, ShopWorks shall show each bookable service on the booking page with its lowest service price as a from price.
**Rationale:** Anyone can see what a shop offers and roughly what it costs before signing in.
**Depends on:** REQ-020, REQ-023

#### Acceptance criteria

- **AC-070-1:** WHEN a bookable service with the price type fixed price has service offers at £15.00 and £25.00 AND no car is chosen THEN ShopWorks SHALL show it as "from £15.00"
- **AC-070-2:** WHEN someone who is not signed in opens a booking page THEN ShopWorks SHALL show its bookable services with their from prices

### REQ-071: Sign in to choose a car

**Statement:** ShopWorks shall require a client to sign in before they choose a car for a booking.
**Rationale:** A booking belongs to a client account and is made for one of its cars.
**Depends on:** REQ-049, REQ-057

#### Acceptance criteria

- **AC-071-1:** WHEN someone who is not signed in goes on to choose a car on a booking page THEN ShopWorks SHALL ask them to sign in AND then return them to the same booking page
- **AC-071-2:** WHEN a signed-in client goes on to choose a car THEN ShopWorks SHALL let them choose one of the cars on their client account or add a car

### REQ-072: Services and prices for the chosen car

**Statement:** When a client has chosen a car, ShopWorks shall show only the bookable services that have a service offer for the car's vehicle type, each with the service price of that service offer as a fixed price or a from price.
**Rationale:** The client sees what the shop can do for this car and at what price.
**Depends on:** REQ-013, REQ-015, REQ-071

#### Acceptance criteria

- **AC-072-1:** WHEN a client has chosen a van AND tyre fitting has the price type fixed price and a van service offer at £25.00 THEN ShopWorks SHALL show tyre fitting at £25.00
- **AC-072-2:** WHEN a client has chosen a van AND diagnostics has the price type from price and a van service offer at £60.00 THEN ShopWorks SHALL show diagnostics at "from £60.00"
- **AC-072-3:** WHEN a client has chosen a large car AND wheel alignment has no service offer for large car THEN ShopWorks SHALL NOT show wheel alignment

### REQ-073: Number of services in a booking

**Statement:** ShopWorks shall let a client choose from 1 to 5 services for one booking.
**Rationale:** A client can have several jobs done in one visit, within a size a shop can plan.
**Depends on:** REQ-072

#### Acceptance criteria

- **AC-073-1:** WHEN a client has chosen 1 service THEN ShopWorks SHALL let them go on to choose a visit time
- **AC-073-2:** WHEN a client has chosen 5 services THEN ShopWorks SHALL let them go on to choose a visit time
- **AC-073-3:** WHEN a client has chosen 5 services AND tries to choose a sixth THEN ShopWorks SHALL refuse it and give the limit
- **AC-073-4:** WHEN a client has chosen no service THEN ShopWorks SHALL NOT let them go on to choose a visit time

### REQ-074: Timed and drop-off services not mixed

**Statement:** If a client chooses a timed service and a drop-off service for the same booking, then ShopWorks shall refuse the second one.
**Rationale:** A timed booking takes a bay at a set time, while a drop-off booking leaves the car for days; one booking cannot be both.
**Depends on:** REQ-014, REQ-073

#### Acceptance criteria

- **AC-074-1:** WHEN a client has chosen a timed service AND chooses another timed service THEN ShopWorks SHALL add it to the booking
- **AC-074-2:** WHEN a client has chosen a drop-off service AND chooses another drop-off service THEN ShopWorks SHALL add it to the booking
- **AC-074-3:** WHEN a client has chosen a timed service AND chooses a drop-off service THEN ShopWorks SHALL refuse it AND say that it needs a separate booking
- **AC-074-4:** WHEN a client has chosen a drop-off service AND chooses a timed service THEN ShopWorks SHALL refuse it AND say that it needs a separate booking

### REQ-075: Booking price and deposit shown before booking

**Statement:** Before a client books, ShopWorks shall show them the booking price and the deposit of the booking.
**Rationale:** The client knows what they commit to and what they pay now.
**Depends on:** REQ-019, REQ-072, REQ-073

#### Acceptance criteria

- **AC-075-1:** WHEN a client has chosen services at the fixed prices £15.00 and £40.00 THEN ShopWorks SHALL show the booking price £55.00
- **AC-075-2:** WHEN a client has chosen a service at the fixed price £15.00 and a service at the from price £60.00 THEN ShopWorks SHALL show the booking price as "from £75.00"
- **AC-075-3:** WHEN a client has chosen services with deposits of £20.00 and £10.00 and a service without a deposit THEN ShopWorks SHALL show the deposit £30.00
- **AC-075-4:** WHEN none of the chosen services needs a deposit THEN ShopWorks SHALL say that no deposit is needed

### REQ-076: Length of a booking

**Statement:** ShopWorks shall give a booking the sum of the service durations of its services for the car's vehicle type as its length: in minutes for a timed booking, in working days for a drop-off booking.
**Rationale:** Several services done in one visit take as long as all of them together.
**Depends on:** REQ-016, REQ-017, REQ-073

#### Acceptance criteria

- **AC-076-1:** WHEN a client chooses timed services of 30 and 45 minutes for the car's vehicle type THEN ShopWorks SHALL give the timed booking a booked period of 75 minutes from the visit time
- **AC-076-2:** WHEN a client chooses drop-off services of 2 and 3 working days for the car's vehicle type THEN ShopWorks SHALL give the drop-off booking a booked period that ends at the closing time of the fifth working day counted from the visit date

### REQ-077: Visit times within opening hours

**Statement:** ShopWorks shall offer as visit times only times on working days that fall on the slot step from the opening time and are before the closing time.
**Rationale:** Clients arrive only when the shop is open, at the times it plans by.
**Depends on:** REQ-024, REQ-026, REQ-027

#### Acceptance criteria

- **AC-077-1:** WHEN a shop is open from 08:00 to 18:00 with a slot step of 30 minutes THEN ShopWorks SHALL offer no visit time on that day other than 08:00, 08:30 and so on up to 17:30
- **AC-077-2:** WHEN a shop closes at 18:00 THEN ShopWorks SHALL NOT offer 18:00 as a visit time
- **AC-077-3:** WHEN a date is a closed date or falls on a weekday the shop is closed THEN ShopWorks SHALL NOT offer any visit time on it

### REQ-078: Minimum notice for a visit time

**Statement:** If a visit time is less than the minimum notice from now, then ShopWorks shall not offer it.
**Rationale:** The shop needs time to confirm and prepare.
**Depends on:** REQ-029, REQ-077

#### Acceptance criteria

- **AC-078-1:** WHEN the minimum notice is 2 hours AND a visit time is exactly 2 hours from now THEN ShopWorks SHALL offer it
- **AC-078-2:** WHEN the minimum notice is 2 hours AND a visit time is 1 hour 59 minutes from now THEN ShopWorks SHALL NOT offer it

### REQ-079: Booking horizon for a visit time

**Statement:** If the date of a visit time is more than the booking horizon after today, then ShopWorks shall not offer it.
**Rationale:** The shop plans its days only so far ahead.
**Depends on:** REQ-030, REQ-077

#### Acceptance criteria

- **AC-079-1:** WHEN the booking horizon is 60 days THEN ShopWorks SHALL offer visit times on the date 60 days after today
- **AC-079-2:** WHEN the booking horizon is 60 days THEN ShopWorks SHALL NOT offer visit times on the date 61 days after today

### REQ-080: Timed booking ends by closing time

**Statement:** If the booked period of a timed booking would end after the closing time of its visit date, then ShopWorks shall not offer that visit time.
**Rationale:** A timed booking is done within one day's opening hours.
**Depends on:** REQ-076, REQ-077

#### Acceptance criteria

- **AC-080-1:** WHEN a timed booking is 75 minutes long AND the shop closes at 18:00 THEN ShopWorks SHALL offer 16:45 as a visit time
- **AC-080-2:** WHEN a timed booking is 75 minutes long AND the shop closes at 18:00 THEN ShopWorks SHALL NOT offer 17:00 as a visit time

### REQ-081: Timed booking needs a bay plan

**Statement:** ShopWorks shall offer a visit time for a timed booking only if a bay plan exists that includes the booking at that visit time.
**Rationale:** Every timed booking must be able to get a service bay that can take all its services, without one being reserved before a manager confirms it.
**Depends on:** REQ-022, REQ-076, REQ-077

#### Acceptance criteria

- **AC-081-1:** WHEN two service bays can take a service AND one other timed booking has a booked period overlapping the requested one THEN ShopWorks SHALL offer the visit time
- **AC-081-2:** WHEN two service bays can take a service AND two other timed bookings have booked periods overlapping the requested one THEN ShopWorks SHALL NOT offer the visit time
- **AC-081-3:** WHEN the chosen services can each be taken by some service bay but no single service bay can take all of them THEN ShopWorks SHALL offer no visit time AND say that the services need separate bookings
- **AC-081-4:** WHEN only "Bay 1" and "Bay 2" can take a service AND a confirmed booking holds a bay reservation of "Bay 1" overlapping the requested booked period AND a requested booking that only "Bay 2" can take overlaps it too THEN ShopWorks SHALL NOT offer the visit time
- **AC-081-5:** WHEN another timed booking's booked period ends at 10:00 AND the requested booked period starts at 10:00 THEN ShopWorks SHALL treat the two as not overlapping

### REQ-082: Daily drop-off limit for a visit time

**Statement:** If the drop-off bookings and booking holds for drop-off bookings with visit times on a date have reached the daily drop-off limit, then ShopWorks shall not offer visit times on that date for a drop-off booking.
**Rationale:** A shop takes in only as many cars for long repairs as it can handle.
**Depends on:** REQ-031, REQ-077

#### Acceptance criteria

- **AC-082-1:** WHEN the daily drop-off limit is 3 AND a date has 2 drop-off bookings THEN ShopWorks SHALL offer visit times on that date for a drop-off booking
- **AC-082-2:** WHEN the daily drop-off limit is 3 AND a date has 2 drop-off bookings and 1 booking hold for a drop-off booking THEN ShopWorks SHALL NOT offer visit times on that date for a drop-off booking
- **AC-082-3:** WHEN the daily drop-off limit is 0 THEN ShopWorks SHALL NOT offer any visit time for a drop-off booking
- **AC-082-4:** WHEN a drop-off booking has 3 services THEN ShopWorks SHALL count it once against the daily drop-off limit

### REQ-083: One car, one place at a time

**Statement:** If the booked period of a new booking would overlap the booked period of another open booking of the same car, at any shop, then ShopWorks shall not offer that visit time.
**Rationale:** A car cannot be in two places at once.
**Depends on:** REQ-076

#### Acceptance criteria

- **AC-083-1:** WHEN a car has an open booking at one shop with the booked period from 10:00 to 11:00 THEN ShopWorks SHALL NOT offer the car a visit time of 10:30 on that date at another shop
- **AC-083-2:** WHEN a car has an open booking with the booked period from 10:00 to 11:00 THEN ShopWorks SHALL offer the car a visit time of 11:00 on that date
- **AC-083-3:** WHEN a car has an open drop-off booking whose booked period runs from Monday to Wednesday THEN ShopWorks SHALL NOT offer the car a visit time on that Tuesday

### REQ-155: Car at a shop cannot be booked elsewhere

**Statement:** While a car has arrived at a shop for an open booking, ShopWorks shall not offer the car any visit time at another shop.
**Rationale:** Until the car is picked up, no one knows when it will be free.
**Depends on:** REQ-083, REQ-119

#### Acceptance criteria

- **AC-155-1:** WHEN a car has arrived at one shop for an open booking THEN ShopWorks SHALL NOT offer the car any visit time at another shop, on any date
- **AC-155-2:** WHEN the booking for which a car arrived at a shop is no longer an open booking THEN ShopWorks SHALL offer the car visit times at other shops under the usual rules
- **AC-155-3:** WHEN a car has arrived at one shop for an open booking AND the car has a booking at another shop made before it arrived THEN ShopWorks SHALL keep that booking

### REQ-084: Client's note

**Statement:** ShopWorks shall let a client add a note of up to 500 characters to a booking.
**Rationale:** The client can describe the problem before the visit.
**Depends on:** none

#### Acceptance criteria

- **AC-084-1:** WHEN a client adds a note of 500 characters THEN ShopWorks SHALL save it with the booking
- **AC-084-2:** WHEN a client adds a note of 501 characters THEN ShopWorks SHALL refuse it and give the limit
- **AC-084-3:** WHEN a client adds no note THEN ShopWorks SHALL make the booking without one

### REQ-085: Booking without a deposit

**Statement:** When a client books services none of which needs a deposit, ShopWorks shall make the booking at once.
**Rationale:** Nothing has to be paid first.
**Depends on:** REQ-075

#### Acceptance criteria

- **AC-085-1:** WHEN a client books a free visit time for services none of which needs a deposit THEN ShopWorks SHALL make the booking at once

### REQ-086: Booking hold while paying online

**Statement:** When a client starts to pay a deposit online, ShopWorks shall hold the chosen visit time for them as a booking hold for 10 minutes.
**Rationale:** No one else can take the visit time while the client is paying.
**Depends on:** REQ-075, REQ-081, REQ-082

#### Acceptance criteria

- **AC-086-1:** WHEN a client starts to pay a deposit online AND their booking hold takes the last service bay free at that visit time THEN ShopWorks SHALL NOT offer that visit time to another client while the booking hold lasts
- **AC-086-2:** WHEN a booking hold has lasted 10 minutes THEN ShopWorks SHALL end it

### REQ-087: Booking made when the deposit is paid

**Statement:** When a client's online deposit payment succeeds during their booking hold, ShopWorks shall make the booking with the deposit recorded as paid.
**Rationale:** A booking that needs an online deposit exists only once the deposit is paid.
**Depends on:** REQ-086

#### Acceptance criteria

- **AC-087-1:** WHEN a client's online deposit payment succeeds 9 minutes 59 seconds after the booking hold began THEN ShopWorks SHALL make the booking AND record the deposit as paid

### REQ-088: No booking without the online deposit

**Statement:** If a client's online deposit payment fails or their booking hold ends before the payment succeeds, then ShopWorks shall not make the booking and shall free the visit time.
**Rationale:** An unpaid booking must not block a visit time that requires a deposit online.
**Depends on:** REQ-086

#### Acceptance criteria

- **AC-088-1:** WHEN a client's online deposit payment fails THEN ShopWorks SHALL NOT make the booking AND SHALL end the booking hold AND let the client try again if the visit time is still free
- **AC-088-2:** WHEN a booking hold ends before the online deposit payment succeeds THEN ShopWorks SHALL NOT make the booking AND SHALL free the visit time

### REQ-097: Late online deposit refunded

**Statement:** If an online deposit payment succeeds after its booking hold has ended, then ShopWorks shall refund the payment in full and tell the client that the visit time was released.
**Rationale:** The money is already taken but no booking was made, so the client gets it all back and knows why.
**Depends on:** REQ-086, REQ-088

#### Acceptance criteria

- **AC-097-1:** WHEN a client's online deposit payment succeeds 10 minutes 1 second after the booking hold began THEN ShopWorks SHALL NOT make the booking AND SHALL refund the whole payment AND tell the client that the visit time was released
- **AC-097-2:** WHEN a client's online deposit payment succeeds during the booking hold THEN ShopWorks SHALL NOT refund it

### REQ-089: Choice of a cash deposit

**Statement:** Where every service of a booking that needs a deposit allows a cash deposit and the shop has a payment account, ShopWorks shall let the client choose between paying the deposit online and paying it as a cash deposit.
**Rationale:** The shop allows cash only for services it is willing to hold without an online payment; one online-only service makes the whole deposit online.
**Depends on:** REQ-069, REQ-075, REQ-194

#### Acceptance criteria

- **AC-089-1:** WHEN every service of a booking that needs a deposit allows a cash deposit THEN ShopWorks SHALL let the client choose to pay online or as a cash deposit
- **AC-089-2:** WHEN one service of a booking needs a deposit that does not allow a cash deposit THEN ShopWorks SHALL require the whole deposit of the booking to be paid online

### REQ-090: Booking with a cash deposit

**Statement:** When a client chooses a cash deposit, ShopWorks shall make the booking at once with the deposit recorded as unpaid.
**Rationale:** The client pays the deposit in cash when bringing the car, where a manager records it.
**Depends on:** REQ-089

#### Acceptance criteria

- **AC-090-1:** WHEN a client books a free visit time with a cash deposit THEN ShopWorks SHALL make the booking at once AND record the deposit as an unpaid cash deposit

### REQ-091: New booking is requested

**Statement:** When ShopWorks makes a booking, ShopWorks shall make it a requested booking.
**Rationale:** A manager confirms every booking before the visit.
**Depends on:** none

#### Acceptance criteria

- **AC-091-1:** WHEN ShopWorks makes a booking THEN the booking SHALL be a requested booking
- **AC-091-2:** WHEN ShopWorks makes a requested booking for a timed service THEN ShopWorks SHALL NOT give it a bay reservation

### REQ-092: Client sees the booking

**Statement:** When ShopWorks makes a booking, ShopWorks shall show it on the client account with the shop, car, services, visit time, booking price, deposit and whether the deposit is paid, and that it is a requested booking.
**Rationale:** The client can check what they booked.
**Depends on:** REQ-091

#### Acceptance criteria

- **AC-092-1:** WHEN a client has made a booking THEN ShopWorks SHALL show it on their client account with the shop, car, services, visit time, booking price, deposit, whether the deposit is paid, and that it is a requested booking

### REQ-093: Manager books for a client

**Statement:** ShopWorks shall let a manager make a booking at their shop for a client identified by a UK mobile number or an email address.
**Rationale:** Clients who phone or walk in are booked into the same plan as everyone else.
**Depends on:** REQ-047, REQ-057

#### Acceptance criteria

- **AC-093-1:** WHEN a manager books for a contact that is on a client account THEN ShopWorks SHALL make the booking on that client account
- **AC-093-2:** WHEN a manager books for a contact that is on no client account AND gives the client's full name and a car THEN ShopWorks SHALL create a client account with that contact, full name and car AND make the booking on it
- **AC-093-3:** WHEN a manager books for a contact that is on no client account without giving a full name THEN ShopWorks SHALL refuse the booking and ask for the full name

### REQ-094: Same visit-time rules for a manager's booking

**Statement:** When a manager makes a booking, ShopWorks shall offer the same visit times it would offer the client.
**Rationale:** The minimum notice, the booking horizon and the bay plan protect the shop whoever makes the booking.
**Depends on:** REQ-077, REQ-078, REQ-079, REQ-080, REQ-081, REQ-082, REQ-083, REQ-093

#### Acceptance criteria

- **AC-094-1:** WHEN the minimum notice is 2 hours AND a manager books a visit time 1 hour from now THEN ShopWorks SHALL NOT offer it
- **AC-094-2:** WHEN the booking horizon is 60 days AND a manager books a visit time 61 days after today THEN ShopWorks SHALL NOT offer it
- **AC-094-3:** WHEN no bay plan would include a timed booking at a visit time AND a manager books it THEN ShopWorks SHALL NOT offer it

### REQ-095: Cash deposit on a manager's booking

**Statement:** When a manager makes a booking that needs a deposit, ShopWorks shall make the deposit a cash deposit, whether or not the services allow one.
**Rationale:** A client on the phone or at the counter cannot pay online through ShopWorks at that moment.
**Depends on:** REQ-090, REQ-093

#### Acceptance criteria

- **AC-095-1:** WHEN a manager books a service whose deposit does not allow a cash deposit THEN ShopWorks SHALL make the booking at once AND record the deposit as an unpaid cash deposit

### REQ-096: Car on a manager's booking

**Statement:** When a manager makes a booking, ShopWorks shall apply the rules for adding a car to a client account to any car the manager adds.
**Rationale:** A car belongs to one client account, however it is added.
**Depends on:** REQ-057, REQ-058, REQ-059, REQ-061, REQ-093

#### Acceptance criteria

- **AC-096-1:** WHEN a manager books for a client account that holds the car AB12CDE THEN ShopWorks SHALL let the manager choose that car
- **AC-096-2:** WHEN a manager adds a car whose registration number is on another client account THEN ShopWorks SHALL refuse the car AND say that the platform operator must move it
