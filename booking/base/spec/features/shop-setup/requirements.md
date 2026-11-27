---
feature: shop-setup
requirements: [REQ-001, REQ-002, REQ-003, REQ-004, REQ-005, REQ-006, REQ-007, REQ-008, REQ-009, REQ-010, REQ-011, REQ-012, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018, REQ-019, REQ-020, REQ-021, REQ-022, REQ-023, REQ-024, REQ-025, REQ-026, REQ-027, REQ-028, REQ-029, REQ-030, REQ-031, REQ-032, REQ-033, REQ-034, REQ-035, REQ-036, REQ-069, REQ-202]
depends_on_features: [payment-provider]
---

# Shop setup

A shop owner sets up what their shop offers and when: the shop profile shown on the booking page, the services with their service offers and deposits, the service bays, the opening hours and closed dates, the limits that apply to bookings, and the reminder lead time. The platform operator keeps the list of vehicle types that every shop uses. Changes to the shop setup apply to new bookings; ShopWorks refuses a change that would leave a future booking outside opening hours or leave no bay plan for the future timed bookings.

### REQ-001: Edit the shop profile

**Statement:** ShopWorks shall let a shop owner edit the name, address, phone number, email address, description and photos in the shop profile of their shop.
**Rationale:** Clients choose to book with a shop they can identify and contact.
**Depends on:** none

#### Acceptance criteria

- **AC-001-1:** WHEN a shop owner changes any of the name, address, phone number, email address or description of their shop profile and saves it THEN ShopWorks SHALL store the new value

### REQ-002: Required shop details

**Statement:** If a shop owner saves a shop profile without a name, an address or a phone number, then ShopWorks shall refuse to save it.
**Rationale:** A client must always know which shop they book with, where it is and how to call it.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-002-1:** WHEN a shop owner saves a shop profile with no name THEN ShopWorks SHALL refuse to save it and name the missing detail
- **AC-002-2:** WHEN a shop owner saves a shop profile with no address THEN ShopWorks SHALL refuse to save it and name the missing detail
- **AC-002-3:** WHEN a shop owner saves a shop profile with no phone number THEN ShopWorks SHALL refuse to save it and name the missing detail
- **AC-002-4:** WHEN a shop owner saves a shop profile with a name, an address and a phone number AND without an email address or a description THEN ShopWorks SHALL save it

### REQ-003: Description length

**Statement:** If a shop owner saves a shop profile whose description is longer than 1,000 characters, then ShopWorks shall refuse to save it.
**Rationale:** Keeps the booking page short enough to read on a phone.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-003-1:** WHEN a shop owner saves a description of exactly 1,000 characters THEN ShopWorks SHALL save it
- **AC-003-2:** WHEN a shop owner saves a description of 1,001 characters THEN ShopWorks SHALL refuse to save it and give the limit

### REQ-004: Number of photos

**Statement:** If a shop owner adds a photo to a shop profile that already holds 10 photos, then ShopWorks shall refuse the photo.
**Rationale:** Limits storage per shop and keeps the booking page light.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-004-1:** WHEN a shop owner adds a photo to a shop profile that holds 9 photos THEN ShopWorks SHALL add it
- **AC-004-2:** WHEN a shop owner adds a photo to a shop profile that holds 10 photos THEN ShopWorks SHALL refuse the photo and give the limit

### REQ-005: Photo format

**Statement:** If a shop owner adds a photo that is not a JPEG or PNG file, then ShopWorks shall refuse the photo.
**Rationale:** Every client's browser shows JPEG and PNG.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-005-1:** WHEN a shop owner adds a JPEG file THEN ShopWorks SHALL add it
- **AC-005-2:** WHEN a shop owner adds a PNG file THEN ShopWorks SHALL add it
- **AC-005-3:** WHEN a shop owner adds a file in any other format THEN ShopWorks SHALL refuse it and name the accepted formats

### REQ-006: Photo size

**Statement:** If a shop owner adds a photo larger than 5 MB (5,242,880 bytes), then ShopWorks shall refuse the photo.
**Rationale:** Limits storage per shop and keeps the booking page fast on a phone.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-006-1:** WHEN a shop owner adds a photo of exactly 5,242,880 bytes THEN ShopWorks SHALL add it
- **AC-006-2:** WHEN a shop owner adds a photo of 5,242,881 bytes THEN ShopWorks SHALL refuse it and give the limit

