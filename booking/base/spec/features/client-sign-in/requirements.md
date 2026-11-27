---
feature: client-sign-in
requirements: [REQ-037, REQ-038, REQ-039, REQ-040, REQ-041, REQ-042, REQ-043, REQ-044, REQ-045, REQ-046, REQ-047, REQ-048, REQ-049, REQ-050, REQ-051, REQ-052, REQ-053, REQ-054, REQ-055, REQ-056, REQ-057, REQ-058, REQ-059, REQ-060, REQ-061, REQ-062, REQ-063, REQ-064, REQ-065, REQ-066, REQ-067, REQ-068]
depends_on_features: [shop-setup]
---

# Client sign-in

A client signs in to ShopWorks with a one-time code sent to a UK mobile number or an email address, without a password; the first sign-in creates their client account, which works at every shop. The client keeps their contacts and their cars on the account and can close it. A shop sees a client's details only through the client's bookings with that shop.

### REQ-037: Request a one-time code

**Statement:** When a client asks to sign in with a UK mobile number or an email address, ShopWorks shall send a one-time code to it.
**Rationale:** Clients sign in without a password, by proving they hold the contact.
**Depends on:** none

#### Acceptance criteria

- **AC-037-1:** WHEN a client asks to sign in with a UK mobile number THEN ShopWorks SHALL send a one-time code to it by SMS
- **AC-037-2:** WHEN a client asks to sign in with an email address THEN ShopWorks SHALL send a one-time code to it by email

### REQ-038: UK mobile numbers only

**Statement:** If a client gives a phone number that is not a UK mobile number, then ShopWorks shall refuse it.
**Rationale:** SMS codes and notices reach only mobile numbers, and ShopWorks serves the United Kingdom.
**Depends on:** none

#### Acceptance criteria

- **AC-038-1:** WHEN a client gives the phone number 07700 900123 THEN ShopWorks SHALL accept it
- **AC-038-2:** WHEN a client gives the phone number +44 7700 900123 THEN ShopWorks SHALL accept it as the same number as 07700900123
- **AC-038-3:** WHEN a client gives a UK landline number such as 020 7946 0000 THEN ShopWorks SHALL refuse it and say that only UK mobile numbers are accepted
- **AC-038-4:** WHEN a client gives a mobile number of another country such as +33 6 12 34 56 78 THEN ShopWorks SHALL refuse it and say that only UK mobile numbers are accepted
- **AC-038-5:** WHEN a client gives 07 followed by 8 or by 10 digits THEN ShopWorks SHALL refuse it

### REQ-039: Email address form

**Statement:** If a client gives an email address that does not have one @ with at least one character before it and a domain containing a dot after it, then ShopWorks shall refuse it.
**Rationale:** Catches typing mistakes before a code is sent nowhere.
**Depends on:** none

#### Acceptance criteria

- **AC-039-1:** WHEN a client gives the email address anna@example.co.uk THEN ShopWorks SHALL accept it
- **AC-039-2:** WHEN a client gives an email address without @, with nothing before the @, or with a domain without a dot THEN ShopWorks SHALL refuse it

### REQ-040: One-time code form

**Statement:** ShopWorks shall make every one-time code 6 digits long.
**Rationale:** Short enough to type from an SMS, long enough not to be guessed within the allowed tries.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-040-1:** WHEN ShopWorks sends a one-time code THEN the code SHALL consist of exactly 6 digits

### REQ-041: One-time code lifetime

**Statement:** If a client enters a one-time code more than 10 minutes after it was sent, then ShopWorks shall refuse it.
**Rationale:** Limits the time in which an intercepted code can be used.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-041-1:** WHEN a client enters the correct one-time code 9 minutes 59 seconds after it was sent THEN ShopWorks SHALL sign the client in
- **AC-041-2:** WHEN a client enters the correct one-time code 10 minutes 1 second after it was sent THEN ShopWorks SHALL refuse it and offer to send a new one

### REQ-042: One-time code used once

