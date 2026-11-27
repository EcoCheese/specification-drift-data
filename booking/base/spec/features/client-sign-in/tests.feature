# feature: client-sign-in
# requirements: REQ-037, REQ-038, REQ-039, REQ-040, REQ-041, REQ-042, REQ-043, REQ-044, REQ-045, REQ-046, REQ-047, REQ-048, REQ-049, REQ-050, REQ-051, REQ-052, REQ-053, REQ-054, REQ-055, REQ-056, REQ-057, REQ-058, REQ-059, REQ-060, REQ-061, REQ-062, REQ-063, REQ-064, REQ-065, REQ-066, REQ-067, REQ-068

Feature: Client sign-in

  @AC-037-1
  Scenario: TS-037-1-1 Code by SMS
    When a client asks to sign in with the UK mobile number 07700 900123
    Then ShopWorks shall send a one-time code by SMS to 07700900123

  @AC-037-2
  Scenario: TS-037-2-1 Code by email
    When a client asks to sign in with the email address anna@example.co.uk
    Then ShopWorks shall send a one-time code by email to anna@example.co.uk

  @AC-038-1
  Scenario: TS-038-1-1 UK mobile number starting 07
    When a client gives the phone number "07700 900123"
    Then ShopWorks shall accept it

  @AC-038-2
  Scenario: TS-038-2-1 UK mobile number starting +44 7
    When a client gives the phone number "+44 7700 900123"
    Then ShopWorks shall accept it as the UK mobile number 07700900123

  @AC-038-3
  Scenario: TS-038-3-1 UK landline number
    When a client gives the phone number "020 7946 0000"
    Then ShopWorks shall refuse it
    And ShopWorks shall say that only UK mobile numbers are accepted

  @AC-038-4
  Scenario: TS-038-4-1 Mobile number of another country
    When a client gives the phone number "+33 6 12 34 56 78"
    Then ShopWorks shall refuse it
    And ShopWorks shall say that only UK mobile numbers are accepted

  @AC-038-5
  Scenario Outline: TS-038-5-1 UK mobile number of the wrong length
    When a client gives the phone number "<number>"
    Then ShopWorks shall refuse it

    Examples:
      | number       |
      | 0770090012   |
      | 077009001234 |

  @AC-039-1
  Scenario: TS-039-1-1 Email address in the right form
    When a client gives the email address "anna@example.co.uk"
    Then ShopWorks shall accept it

  @AC-039-2
  Scenario Outline: TS-039-2-1 Email address in the wrong form
    When a client gives the email address "<address>"
    Then ShopWorks shall refuse it

    Examples:
      | address          |
      | anna.example.com |
      | @example.com     |
      | anna@example     |

  @AC-040-1
  Scenario: TS-040-1-1 Code of 6 digits
    When ShopWorks sends a one-time code
    Then the code shall consist of exactly 6 digits

  @AC-041-1
  Scenario: TS-041-1-1 Code entered just within its lifetime
    Given a one-time code was sent to 07700900123
    When the client enters the correct code 9 minutes 59 seconds later
    Then ShopWorks shall sign the client in

  @AC-041-2
  Scenario: TS-041-2-1 Code entered after its lifetime
    Given a one-time code was sent to 07700900123
    When the client enters the correct code 10 minutes 1 second later
    Then ShopWorks shall refuse the code
    And ShopWorks shall offer to send a new one

  @AC-042-1
  Scenario: TS-042-1-1 Code used twice
    Given the client has signed in with a one-time code
    When someone enters the same code again
    Then ShopWorks shall refuse the code

  @AC-043-1
  Scenario: TS-043-1-1 Correct code after 4 wrong entries
    Given a one-time code was sent to 07700900123
    And the code has been entered wrongly 4 times
    When the client enters the correct code within its lifetime
    Then ShopWorks shall accept the code

  @AC-043-2
  Scenario: TS-043-2-1 Correct code after 5 wrong entries
    Given a one-time code was sent to 07700900123
    And the code has been entered wrongly 5 times
    When the client enters the correct code
    Then ShopWorks shall refuse the code
    And ShopWorks shall offer to send a new one

  @AC-044-1
  Scenario: TS-044-1-1 New code asked for too soon
    Given a one-time code was sent to 07700900123
    When the client asks for a new code 59 seconds later
    Then ShopWorks shall not send a new code
    And ShopWorks shall say that 1 second remains

  @AC-044-2
  Scenario: TS-044-2-1 New code asked for after the wait
    Given a one-time code was sent to 07700900123
    When the client asks for a new code 60 seconds later
    Then ShopWorks shall send a new code to 07700900123

  @AC-045-1
  Scenario: TS-045-1-1 Fifth code within an hour
    Given 4 one-time codes were sent to 07700900123 within the last 60 minutes
    When the client asks for a new code
    Then ShopWorks shall send a new code to 07700900123

  @AC-045-2
  Scenario: TS-045-2-1 Sixth code within an hour
    Given 5 one-time codes were sent to 07700900123 within the last 60 minutes
    When the client asks for a new code
    Then ShopWorks shall not send a new code
    And ShopWorks shall say when the client can ask again

  @AC-046-1
  Scenario: TS-046-1-1 Earlier code after a new one was sent
    Given a first and then a second one-time code were sent to 07700900123
    When the client enters the first code within its lifetime
    Then ShopWorks shall refuse the code

  @AC-046-2
  Scenario: TS-046-2-1 Latest code after a new one was sent
    Given a first and then a second one-time code were sent to 07700900123
    When the client enters the second code within its lifetime
    Then ShopWorks shall accept the code

  @AC-047-1
  Scenario: TS-047-1-1 First sign-in creates a client account
    Given no client account has the contact 07700900123
    When a client enters a correct one-time code sent to 07700900123
    Then ShopWorks shall create a client account with the contact 07700900123
    And ShopWorks shall sign the client in to it

  @AC-047-2
  Scenario: TS-047-2-1 Later sign-in uses the existing client account
    Given a client account has the contact 07700900123
    When a client enters a correct one-time code sent to 07700900123
    Then ShopWorks shall not create a new client account

  @AC-048-1
  Scenario: TS-048-1-1 Name asked for a new client account
    Given ShopWorks has just created a client account
    Then ShopWorks shall ask for the client's full name before showing anything else

  @AC-048-2
  Scenario: TS-048-2-1 Shortest full name
    When a client gives the full name "J"
    Then ShopWorks shall save the full name

  @AC-048-3
  Scenario: TS-048-3-1 Longest full name
    When a client gives a full name of 100 characters
    Then ShopWorks shall save the full name

  @AC-048-4
  Scenario Outline: TS-048-4-1 Full name outside the limits
    When a client gives <name>
    Then ShopWorks shall refuse the full name
    And ShopWorks shall say that it must be from 1 to 100 characters

    Examples:
      | name                          |
      | an empty full name            |
      | a full name of 101 characters |

  @AC-048-5
  Scenario: TS-048-5-1 Client changes their full name
    Given a client account with the full name "Anna Smith"
    When the client changes the full name to "Anna Jones"
    Then ShopWorks shall save the full name "Anna Jones"

  @AC-049-1
  Scenario: TS-049-1-1 Sign in with the UK mobile number
    Given a client account with the contacts 07700900123 and anna@example.co.uk
    When the client signs in with a one-time code sent to 07700900123
    Then ShopWorks shall sign the client in to that client account

  @AC-049-2
  Scenario: TS-049-2-1 Sign in with the email address
    Given a client account with the contacts 07700900123 and anna@example.co.uk
    When the client signs in with a one-time code sent to anna@example.co.uk
    Then ShopWorks shall sign the client in to that client account

  @AC-050-1
  Scenario: TS-050-1-1 Browser closed
    Given a client is signed in
    When the client closes the browser and opens ShopWorks again
    Then ShopWorks shall ask the client to sign in

  @AC-051-1
  Scenario: TS-051-1-1 Action just before the inactivity limit
    Given a client is signed in
    When the client acts on ShopWorks 59 minutes after their last action
    Then ShopWorks shall keep the client session

  @AC-051-2
  Scenario: TS-051-2-1 Action at the inactivity limit
    Given a client is signed in
    When the client acts on ShopWorks 60 minutes after their last action
    Then ShopWorks shall ask the client to sign in

  @AC-052-1
  Scenario: TS-052-1-1 Client signs out
    Given a client is signed in
    When the client signs out
    Then ShopWorks shall end the client session
    And ShopWorks shall ask for sign-in before showing the client account again

  @AC-053-1
  Scenario: TS-053-1-1 Client adds an email address
    Given a client account with only the contact 07700900123
    When the client confirms anna@example.co.uk with a correct one-time code sent to it
    Then the client account shall have the contacts 07700900123 and anna@example.co.uk

  @AC-053-2
  Scenario: TS-053-2-1 New contact not confirmed
    Given a client account with only the contact 07700900123
    When the client enters anna@example.co.uk but not the one-time code sent to it
    Then ShopWorks shall not add anna@example.co.uk to the client account

  @AC-054-1
  Scenario: TS-054-1-1 Client replaces the UK mobile number
    Given a client account with the contact 07700900123
    When the client replaces it with 07700900456 and confirms it with a correct one-time code
    Then the client account shall have the UK mobile number 07700900456 only

  @AC-054-2
  Scenario: TS-054-2-1 Replacement contact not confirmed
    Given a client account with the contact 07700900123
    When the client enters 07700900456 as a replacement but not the one-time code sent to it
    Then the client account shall keep the contact 07700900123

  @AC-055-1
  Scenario: TS-055-1-1 Contact already on another client account
    Given anna@example.co.uk is on another client account
    When a client tries to add anna@example.co.uk to their client account
    Then ShopWorks shall refuse it

  @AC-055-2
  Scenario: TS-055-2-1 Contact on no client account
    Given anna@example.co.uk is on no client account
    When a client tries to add anna@example.co.uk to their client account
    Then ShopWorks shall send a one-time code to anna@example.co.uk

  @AC-056-1
  Scenario: TS-056-1-1 Removing one of two contacts
    Given a client account with the contacts 07700900123 and anna@example.co.uk
    When the client removes anna@example.co.uk
    Then the client account shall have only the contact 07700900123

  @AC-056-2
  Scenario: TS-056-2-1 Removing the last contact
    Given a client account with only the contact 07700900123
    Then ShopWorks shall not let the client remove 07700900123

  @AC-057-1
  Scenario: TS-057-1-1 Client adds a car
    When a client adds a car with the registration number "AB12CDE" and the vehicle type "small car"
    Then ShopWorks shall add the car to the client account

  @AC-057-2
  Scenario Outline: TS-057-2-1 Car without a required detail
    When a client adds a car without <detail>
    Then ShopWorks shall refuse the car
    And ShopWorks shall say that <detail> is missing

    Examples:
      | detail                  |
      | a registration number   |
      | a vehicle type          |

  @AC-057-3
  Scenario Outline: TS-057-3-1 Make or model too long
    When a client adds a car with a <detail> of 51 characters
    Then ShopWorks shall refuse the car
    And ShopWorks shall say that the limit is 50 characters

    Examples:
      | detail |
      | make   |
      | model  |

  @AC-057-4
  Scenario: TS-057-4-1 Make and model at the limit
    When a client adds a car with a make of 50 characters and a model of 50 characters
    Then ShopWorks shall save the make and the model

  @AC-057-5
  Scenario Outline: TS-057-5-1 Year at the limits
    Given the current year is 2026
    When a client adds a car with the year <year>
    Then ShopWorks shall save the year

    Examples:
      | year |
      | 1900 |
      | 2027 |

  @AC-057-6
  Scenario Outline: TS-057-6-1 Year outside the limits
    Given the current year is 2026
    When a client adds a car with the year <year>
    Then ShopWorks shall refuse the year
    And ShopWorks shall say that it must be from 1900 to 2027

    Examples:
      | year |
      | 1899 |
      | 2028 |

  @AC-058-1
  Scenario: TS-058-1-1 Registration number typed with spaces and small letters
    When a client gives the registration number "ab12 cde"
    Then ShopWorks shall hold it as "AB12CDE"

  @AC-058-2
  Scenario: TS-058-2-1 Shortest registration number
    When a client gives the registration number "A1"
    Then ShopWorks shall accept it

  @AC-058-3
  Scenario Outline: TS-058-3-1 Registration number of the wrong length
    When a client gives the registration number "<number>"
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be from 2 to 7 letters and digits

    Examples:
      | number    |
      | A         |
      | AB12 CDEF |

  @AC-058-4
  Scenario: TS-058-4-1 Registration number with another character
    When a client gives the registration number "AB12-CDE"
    Then ShopWorks shall refuse it

  @AC-059-1
  Scenario: TS-059-1-1 Registration number on another client account
    Given the car "AB12CDE" is on another client account
    When a client adds a car with the registration number "AB12CDE"
    Then ShopWorks shall refuse the car
    And ShopWorks shall tell the client to contact the platform operator

  @AC-059-2
  Scenario: TS-059-2-1 Registration number already on the client's own account
    Given the car "AB12CDE" is on the client's own client account
    When the client adds a car with the registration number "ab12 cde"
    Then ShopWorks shall refuse the car
    And ShopWorks shall say that it is already on their account

  @AC-060-1
  Scenario: TS-060-1-1 Platform operator moves a sold car
    Given the car "AB12CDE" is on the client account of "Anna" with no open booking
    And "Anna" has a past booking for "AB12CDE"
    When the platform operator moves "AB12CDE" to the client account of "Ben"
    Then "AB12CDE" shall be on the client account of "Ben" only
    And the past booking shall stay on the client account of "Anna"

  @AC-060-2
  Scenario: TS-060-2-1 Car with an open booking cannot be moved
    Given the car "AB12CDE" has an open booking
    When the platform operator tries to move "AB12CDE" to another client account
    Then ShopWorks shall refuse it

  @AC-061-1
  Scenario: TS-061-1-1 Tenth car
    Given a client account holds 9 cars
    When the client adds a car
    Then ShopWorks shall add the car

  @AC-061-2
  Scenario: TS-061-2-1 Eleventh car
    Given a client account holds 10 cars
    When the client adds a car
    Then ShopWorks shall refuse the car
    And ShopWorks shall say that the limit is 10 cars

  @AC-062-1
  Scenario: TS-062-1-1 Model changed on a car with an open booking
    Given the car "AB12CDE" has an open booking
    When the client changes its model to "Focus"
    Then ShopWorks shall save the model "Focus"

  @AC-063-1
  Scenario: TS-063-1-1 Vehicle type changed on a car without an open booking
    Given the car "AB12CDE" has no open booking
    When the client changes its vehicle type to "large car"
    Then ShopWorks shall save the vehicle type "large car"

  @AC-063-2
  Scenario: TS-063-2-1 Car without an open booking removed
    Given the car "AB12CDE" has no open booking
    When the client removes it
    Then ShopWorks shall remove "AB12CDE" from the client account

  @AC-063-3
  Scenario Outline: TS-063-3-1 Car with an open booking
    Given the car "AB12CDE" has an open booking
    When the client tries to <change>
    Then ShopWorks shall refuse it
    And ShopWorks shall name the open booking

    Examples:
      | change                                    |
      | change its vehicle type to "large car"    |
      | remove it                                 |

  @AC-064-1
  Scenario: TS-064-1-1 Registration number cannot be changed
    When a client edits the car "AB12CDE"
    Then ShopWorks shall not offer a way to change its registration number

  @AC-065-1
  Scenario: TS-065-1-1 Client closes an account without open bookings
    Given a client has no open booking
    When the client closes their client account
    Then ShopWorks shall close it

  @AC-065-2
  Scenario: TS-065-2-1 Client with an open booking cannot close the account
    Given a client has an open booking
    When the client tries to close their client account
    Then ShopWorks shall refuse it
    And ShopWorks shall name the open booking

  @AC-066-1
  Scenario: TS-066-1-1 Closing removes contacts and cars and ends sessions
    Given a client is signed in to the same client account on a phone and a laptop
    When the client closes the client account on the phone
    Then ShopWorks shall delete its contacts and cars
    And ShopWorks shall end the client sessions on the phone and the laptop

  @AC-066-2
  Scenario: TS-066-2-1 Shops keep past bookings with the name and registration number
    Given the client "Anna Smith" with the contact 07700900123 has a past booking with "Kwik Garage" for the car "AB12CDE"
    When "Anna Smith" closes the client account
    Then "Kwik Garage" shall keep the past booking with the client's full name "Anna Smith" and the registration number "AB12CDE"
    And the past booking shall not show the contact 07700900123

  @AC-066-3
  Scenario: TS-066-3-1 Former contact signs in again
    Given a client account with the contact 07700900123 has been closed
    When someone signs in with a correct one-time code sent to 07700900123
    Then ShopWorks shall create a new client account

  @AC-066-4
  Scenario: TS-066-4-1 Former car added again
    Given a client account with the car "AB12CDE" has been closed
    When a client adds a car with the registration number "AB12CDE"
    Then ShopWorks shall add the car

  @AC-067-1
  Scenario: TS-067-1-1 Shop sees only the booked car
    Given a client has the cars "AB12CDE" and "XY34ZZZ"
    And the client has a booking with "Kwik Garage" for "AB12CDE"
    Then ShopWorks shall show the managers of "Kwik Garage" the client's full name, contacts and "AB12CDE"
    And ShopWorks shall not show them "XY34ZZZ"

  @AC-067-2
  Scenario: TS-067-2-1 Shop without bookings of the client
    Given a client has no booking with "Fast Fit"
    Then ShopWorks shall not show the shop staff of "Fast Fit" anything about the client

  @AC-067-3
  Scenario: TS-067-3-1 Shops do not see each other's bookings
    Given a client has bookings with "Kwik Garage" and "Fast Fit"
    Then ShopWorks shall not show "Kwik Garage" the booking with "Fast Fit"
    And ShopWorks shall not show "Fast Fit" the booking with "Kwik Garage"

  @AC-068-1
  Scenario: TS-068-1-1 Not signed in
    Given someone is not signed in
    When they open a page of a client account
    Then ShopWorks shall ask them to sign in

  @AC-068-2
  Scenario: TS-068-2-1 Signed in to another client account
    Given a client is signed in to their own client account
    When they open a page of another client account
    Then ShopWorks shall not show it