### REQ-007: Shop profile on the booking page

**Statement:** ShopWorks shall show the name, address, phone number, email address, description and photos of a shop's shop profile on its booking page.
**Rationale:** The booking page is where a client meets the shop.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-007-1:** WHEN a client opens a shop's booking page THEN ShopWorks SHALL show the name, address, phone number, email address, description and photos of its shop profile
- **AC-007-2:** WHEN a shop owner has saved a change to the shop profile AND a client opens the booking page afterwards THEN ShopWorks SHALL show the changed shop profile
- **AC-007-3:** WHEN a shop profile has no email address or no description THEN ShopWorks SHALL NOT show an empty place for it on the booking page

### REQ-008: Only shop owners change the shop setup

**Statement:** ShopWorks shall not let anyone but a shop owner of a shop change the shop setup of that shop.
**Rationale:** The shop setup decides what the shop sells and when; only its owners answer for that.
**Depends on:** none

#### Acceptance criteria

- **AC-008-1:** WHEN a shop owner of a shop changes its shop setup THEN ShopWorks SHALL accept the change
- **AC-008-2:** WHEN a manager or a mechanic of a shop tries to change its shop setup THEN ShopWorks SHALL NOT accept the change
- **AC-008-3:** WHEN a shop owner of one shop tries to change the shop setup of another shop THEN ShopWorks SHALL NOT accept the change

### REQ-009: One list of vehicle types

**Statement:** ShopWorks shall keep one list of vehicle types for all shops, starting with small car, large car, SUV/4x4 and van.
**Rationale:** A client's car has the same vehicle type at every shop.
**Depends on:** none

#### Acceptance criteria

- **AC-009-1:** WHEN no vehicle type has been added THEN ShopWorks SHALL hold the vehicle types small car, large car, SUV/4x4 and van
- **AC-009-2:** WHEN a shop owner gives a service a service offer THEN ShopWorks SHALL let them choose only a vehicle type from the list

### REQ-010: Add and rename vehicle types

**Statement:** ShopWorks shall let the platform operator add a vehicle type to the list and rename a vehicle type in it.
**Rationale:** The list grows as shops serve new kinds of car.
**Depends on:** REQ-009

#### Acceptance criteria

- **AC-010-1:** WHEN the platform operator adds a vehicle type THEN ShopWorks SHALL let the shop owners of every shop choose it for a service offer
- **AC-010-2:** WHEN the platform operator renames a vehicle type THEN ShopWorks SHALL show the new name wherever the vehicle type appears AND keep every service offer for it

### REQ-011: No removal of vehicle types

**Statement:** ShopWorks shall not let anyone remove a vehicle type from the list.
**Rationale:** No car and no service offer may lose its vehicle type.
**Depends on:** REQ-009

#### Acceptance criteria

- **AC-011-1:** WHEN the platform operator manages the list of vehicle types THEN ShopWorks SHALL NOT offer a way to remove a vehicle type

### REQ-012: Manage services

**Statement:** ShopWorks shall let a shop owner add a service, change it and withdraw it.
**Rationale:** Each shop decides what it sells.
**Depends on:** none

#### Acceptance criteria

- **AC-012-1:** WHEN a shop owner adds a service with a name, a price type and a choice of timed service or drop-off service THEN ShopWorks SHALL add the service to the shop
- **AC-012-2:** WHEN a shop owner withdraws a service THEN ShopWorks SHALL make it a withdrawn service

### REQ-013: Price type

**Statement:** ShopWorks shall give every service one price type, fixed price or from price, that applies to all of its service offers.
**Rationale:** Some services have a known cost, such as tyre fitting; others depend on what the shop finds, such as diagnostics.
**Depends on:** REQ-012

#### Acceptance criteria

- **AC-013-1:** WHEN a shop owner sets the price type of a service to from price THEN ShopWorks SHALL treat the service price of every service offer of the service as a from price
- **AC-013-2:** WHEN a shop owner sets the price type of a service to fixed price THEN ShopWorks SHALL treat the service price of every service offer of the service as a fixed price
- **AC-013-3:** WHEN a shop owner saves a service without a price type THEN ShopWorks SHALL refuse to save it