**Statement:** ShopWorks shall accept each one-time code for one sign-in or one contact confirmation only.
**Rationale:** A code seen once cannot be used again.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-042-1:** WHEN a client enters a one-time code that has already been accepted THEN ShopWorks SHALL refuse it

### REQ-043: Wrong one-time code entries

**Statement:** If a one-time code has been entered wrongly 5 times, then ShopWorks shall refuse that code from then on.
**Rationale:** Stops anyone from guessing a code.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-043-1:** WHEN a one-time code has been entered wrongly 4 times AND the client then enters the correct code within its lifetime THEN ShopWorks SHALL accept it
- **AC-043-2:** WHEN a one-time code has been entered wrongly 5 times AND the client then enters the correct code THEN ShopWorks SHALL refuse it and offer to send a new one

### REQ-044: Wait before a new code

**Statement:** If a client asks for a new one-time code less than 60 seconds after the last one was sent to the same contact, then ShopWorks shall refuse to send it.
**Rationale:** Limits SMS cost and floods of messages to one contact.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-044-1:** WHEN a client asks for a new one-time code 59 seconds after the last one was sent to the same contact THEN ShopWorks SHALL NOT send it AND SHALL say how many seconds remain
- **AC-044-2:** WHEN a client asks for a new one-time code 60 seconds after the last one was sent to the same contact THEN ShopWorks SHALL send it

### REQ-045: One-time codes per hour

**Statement:** If 5 one-time codes have been sent to a contact within the last 60 minutes, then ShopWorks shall refuse to send another one to it.
**Rationale:** Limits SMS cost and abuse of a contact that is not the client's.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-045-1:** WHEN 4 one-time codes have been sent to a contact within the last 60 minutes THEN ShopWorks SHALL send a fifth one on request
- **AC-045-2:** WHEN 5 one-time codes have been sent to a contact within the last 60 minutes THEN ShopWorks SHALL NOT send another one AND SHALL say when the client can ask again

### REQ-046: New code replaces the old one

**Statement:** When ShopWorks sends a new one-time code to a contact, ShopWorks shall refuse every earlier one-time code sent to that contact.
**Rationale:** Only the latest code the client received works, so no forgotten code stays usable.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-046-1:** WHEN a client has received a second one-time code AND enters the first one within its lifetime THEN ShopWorks SHALL refuse it
- **AC-046-2:** WHEN a client has received a second one-time code AND enters the second one within its lifetime THEN ShopWorks SHALL accept it

### REQ-047: Client account created at first sign-in

**Statement:** When a client enters a correct one-time code for a contact that is on no client account, ShopWorks shall create a client account with that contact.
**Rationale:** Clients get an account without a separate registration.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-047-1:** WHEN a client enters a correct one-time code for a contact that is on no client account THEN ShopWorks SHALL create a client account with that contact AND sign the client in
- **AC-047-2:** WHEN a client enters a correct one-time code for a contact that is on a client account THEN ShopWorks SHALL NOT create a new client account

### REQ-048: Client name

**Statement:** While a client account has no name, ShopWorks shall ask the signed-in client for their full name of 1 to 100 characters before letting them do anything else.
**Rationale:** Shops need to know who is coming.
**Depends on:** REQ-047

#### Acceptance criteria

- **AC-048-1:** WHEN ShopWorks has just created a client account THEN ShopWorks SHALL ask for the client's full name before showing anything else
- **AC-048-2:** WHEN the client gives a full name of 1 character THEN ShopWorks SHALL save it
- **AC-048-3:** WHEN the client gives a full name of 100 characters THEN ShopWorks SHALL save it
- **AC-048-4:** WHEN the client gives an empty full name or one of 101 characters THEN ShopWorks SHALL refuse it and give the limits
- **AC-048-5:** WHEN the client changes their full name later to one of 1 to 100 characters THEN ShopWorks SHALL save it

### REQ-049: Sign in with either contact

**Statement:** When a client enters a correct one-time code for a contact on their client account, ShopWorks shall sign them in to that client account.
**Rationale:** A client with both a UK mobile number and an email address can sign in with whichever is at hand.
**Depends on:** REQ-037, REQ-053

#### Acceptance criteria

- **AC-049-1:** WHEN a client account has a UK mobile number and an email address AND the client signs in with a code sent to the UK mobile number THEN ShopWorks SHALL sign them in to that client account
- **AC-049-2:** WHEN a client account has a UK mobile number and an email address AND the client signs in with a code sent to the email address THEN ShopWorks SHALL sign them in to the same client account

### REQ-050: Session ends with the browser

**Statement:** When a client closes their browser, ShopWorks shall end their client session.
**Rationale:** Clients often book from shared devices.
**Depends on:** REQ-049

#### Acceptance criteria

- **AC-050-1:** WHEN a signed-in client closes their browser AND opens ShopWorks again THEN ShopWorks SHALL ask them to sign in

### REQ-051: Session ends after inactivity

**Statement:** If a client has done nothing on ShopWorks for 60 minutes, then ShopWorks shall end their client session.
**Rationale:** Ends a forgotten session on a shared or lost device.
**Depends on:** REQ-049

#### Acceptance criteria

- **AC-051-1:** WHEN a signed-in client acts on ShopWorks 59 minutes after their last action THEN ShopWorks SHALL keep the client session
- **AC-051-2:** WHEN a signed-in client acts on ShopWorks 60 minutes after their last action THEN ShopWorks SHALL ask them to sign in

### REQ-052: Sign out

**Statement:** When a client signs out, ShopWorks shall end their client session.
**Rationale:** A client can end the session at once on a shared device.
**Depends on:** REQ-049

#### Acceptance criteria

- **AC-052-1:** WHEN a signed-in client signs out THEN ShopWorks SHALL end the client session AND ask for sign-in before showing the client account again

### REQ-053: Add a contact

**Statement:** When a client confirms a new contact with a correct one-time code sent to it, ShopWorks shall add the contact to their client account.
**Rationale:** A client can sign in and get notices on both a UK mobile number and an email address.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-053-1:** WHEN a client account has only a UK mobile number AND the client confirms an email address with a correct one-time code THEN ShopWorks SHALL add the email address to the client account
- **AC-053-2:** WHEN a client enters a new contact but not the one-time code sent to it THEN ShopWorks SHALL NOT add the contact

### REQ-054: Replace a contact

**Statement:** When a client confirms a replacement contact with a correct one-time code sent to it, ShopWorks shall replace the old contact of the same kind with it.
**Rationale:** Clients change phone numbers and email addresses.
**Depends on:** REQ-037

#### Acceptance criteria

- **AC-054-1:** WHEN a client replaces their UK mobile number with a new one and confirms it with a correct one-time code THEN ShopWorks SHALL hold only the new UK mobile number on the client account
- **AC-054-2:** WHEN a client enters a replacement contact but not the one-time code sent to it THEN ShopWorks SHALL keep the old contact

### REQ-055: Contact on one account only

**Statement:** If a client tries to add a contact that is on another client account, then ShopWorks shall refuse it.
**Rationale:** Each contact signs in to exactly one client account.
**Depends on:** REQ-053, REQ-054

#### Acceptance criteria

- **AC-055-1:** WHEN a client tries to add or replace a contact with one that is on another client account THEN ShopWorks SHALL refuse it
- **AC-055-2:** WHEN a client tries to add or replace a contact with one that is on no client account THEN ShopWorks SHALL send a one-time code to it

### REQ-056: At least one contact

**Statement:** ShopWorks shall not let a client remove the last contact of their client account.
**Rationale:** Without a contact the client could not sign in or get notices.
**Depends on:** REQ-053

#### Acceptance criteria

- **AC-056-1:** WHEN a client account has a UK mobile number and an email address AND the client removes the email address THEN ShopWorks SHALL remove it
- **AC-056-2:** WHEN a client account has only one contact THEN ShopWorks SHALL NOT let the client remove it