### REQ-014: Timed and drop-off services

**Statement:** ShopWorks shall make every service either a timed service or a drop-off service, as the shop owner chooses.
**Rationale:** Short jobs can be fitted into a bay at a set time; long repairs can only be estimated, so the client just brings the car in.
**Depends on:** REQ-012

#### Acceptance criteria

- **AC-014-1:** WHEN a shop owner saves a service as a timed service THEN ShopWorks SHALL give its service offers a service duration in minutes
- **AC-014-2:** WHEN a shop owner saves a service as a drop-off service THEN ShopWorks SHALL give its service offers a service duration in working days
- **AC-014-3:** WHEN a shop owner saves a service without choosing timed service or drop-off service THEN ShopWorks SHALL refuse to save it

### REQ-015: Service offers per vehicle type

**Statement:** ShopWorks shall offer a service at a shop only for the vehicle types for which the shop owner has given the service a service offer.
**Rationale:** A shop may not serve every kind of car, and its prices and times differ by vehicle type.
**Depends on:** REQ-009, REQ-012

#### Acceptance criteria

- **AC-015-1:** WHEN a service has service offers for small car and van AND a client's car is a van THEN ShopWorks SHALL let the client book the service for the car at the service price and service duration of the van service offer
- **AC-015-2:** WHEN a service has service offers for small car and van AND a client's car is a large car THEN ShopWorks SHALL NOT let the client book the service for the car

### REQ-016: Duration of a timed service

**Statement:** If a shop owner gives a service offer of a timed service a service duration that is shorter than 15 minutes, longer than 600 minutes or not a multiple of 5 minutes, then ShopWorks shall refuse it.
**Rationale:** Keeps durations realistic and aligned with visit times.
**Depends on:** REQ-014, REQ-015

#### Acceptance criteria

- **AC-016-1:** WHEN a shop owner gives a timed service a service duration of 15 minutes THEN ShopWorks SHALL save it
- **AC-016-2:** WHEN a shop owner gives a timed service a service duration of 600 minutes THEN ShopWorks SHALL save it
- **AC-016-3:** WHEN a shop owner gives a timed service a service duration of 10 minutes THEN ShopWorks SHALL refuse it and give the limits
- **AC-016-4:** WHEN a shop owner gives a timed service a service duration of 605 minutes THEN ShopWorks SHALL refuse it and give the limits
- **AC-016-5:** WHEN a shop owner gives a timed service a service duration of 47 minutes THEN ShopWorks SHALL refuse it and say that it must be a multiple of 5 minutes

### REQ-017: Duration of a drop-off service

**Statement:** If a shop owner gives a service offer of a drop-off service a service duration that is not a whole number of working days from 1 to 30, then ShopWorks shall refuse it.
**Rationale:** Long repairs are estimated in days, and a month is the longest a shop plans ahead for one.
**Depends on:** REQ-014, REQ-015

#### Acceptance criteria

- **AC-017-1:** WHEN a shop owner gives a drop-off service a service duration of 1 working day THEN ShopWorks SHALL save it
- **AC-017-2:** WHEN a shop owner gives a drop-off service a service duration of 30 working days THEN ShopWorks SHALL save it
- **AC-017-3:** WHEN a shop owner gives a drop-off service a service duration of 0 working days THEN ShopWorks SHALL refuse it and give the limits
- **AC-017-4:** WHEN a shop owner gives a drop-off service a service duration of 31 working days THEN ShopWorks SHALL refuse it and give the limits
- **AC-017-5:** WHEN a shop owner gives a drop-off service a service duration of 2.5 working days THEN ShopWorks SHALL refuse it and say that it must be a whole number of working days

### REQ-018: Service price limits

**Statement:** If a shop owner gives a service offer a service price below £0.00, above £10,000.00 or not in whole pence, then ShopWorks shall refuse it.
**Rationale:** Catches typing mistakes in prices clients will see.
**Depends on:** REQ-015

#### Acceptance criteria

- **AC-018-1:** WHEN a shop owner gives a service offer a service price of £0.00 THEN ShopWorks SHALL save it
- **AC-018-2:** WHEN a shop owner gives a service offer a service price of £10,000.00 THEN ShopWorks SHALL save it
- **AC-018-3:** WHEN a shop owner gives a service offer a service price of £10,000.01 THEN ShopWorks SHALL refuse it and give the limits
- **AC-018-4:** WHEN a shop owner gives a service offer a service price of £12.345 THEN ShopWorks SHALL refuse it and say that it must be in whole pence