### REQ-057: Add a car

**Statement:** ShopWorks shall let a client add a car to their client account with a registration number and a vehicle type, and optionally a make, a model and a year.
**Rationale:** Shops need to know which car is coming, and the vehicle type sets the service price and service duration.
**Depends on:** REQ-009, REQ-049

#### Acceptance criteria

- **AC-057-1:** WHEN a client adds a car with a registration number and a vehicle type THEN ShopWorks SHALL add the car to their client account
- **AC-057-2:** WHEN a client adds a car without a registration number or without a vehicle type THEN ShopWorks SHALL refuse it and name the missing detail
- **AC-057-3:** WHEN a client adds a car with a make or a model of 51 characters THEN ShopWorks SHALL refuse it and give the limit of 50 characters
- **AC-057-4:** WHEN a client adds a car with a make and a model of 50 characters each THEN ShopWorks SHALL save them
- **AC-057-5:** WHEN a client adds a car with the year 1900 or with next year THEN ShopWorks SHALL save it
- **AC-057-6:** WHEN a client adds a car with the year 1899 or with the year after next THEN ShopWorks SHALL refuse it and give the limits

### REQ-058: Registration number form

**Statement:** ShopWorks shall accept as a registration number only 2 to 7 letters A–Z and digits, ignoring spaces and holding letters in capitals.
**Rationale:** Matches UK registration marks and lets the same mark be recognised however it is typed.
**Depends on:** REQ-057

#### Acceptance criteria

- **AC-058-1:** WHEN a client gives the registration number "ab12 cde" THEN ShopWorks SHALL hold it as "AB12CDE"
- **AC-058-2:** WHEN a client gives a registration number of 2 characters THEN ShopWorks SHALL accept it
- **AC-058-3:** WHEN a client gives a registration number of 1 character or of 8 characters, not counting spaces THEN ShopWorks SHALL refuse it and give the limits
- **AC-058-4:** WHEN a client gives a registration number with a character other than a letter, a digit or a space THEN ShopWorks SHALL refuse it

### REQ-059: Registration number on one account only

**Statement:** If a client adds a car whose registration number is on another client account, then ShopWorks shall refuse the car and tell the client to contact the platform operator.
**Rationale:** A car belongs to one client account; a sold car is moved by the platform operator.
**Depends on:** REQ-057, REQ-058

#### Acceptance criteria

- **AC-059-1:** WHEN a client adds a car with a registration number that is on another client account THEN ShopWorks SHALL refuse the car AND tell the client to contact the platform operator
- **AC-059-2:** WHEN a client adds a car with a registration number that is already on their own client account THEN ShopWorks SHALL refuse the car AND say that it is already on their account

### REQ-060: Platform operator moves a car

**Statement:** ShopWorks shall let the platform operator move a car that has no open booking from one client account to another.
**Rationale:** When a car is sold, its new owner must be able to book for it.
**Depends on:** REQ-057

#### Acceptance criteria

- **AC-060-1:** WHEN the platform operator moves a car with no open booking to another client account THEN ShopWorks SHALL hold the car on the other client account only AND keep the past bookings for the car on the first client account
- **AC-060-2:** WHEN the platform operator tries to move a car that has an open booking THEN ShopWorks SHALL refuse it

### REQ-061: Cars per account

**Statement:** If a client adds a car to a client account that already holds 10 cars, then ShopWorks shall refuse it.
**Rationale:** A private client does not need more, and the limit stops misuse.
**Depends on:** REQ-057

#### Acceptance criteria

- **AC-061-1:** WHEN a client account holds 9 cars AND the client adds a car THEN ShopWorks SHALL add it
- **AC-061-2:** WHEN a client account holds 10 cars AND the client adds a car THEN ShopWorks SHALL refuse it and give the limit

### REQ-062: Edit make, model and year

**Statement:** ShopWorks shall let a client change the make, model and year of their car at any time.
**Rationale:** These details only help the shop and do not affect bookings.
**Depends on:** REQ-057