### REQ-019: Deposit for a service

**Statement:** Where a shop owner marks a service as needing a deposit, ShopWorks shall hold one deposit amount in GBP for the service, the same for every vehicle type.
**Rationale:** A deposit protects bay and mechanic time against no-shows.
**Depends on:** REQ-012

#### Acceptance criteria

- **AC-019-1:** WHEN a shop owner marks a service as needing a deposit of £20.00 THEN ShopWorks SHALL hold a deposit of £20.00 for every service offer of the service
- **AC-019-2:** WHEN a shop owner marks a service as needing a deposit without giving an amount THEN ShopWorks SHALL refuse to save it
- **AC-019-3:** WHEN a service is not marked as needing a deposit THEN ShopWorks SHALL NOT hold a deposit for it

### REQ-020: Deposit limits

**Statement:** If a shop owner sets a deposit below £1.00, above the lowest service price of the service, or not in whole pence, then ShopWorks shall refuse it.
**Rationale:** A deposit is part of the price, so it may never exceed what the client pays for the service.
**Depends on:** REQ-018, REQ-019

#### Acceptance criteria

- **AC-020-1:** WHEN a shop owner sets a deposit of £1.00 for a service whose lowest service price is £50.00 THEN ShopWorks SHALL save it
- **AC-020-2:** WHEN a shop owner sets a deposit of £0.99 THEN ShopWorks SHALL refuse it and give the limits
- **AC-020-3:** WHEN a shop owner sets a deposit of £50.00 for a service whose lowest service price is £50.00 THEN ShopWorks SHALL save it
- **AC-020-4:** WHEN a shop owner sets a deposit of £50.01 for a service whose lowest service price is £50.00 THEN ShopWorks SHALL refuse it and give the limits
- **AC-020-5:** WHEN a service has a deposit of £20.00 AND a shop owner lowers a service price of the service to £19.99 THEN ShopWorks SHALL refuse the service price and say that it is below the deposit
- **AC-020-6:** WHEN a shop owner sets a deposit of £10.005 THEN ShopWorks SHALL refuse it and say that it must be in whole pence

### REQ-069: Cash deposit allowed

**Statement:** Where a service needs a deposit, ShopWorks shall let the shop owner allow the deposit to be paid as a cash deposit, and otherwise require it to be paid online.
**Rationale:** Some shops want the protection of an online deposit; others accept clients who prefer to pay in cash at the visit.
**Depends on:** REQ-019

#### Acceptance criteria

- **AC-069-1:** WHEN a shop owner marks a service as needing a deposit without allowing a cash deposit THEN ShopWorks SHALL require the deposit of the service to be paid online
- **AC-069-2:** WHEN a shop owner marks a service as needing a deposit and allows a cash deposit THEN ShopWorks SHALL let the deposit of the service be paid online or as a cash deposit

### REQ-021: Manage service bays

**Statement:** ShopWorks shall let a shop owner add, rename and remove the service bays of their shop.
**Rationale:** Bays are what a timed service books, so ShopWorks must know them.
**Depends on:** none

#### Acceptance criteria

- **AC-021-1:** WHEN a shop owner adds a service bay with a name THEN ShopWorks SHALL add it to the shop
- **AC-021-2:** WHEN a shop owner renames a service bay THEN ShopWorks SHALL show the new name wherever the service bay appears
- **AC-021-3:** WHEN a shop owner removes a service bay AND a bay plan for the future timed bookings exists without that service bay THEN ShopWorks SHALL remove it

### REQ-022: Services a service bay can take

**Statement:** ShopWorks shall let a shop owner choose, for each service bay, the services it can take.
**Rationale:** Not every bay has the equipment for every service, such as a tyre machine or a lift.
**Depends on:** REQ-012, REQ-021

#### Acceptance criteria

- **AC-022-1:** WHEN a shop owner chooses tyre fitting for one service bay only THEN ShopWorks SHALL take tyre fitting only in that service bay
- **AC-022-2:** WHEN a shop owner has not chosen a service for a service bay THEN ShopWorks SHALL NOT put that service in that service bay

### REQ-023: Bookable services

**Statement:** ShopWorks shall show a service on the booking page only while it is a bookable service.
**Rationale:** A client must not be able to book what the shop cannot do.
**Depends on:** REQ-012, REQ-015, REQ-022, REQ-194

#### Acceptance criteria

- **AC-023-1:** WHEN a service is not a withdrawn service AND has at least one service offer AND at least one service bay can take it AND it needs no deposit that must be paid online THEN ShopWorks SHALL show it on the booking page
- **AC-023-5:** WHEN a service needs a deposit that must be paid online AND the shop has no payment account THEN ShopWorks SHALL NOT show it on the booking page
- **AC-023-2:** WHEN a service is a withdrawn service THEN ShopWorks SHALL NOT show it on the booking page
- **AC-023-3:** WHEN a service has no service offer THEN ShopWorks SHALL NOT show it on the booking page
- **AC-023-4:** WHEN no service bay can take a service THEN ShopWorks SHALL NOT show it on the booking page

### REQ-024: Weekly opening hours

**Statement:** ShopWorks shall let a shop owner set each weekday of their shop as closed or as open from one opening time to one closing time.
**Rationale:** Visit times are offered only when the shop is open.
**Depends on:** none

#### Acceptance criteria

- **AC-024-1:** WHEN a shop owner sets Monday as open from 08:00 to 18:00 THEN ShopWorks SHALL hold the shop as open on Mondays from 08:00 to 18:00
- **AC-024-2:** WHEN a shop owner sets Sunday as closed THEN ShopWorks SHALL hold the shop as closed on Sundays

### REQ-025: Closing after opening

**Statement:** If a shop owner sets a closing time that is not later than the opening time of the same weekday, then ShopWorks shall refuse it.
**Rationale:** A visit must start and end within opening hours on one day.
**Depends on:** REQ-024

#### Acceptance criteria

- **AC-025-1:** WHEN a shop owner sets a weekday open from 08:00 to 08:00 THEN ShopWorks SHALL refuse it
- **AC-025-2:** WHEN a shop owner sets a weekday open from 18:00 to 08:00 THEN ShopWorks SHALL refuse it
- **AC-025-3:** WHEN a shop owner sets a weekday open from 08:00 to 08:01 THEN ShopWorks SHALL save it

### REQ-026: Closed dates

**Statement:** ShopWorks shall let a shop owner add and remove closed dates of their shop.
**Rationale:** Shops close on bank holidays and other days outside their weekly opening hours.
**Depends on:** REQ-024

#### Acceptance criteria

- **AC-026-1:** WHEN a shop owner adds a closed date on a weekday the shop is open THEN ShopWorks SHALL hold the shop as closed on that date
- **AC-026-2:** WHEN a shop owner removes a closed date THEN ShopWorks SHALL hold the shop as open on that date according to its weekly opening hours

### REQ-027: Slot step

**Statement:** ShopWorks shall let a shop owner set the slot step of their shop to 15, 30 or 60 minutes, with 30 minutes until they set it.
**Rationale:** Shops differ in how finely they plan their day.
**Depends on:** REQ-024

#### Acceptance criteria

- **AC-027-1:** WHEN a shop owner has not set the slot step THEN ShopWorks SHALL use a slot step of 30 minutes
- **AC-027-2:** WHEN a shop owner sets the slot step to 15 minutes AND the shop opens at 08:00 THEN ShopWorks SHALL use 08:00, 08:15, 08:30 and every 15 minutes after them as the only visit times of the day
- **AC-027-3:** WHEN a shop owner sets the slot step to any value other than 15, 30 or 60 minutes THEN ShopWorks SHALL refuse it

### REQ-028: Cancellation cut-off

**Statement:** ShopWorks shall let a shop owner set the cancellation cut-off of their shop to a whole number of hours from 0 to 168, with 24 hours until they set it.
**Rationale:** Each shop decides how late a client may still reschedule or cancel.
**Depends on:** none

#### Acceptance criteria