#### Acceptance criteria

- **AC-062-1:** WHEN a car has an open booking AND the client changes its model THEN ShopWorks SHALL save the change

### REQ-063: Vehicle type change and car removal

**Statement:** While a car has an open booking, ShopWorks shall not let the client change its vehicle type or remove it.
**Rationale:** The vehicle type set the service price and service duration of the booking, and the shop needs the car's details until the booking is done.
**Depends on:** REQ-057

#### Acceptance criteria

- **AC-063-1:** WHEN a car has no open booking AND the client changes its vehicle type THEN ShopWorks SHALL save the change
- **AC-063-2:** WHEN a car has no open booking AND the client removes it THEN ShopWorks SHALL remove it from the client account
- **AC-063-3:** WHEN a car has an open booking AND the client tries to change its vehicle type or remove it THEN ShopWorks SHALL refuse AND name the open booking

### REQ-064: Registration number fixed

**Statement:** ShopWorks shall not let a client change the registration number of a car.
**Rationale:** A different registration number is a different car.
**Depends on:** REQ-057

#### Acceptance criteria

- **AC-064-1:** WHEN a client edits a car THEN ShopWorks SHALL NOT offer a way to change its registration number

### REQ-065: Close a client account

**Statement:** ShopWorks shall let a client close their client account while it has no open booking.
**Rationale:** Clients can leave ShopWorks, but not in the middle of work the shop is doing for them.
**Depends on:** REQ-047

#### Acceptance criteria

- **AC-065-1:** WHEN a client with no open booking closes their client account THEN ShopWorks SHALL close it
- **AC-065-2:** WHEN a client with an open booking tries to close their client account THEN ShopWorks SHALL refuse AND name the open booking

### REQ-066: What closing an account removes

**Statement:** When a client account is closed, ShopWorks shall delete its contacts and cars, end all its client sessions and keep only the client's full name and the car's registration number on its past bookings.
**Rationale:** The client's personal details go, while shops keep the record of the work they did and the history of each car.
**Depends on:** REQ-065

#### Acceptance criteria

- **AC-066-1:** WHEN a client account is closed THEN ShopWorks SHALL delete its contacts and cars AND end every client session of it on every device
- **AC-066-2:** WHEN a client account is closed THEN ShopWorks SHALL keep the past bookings of the client at each shop with the client's full name and the car's registration number AND SHALL NOT keep the client's contacts on them
- **AC-066-3:** WHEN a client account has been closed AND someone signs in with one of its former contacts THEN ShopWorks SHALL create a new client account
- **AC-066-4:** WHEN a client account has been closed AND a client adds a car with one of its former registration numbers THEN ShopWorks SHALL add the car

### REQ-067: Client details seen by a shop

**Statement:** ShopWorks shall show the shop staff of a shop a client's full name, contacts and cars only if the client has a booking with that shop, and then only the cars of those bookings.
**Rationale:** One client account works at every shop, but each shop sees only what its own bookings need.
**Depends on:** REQ-047, REQ-057

#### Acceptance criteria

- **AC-067-1:** WHEN a client has a booking with a shop for one of their two cars THEN ShopWorks SHALL show the managers of that shop the client's full name, contacts and that car AND SHALL NOT show the other car
- **AC-067-2:** WHEN a client has no booking with a shop THEN ShopWorks SHALL NOT show the shop staff of that shop anything about the client
- **AC-067-3:** WHEN a client has bookings with two shops THEN ShopWorks SHALL NOT show either shop the bookings with the other

### REQ-068: Client account only for its client

**Statement:** ShopWorks shall show a client account, its cars and its bookings only to the client signed in to it.
**Rationale:** Protects clients' personal details.
**Depends on:** REQ-049

#### Acceptance criteria

- **AC-068-1:** WHEN someone who is not signed in opens a page of a client account THEN ShopWorks SHALL ask them to sign in
- **AC-068-2:** WHEN a client signed in to one client account opens a page of another client account THEN ShopWorks SHALL NOT show it