- **AC-028-1:** WHEN a shop owner has not set the cancellation cut-off THEN ShopWorks SHALL use 24 hours
- **AC-028-2:** WHEN a shop owner sets the cancellation cut-off to 0 hours THEN ShopWorks SHALL save it
- **AC-028-3:** WHEN a shop owner sets the cancellation cut-off to 168 hours THEN ShopWorks SHALL save it
- **AC-028-4:** WHEN a shop owner sets the cancellation cut-off to 169 hours THEN ShopWorks SHALL refuse it and give the limits

### REQ-029: Minimum notice

**Statement:** ShopWorks shall let a shop owner set the minimum notice of their shop to a whole number of hours from 0 to 72, with 2 hours until they set it.
**Rationale:** A shop needs time to confirm a booking and prepare for the visit.
**Depends on:** none

#### Acceptance criteria

- **AC-029-1:** WHEN a shop owner has not set the minimum notice THEN ShopWorks SHALL use 2 hours
- **AC-029-2:** WHEN a shop owner sets the minimum notice to 0 hours THEN ShopWorks SHALL save it
- **AC-029-3:** WHEN a shop owner sets the minimum notice to 72 hours THEN ShopWorks SHALL save it
- **AC-029-4:** WHEN a shop owner sets the minimum notice to 73 hours THEN ShopWorks SHALL refuse it and give the limits

### REQ-030: Booking horizon

**Statement:** ShopWorks shall let a shop owner set the booking horizon of their shop to a whole number of days from 1 to 180, with 60 days until they set it.
**Rationale:** A shop plans its days only so far ahead.
**Depends on:** none

#### Acceptance criteria

- **AC-030-1:** WHEN a shop owner has not set the booking horizon THEN ShopWorks SHALL use 60 days
- **AC-030-2:** WHEN a shop owner sets the booking horizon to 1 day THEN ShopWorks SHALL save it
- **AC-030-3:** WHEN a shop owner sets the booking horizon to 180 days THEN ShopWorks SHALL save it
- **AC-030-4:** WHEN a shop owner sets the booking horizon to 0 days THEN ShopWorks SHALL refuse it and give the limits
- **AC-030-5:** WHEN a shop owner sets the booking horizon to 181 days THEN ShopWorks SHALL refuse it and give the limits

### REQ-031: Daily drop-off limit

**Statement:** ShopWorks shall let a shop owner set the daily drop-off limit of their shop to a whole number from 0 to 50, with 3 until they set it.
**Rationale:** A drop-off booking takes no service bay when it is made, so the shop needs another way to avoid taking in more cars than it can handle.
**Depends on:** REQ-014

#### Acceptance criteria

- **AC-031-1:** WHEN a shop owner has not set the daily drop-off limit THEN ShopWorks SHALL use 3
- **AC-031-2:** WHEN a shop owner sets the daily drop-off limit to 0 THEN ShopWorks SHALL save it
- **AC-031-3:** WHEN a shop owner sets the daily drop-off limit to 50 THEN ShopWorks SHALL save it
- **AC-031-4:** WHEN a shop owner sets the daily drop-off limit to 51 THEN ShopWorks SHALL refuse it and give the limits

### REQ-202: Reminder lead time

**Statement:** ShopWorks shall let a shop owner set the reminder lead time of their shop to a whole number of hours from 2 to 72, with 24 hours until they set it.
**Rationale:** Each shop decides how far ahead its clients are reminded.
**Depends on:** REQ-008

#### Acceptance criteria

- **AC-202-1:** WHEN a shop owner has not set the reminder lead time THEN ShopWorks SHALL use 24 hours
- **AC-202-2:** WHEN a shop owner sets the reminder lead time to 2 or to 72 hours THEN ShopWorks SHALL save it
- **AC-202-3:** WHEN a shop owner sets the reminder lead time to 1 or to 73 hours THEN ShopWorks SHALL refuse it and give the limits

### REQ-032: Service changes apply to new bookings

**Statement:** When a shop owner changes or withdraws a service, ShopWorks shall keep the service price, price type, service duration and deposit of the existing bookings for that service unchanged.
**Rationale:** A client keeps the terms they booked on.
**Depends on:** REQ-012, REQ-013, REQ-015, REQ-019

#### Acceptance criteria

- **AC-032-1:** WHEN a booking was made at a service price of £60.00 AND the shop owner then changes the service price to £70.00 THEN ShopWorks SHALL keep £60.00 for that booking AND use £70.00 for bookings made after the change
- **AC-032-2:** WHEN a booking was made with a deposit of £20.00 AND the shop owner then changes the deposit to £30.00 THEN ShopWorks SHALL keep £20.00 for that booking
- **AC-032-3:** WHEN a shop owner withdraws a service that has a future booking THEN ShopWorks SHALL keep the future booking

### REQ-033: Cancellation cut-off at booking

**Statement:** ShopWorks shall keep for each booking the cancellation cut-off that was in force when the booking was made.
**Rationale:** The client was told the cut-off when they booked.
**Depends on:** REQ-028

#### Acceptance criteria

- **AC-033-1:** WHEN a booking was made while the cancellation cut-off was 24 hours AND the shop owner then sets it to 48 hours THEN ShopWorks SHALL keep 24 hours for that booking AND use 48 hours for bookings made after the change

### REQ-034: Opening-hours changes that conflict with bookings

**Statement:** If a change to the opening hours or closed dates would put the visit time of a future booking, or any part of the booked period of a future timed booking or of a bay reservation of a future booking, outside the opening hours, then ShopWorks shall refuse the change and list those bookings.
**Rationale:** A manager must move or cancel those bookings first, so that no client arrives at a closed shop.
**Depends on:** REQ-024, REQ-026

#### Acceptance criteria

- **AC-034-1:** WHEN a shop owner adds a closed date on which a future booking has its visit time THEN ShopWorks SHALL refuse the closed date AND list that booking
- **AC-034-2:** WHEN a future timed booking has the booked period from 16:00 to 17:30 AND a shop owner changes the closing time of that weekday to 17:00 THEN ShopWorks SHALL refuse the change AND list that booking
- **AC-034-3:** WHEN a future timed booking has the booked period from 16:00 to 17:30 AND a shop owner changes the closing time of that weekday to 17:30 THEN ShopWorks SHALL save the change
- **AC-034-4:** WHEN a shop owner changes the opening hours of a weekday on which no future booking has a visit time, a booked period or a bay reservation THEN ShopWorks SHALL save the change
- **AC-034-5:** WHEN a future drop-off booking has a bay reservation on a Tuesday from 16:00 to 18:00 AND a shop owner changes the closing time on Tuesdays to 17:00 THEN ShopWorks SHALL refuse the change AND list that booking

### REQ-035: Service-bay changes that conflict with bookings

**Statement:** If a shop owner removes a service bay, or removes a service from a service bay, and no bay plan for the future timed bookings would exist after the change, then ShopWorks shall refuse the change and list the bookings that could not be given a service bay.
**Rationale:** Every booked visit, whether or not it already has a bay reservation, must keep a service bay that can take it.
**Depends on:** REQ-021, REQ-022

#### Acceptance criteria

- **AC-035-1:** WHEN a shop owner removes a service bay that holds a bay reservation of a future booking THEN ShopWorks SHALL refuse the removal AND list that booking
- **AC-035-2:** WHEN a shop owner removes tyre fitting from a service bay that holds a bay reservation of a future booking for tyre fitting THEN ShopWorks SHALL refuse the change AND list that booking
- **AC-035-3:** WHEN a shop owner removes tyre fitting from a service bay AND a bay plan for the future timed bookings exists after the change THEN ShopWorks SHALL save the change
- **AC-035-4:** WHEN a shop has 3 service bays that can take a service AND 3 requested bookings for that service have overlapping booked periods AND the shop owner removes one of those service bays THEN ShopWorks SHALL refuse the removal AND list the booking that could not be given a service bay

### REQ-036: Booking-limit changes apply to new bookings

**Statement:** When a shop owner changes the slot step, the minimum notice, the booking horizon or the daily drop-off limit, ShopWorks shall keep the existing bookings unchanged.
**Rationale:** These limits govern making a booking, not bookings already made.
**Depends on:** REQ-027, REQ-029, REQ-030, REQ-031

#### Acceptance criteria

- **AC-036-1:** WHEN a date has 3 future bookings for drop-off services AND a shop owner lowers the daily drop-off limit to 2 THEN ShopWorks SHALL keep all 3 bookings
- **AC-036-2:** WHEN a future booking has the visit time 08:30 AND a shop owner changes the slot step from 30 to 60 minutes THEN ShopWorks SHALL keep the visit time 08:30
