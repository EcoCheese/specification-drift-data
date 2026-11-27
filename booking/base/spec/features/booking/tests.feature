# feature: booking
# requirements: REQ-070, REQ-071, REQ-072, REQ-073, REQ-074, REQ-075, REQ-076, REQ-077, REQ-078, REQ-079, REQ-080, REQ-081, REQ-082, REQ-083, REQ-084, REQ-085, REQ-086, REQ-087, REQ-088, REQ-089, REQ-090, REQ-091, REQ-092, REQ-093, REQ-094, REQ-095, REQ-096, REQ-097, REQ-155

Feature: Booking

  Background:
    Given a shop "Kwik Garage" open from 08:00 to 18:00 on weekdays with a slot step of 30 minutes
    And the manager "Mark" of "Kwik Garage"
    And the client "Anna" with the car "AB12CDE" of the vehicle type "van"

  @AC-070-1
  Scenario: TS-070-1-1 From price before a car is chosen
    Given "Tyre fitting" has the price type fixed price and service offers at £15.00 and £25.00
    When someone opens the booking page of "Kwik Garage" without choosing a car
    Then ShopWorks shall show "Tyre fitting" as "from £15.00"

  @AC-070-2
  Scenario: TS-070-2-1 Booking page without signing in
    Given someone is not signed in
    When they open the booking page of "Kwik Garage"
    Then ShopWorks shall show the bookable services of "Kwik Garage" with their from prices

  @AC-071-1
  Scenario: TS-071-1-1 Sign-in asked before choosing a car
    Given someone is not signed in and is on the booking page of "Kwik Garage"
    When they go on to choose a car
    Then ShopWorks shall ask them to sign in
    And after sign-in ShopWorks shall return them to the booking page of "Kwik Garage"

  @AC-071-2
  Scenario: TS-071-2-1 Signed-in client chooses a car
    Given Anna is signed in
    When Anna goes on to choose a car on the booking page of "Kwik Garage"
    Then ShopWorks shall let Anna choose "AB12CDE" or add a car

  @AC-072-1
  Scenario: TS-072-1-1 Fixed price for the chosen car
    Given "Tyre fitting" has the price type fixed price and a "van" service offer at £25.00
    When Anna chooses "AB12CDE"
    Then ShopWorks shall show "Tyre fitting" at £25.00

  @AC-072-2
  Scenario: TS-072-2-1 From price for the chosen car
    Given "Diagnostics" has the price type from price and a "van" service offer at £60.00
    When Anna chooses "AB12CDE"
    Then ShopWorks shall show "Diagnostics" at "from £60.00"

  @AC-072-3
  Scenario: TS-072-3-1 Service without an offer for the chosen car
    Given Anna also has the car "XY34ZZZ" of the vehicle type "large car"
    And "Wheel alignment" has no service offer for "large car"
    When Anna chooses "XY34ZZZ"
    Then ShopWorks shall not show "Wheel alignment"

  @AC-073-1
  Scenario: TS-073-1-1 One service
    When Anna chooses 1 service
    Then ShopWorks shall let Anna go on to choose a visit time

  @AC-073-2
  Scenario: TS-073-2-1 Five services
    When Anna chooses 5 services
    Then ShopWorks shall let Anna go on to choose a visit time

  @AC-073-3
  Scenario: TS-073-3-1 Sixth service
    Given Anna has chosen 5 services
    When Anna chooses a sixth service
    Then ShopWorks shall refuse it
    And ShopWorks shall say that the limit is 5 services

  @AC-073-4
  Scenario: TS-073-4-1 No service
    Given Anna has chosen no service
    Then ShopWorks shall not let Anna go on to choose a visit time

  @AC-074-1
  Scenario: TS-074-1-1 Two timed services
    Given Anna has chosen the timed service "Oil change"
    When Anna chooses the timed service "Tyre fitting"
    Then ShopWorks shall add "Tyre fitting" to the booking

  @AC-074-2
  Scenario: TS-074-2-1 Two drop-off services
    Given Anna has chosen the drop-off service "Engine repair"
    When Anna chooses the drop-off service "Gearbox repair"
    Then ShopWorks shall add "Gearbox repair" to the booking

  @AC-074-3
  Scenario: TS-074-3-1 Drop-off service after a timed service
    Given Anna has chosen the timed service "Oil change"
    When Anna chooses the drop-off service "Engine repair"
    Then ShopWorks shall refuse it
    And ShopWorks shall say that "Engine repair" needs a separate booking

  @AC-074-4
  Scenario: TS-074-4-1 Timed service after a drop-off service
    Given Anna has chosen the drop-off service "Engine repair"
    When Anna chooses the timed service "Oil change"
    Then ShopWorks shall refuse it
    And ShopWorks shall say that "Oil change" needs a separate booking

  @AC-075-1
  Scenario: TS-075-1-1 Booking price of fixed prices
    When Anna chooses services at the fixed prices £15.00 and £40.00
    Then ShopWorks shall show the booking price £55.00

  @AC-075-2
  Scenario: TS-075-2-1 Booking price with a from price
    When Anna chooses a service at the fixed price £15.00 and a service at the from price £60.00
    Then ShopWorks shall show the booking price "from £75.00"

  @AC-075-3
  Scenario: TS-075-3-1 Deposits add up
    When Anna chooses services with deposits of £20.00 and £10.00 and a service without a deposit
    Then ShopWorks shall show the deposit £30.00

  @AC-075-4
  Scenario: TS-075-4-1 No deposit needed
    When Anna chooses services none of which needs a deposit
    Then ShopWorks shall say that no deposit is needed

  @AC-076-1
  Scenario: TS-076-1-1 Length of a timed booking
    Given "Oil change" takes 30 minutes and "Tyre fitting" takes 45 minutes for a "van"
    When Anna chooses both for "AB12CDE" at the visit time 10:00
    Then the booked period shall be from 10:00 to 11:15

  @AC-076-2
  Scenario: TS-076-2-1 Length of a drop-off booking
    Given "Engine repair" takes 2 working days and "Gearbox repair" takes 3 working days for a "van"
    And "Kwik Garage" is closed on Saturdays and Sundays
    When Anna chooses both for "AB12CDE" at the visit time Monday 7 December 2026 08:30
    Then the booked period shall end at 18:00 on Friday 11 December 2026

  @AC-077-1
  Scenario: TS-077-1-1 Visit times on the slot step
    When Anna looks for visit times on a weekday
    Then ShopWorks shall offer no visit time other than 08:00, 08:30 and every 30 minutes up to 17:30

  @AC-077-2
  Scenario: TS-077-2-1 No visit time at closing time
    When Anna looks for visit times on a weekday
    Then ShopWorks shall not offer 18:00

  @AC-077-3
  Scenario Outline: TS-077-3-1 No visit time on a closed day
    When Anna looks for visit times on <day>
    Then ShopWorks shall offer no visit time on that day

    Examples:
      | day                                      |
      | a Sunday                                 |
      | the closed date Monday 28 December 2026  |

  @AC-078-1
  Scenario: TS-078-1-1 Visit time exactly at the minimum notice
    Given the minimum notice of "Kwik Garage" is 2 hours
    And it is 10:00 on a weekday
    When Anna looks for visit times that day
    Then ShopWorks shall offer 12:00

  @AC-078-2
  Scenario: TS-078-2-1 Visit time within the minimum notice
    Given the minimum notice of "Kwik Garage" is 2 hours
    And it is 10:01 on a weekday
    When Anna looks for visit times that day
    Then ShopWorks shall not offer 12:00

  @AC-079-1
  Scenario: TS-079-1-1 Last date of the booking horizon
    Given the booking horizon of "Kwik Garage" is 60 days
    When Anna looks for visit times on the working day 60 days after today
    Then ShopWorks shall offer visit times on that date

  @AC-079-2
  Scenario: TS-079-2-1 Date beyond the booking horizon
    Given the booking horizon of "Kwik Garage" is 60 days
    When Anna looks for visit times on the working day 61 days after today
    Then ShopWorks shall offer no visit time on that date

  @AC-080-1
  Scenario: TS-080-1-1 Timed booking ending at closing time
    Given Anna has chosen timed services 75 minutes long in all
    When Anna looks for visit times on a weekday
    Then ShopWorks shall offer 16:45

  @AC-080-2
  Scenario: TS-080-2-1 Timed booking ending after closing time
    Given Anna has chosen timed services 75 minutes long in all
    When Anna looks for visit times on a weekday
    Then ShopWorks shall not offer 17:00

  @AC-081-1
  Scenario: TS-081-1-1 One of two service bays still free
    Given only "Bay 1" and "Bay 2" can take "Diagnostics"
    And one other timed booking for "Diagnostics" has the booked period from 10:00 to 11:00
    When Anna looks for visit times for "Diagnostics", 60 minutes long
    Then ShopWorks shall offer 10:00

  @AC-081-2
  Scenario: TS-081-2-1 Both service bays taken
    Given only "Bay 1" and "Bay 2" can take "Diagnostics"
    And two other timed bookings for "Diagnostics" have the booked period from 10:00 to 11:00
    When Anna looks for visit times for "Diagnostics", 60 minutes long
    Then ShopWorks shall not offer 10:00 or 10:30

  @AC-081-3
  Scenario: TS-081-3-1 No service bay can take all the services
    Given only "Tyre bay" can take "Tyre fitting"
    And only "Bay 1" can take "Diagnostics"
    When Anna chooses "Tyre fitting" and "Diagnostics" for one booking
    Then ShopWorks shall offer no visit time
    And ShopWorks shall say that the services need separate bookings

  @AC-081-4
  Scenario: TS-081-4-1 Confirmed bay reservation and requested booking fill both service bays
    Given only "Bay 1" and "Bay 2" can take "Diagnostics"
    And a confirmed booking holds a bay reservation of "Bay 1" from 10:00 to 11:00
    And a requested booking that only "Bay 2" can take has the booked period from 10:00 to 11:00
    When Anna looks for visit times for "Diagnostics", 60 minutes long
    Then ShopWorks shall not offer 10:00

  @AC-081-5
  Scenario: TS-081-5-1 Booked periods that touch do not overlap
    Given only "Bay 1" can take "Diagnostics"
    And another timed booking for "Diagnostics" has the booked period from 09:00 to 10:00
    When Anna looks for visit times for "Diagnostics", 60 minutes long
    Then ShopWorks shall offer 10:00

  @AC-082-1
  Scenario: TS-082-1-1 Date below the daily drop-off limit
    Given the daily drop-off limit of "Kwik Garage" is 3
    And 15 December 2026 has 2 drop-off bookings
    When Anna looks for drop-off visit times on 15 December 2026
    Then ShopWorks shall offer visit times on that date

  @AC-082-2
  Scenario: TS-082-2-1 Date at the daily drop-off limit with a booking hold
    Given the daily drop-off limit of "Kwik Garage" is 3
    And 15 December 2026 has 2 drop-off bookings and 1 booking hold for a drop-off booking
    When Anna looks for drop-off visit times on 15 December 2026
    Then ShopWorks shall offer no visit time on that date

  @AC-082-3
  Scenario: TS-082-3-1 Daily drop-off limit of 0
    Given the daily drop-off limit of "Kwik Garage" is 0
    When Anna looks for drop-off visit times
    Then ShopWorks shall offer no visit time

  @AC-082-4
  Scenario: TS-082-4-1 Drop-off booking with several services counts once
    Given the daily drop-off limit of "Kwik Garage" is 3
    And 15 December 2026 has 1 drop-off booking with 3 services
    When Anna looks for drop-off visit times on 15 December 2026
    Then ShopWorks shall offer visit times on that date

  @AC-083-1
  Scenario: TS-083-1-1 Car already booked elsewhere at that time
    Given "AB12CDE" has an open booking at "Fast Fit" with the booked period from 10:00 to 11:00 on 15 December 2026
    When Anna looks for visit times for "AB12CDE" at "Kwik Garage" on 15 December 2026
    Then ShopWorks shall not offer 10:30

  @AC-083-2
  Scenario: TS-083-2-1 Car booked until the visit time
    Given "AB12CDE" has an open booking at "Fast Fit" with the booked period from 10:00 to 11:00 on 15 December 2026
    When Anna looks for visit times for "AB12CDE" at "Kwik Garage" on 15 December 2026
    Then ShopWorks shall offer 11:00

  @AC-083-3
  Scenario: TS-083-3-1 Car left for a drop-off booking
    Given "AB12CDE" has an open drop-off booking whose booked period runs from Monday 14 to Wednesday 16 December 2026
    When Anna looks for visit times for "AB12CDE" on Tuesday 15 December 2026
    Then ShopWorks shall offer no visit time on that date

  @AC-155-1
  Scenario: TS-155-1-1 Car at a shop cannot be booked elsewhere
    Given "AB12CDE" has arrived at "Fast Fit" for an open booking
    When Anna looks for visit times for "AB12CDE" at "Kwik Garage"
    Then ShopWorks shall offer no visit time on any date

  @AC-155-2
  Scenario: TS-155-2-1 Car bookable elsewhere after its booking ends
    Given "AB12CDE" arrived at "Fast Fit" for a booking that is no longer an open booking
    When Anna looks for visit times for "AB12CDE" at "Kwik Garage"
    Then ShopWorks shall offer visit times under the usual rules

  @AC-155-3
  Scenario: TS-155-3-1 Earlier booking elsewhere kept
    Given "AB12CDE" has a booking at "Kwik Garage" made on 1 December 2026
    When "AB12CDE" arrives at "Fast Fit" on 15 December 2026 for an open booking
    Then ShopWorks shall keep the booking at "Kwik Garage"

  @AC-084-1
  Scenario: TS-084-1-1 Note at the limit
    When Anna adds a note of 500 characters to the booking
    Then ShopWorks shall save the note with the booking

  @AC-084-2
  Scenario: TS-084-2-1 Note over the limit
    When Anna adds a note of 501 characters to the booking
    Then ShopWorks shall refuse the note
    And ShopWorks shall say that the limit is 500 characters

  @AC-084-3
  Scenario: TS-084-3-1 Booking without a note
    When Anna books without a note
    Then ShopWorks shall make the booking without a note

  @AC-085-1
  Scenario: TS-085-1-1 Booking without a deposit made at once
    Given "Tyre fitting" needs no deposit
    When Anna books "Tyre fitting" at a free visit time
    Then ShopWorks shall make the booking at once

  @AC-086-1
  Scenario: TS-086-1-1 Booking hold keeps the visit time from others
    Given only "Bay 1" can take "Diagnostics", which needs a deposit online
    When Anna starts to pay the deposit for "Diagnostics" at 10:00
    Then ShopWorks shall not offer 10:00 for "Diagnostics" to another client while the booking hold lasts

  @AC-086-2
  Scenario: TS-086-2-1 Booking hold ends after 10 minutes
    Given Anna started to pay a deposit online at 09:00
    When it is 09:10 and the payment has not succeeded
    Then ShopWorks shall end the booking hold

  @AC-087-1
  Scenario: TS-087-1-1 Deposit paid just within the booking hold
    Given Anna started to pay a deposit online
    When the payment succeeds 9 minutes 59 seconds later
    Then ShopWorks shall make the booking
    And ShopWorks shall record the deposit as paid

  @AC-088-1
  Scenario: TS-088-1-1 Online deposit payment fails
    Given Anna started to pay a deposit online
    When the payment fails
    Then ShopWorks shall not make the booking
    And ShopWorks shall end the booking hold
    And ShopWorks shall let Anna try again if the visit time is still free

  @AC-088-2
  Scenario: TS-088-2-1 Booking hold ends before payment
    Given Anna started to pay a deposit online
    When 10 minutes pass without the payment succeeding
    Then ShopWorks shall not make the booking
    And ShopWorks shall free the visit time

  @AC-097-1
  Scenario: TS-097-1-1 Deposit paid after the booking hold ended
    Given Anna started to pay a deposit of £20.00 online
    When the payment succeeds 10 minutes 1 second later
    Then ShopWorks shall not make the booking
    And ShopWorks shall refund the £20.00 in full
    And ShopWorks shall tell Anna that the visit time was released

  @AC-097-2
  Scenario: TS-097-2-1 Deposit paid during the booking hold is kept
    Given Anna started to pay a deposit of £20.00 online
    When the payment succeeds 9 minutes later
    Then ShopWorks shall not refund the £20.00

  @AC-089-1
  Scenario: TS-089-1-1 Every deposit allows cash
    Given "Diagnostics" and "Brake check" both need a deposit that allows a cash deposit
    When Anna books "Diagnostics" and "Brake check"
    Then ShopWorks shall let Anna choose to pay the deposit online or as a cash deposit

  @AC-089-2
  Scenario: TS-089-2-1 One deposit must be paid online
    Given "Diagnostics" needs a deposit that allows a cash deposit
    And "Brake check" needs a deposit that does not allow a cash deposit
    When Anna books "Diagnostics" and "Brake check"
    Then ShopWorks shall require the whole deposit to be paid online

  @AC-090-1
  Scenario: TS-090-1-1 Booking with a cash deposit
    Given "Diagnostics" needs a deposit that allows a cash deposit
    When Anna books "Diagnostics" at a free visit time and chooses a cash deposit
    Then ShopWorks shall make the booking at once
    And ShopWorks shall record the deposit as an unpaid cash deposit

  @AC-091-1
  Scenario: TS-091-1-1 New booking is requested
    When ShopWorks makes a booking for Anna
    Then the booking shall be a requested booking

  @AC-091-2
  Scenario: TS-091-2-1 Requested timed booking has no bay reservation
    When ShopWorks makes a booking of "Tyre fitting" for Anna
    Then the booking shall have no bay reservation

  @AC-092-1
  Scenario: TS-092-1-1 Client sees the new booking
    When Anna has booked "Diagnostics" for "AB12CDE" at "Kwik Garage" on 15 December 2026 at 10:00 with a paid deposit of £20.00
    Then ShopWorks shall show on Anna's client account a booking at "Kwik Garage" for "AB12CDE"
    And it shall show the service "Diagnostics", the visit time 15 December 2026 10:00, the booking price and the deposit £20.00 as paid
    And it shall show that it is a requested booking

  @AC-093-1
  Scenario: TS-093-1-1 Manager books for an existing client
    Given Anna's client account has the contact 07700900123
    When Mark books for 07700900123
    Then ShopWorks shall make the booking on Anna's client account

  @AC-093-2
  Scenario: TS-093-2-1 Manager books for a new client
    Given no client account has the contact 07700900456
    When Mark books for 07700900456 with the full name "Ben Brown" and the car "CD34EFG" of the vehicle type "small car"
    Then ShopWorks shall create a client account with the contact 07700900456, the full name "Ben Brown" and the car "CD34EFG"
    And ShopWorks shall make the booking on it

  @AC-093-3
  Scenario: TS-093-3-1 Manager books for a new client without a name
    Given no client account has the contact 07700900456
    When Mark books for 07700900456 without a full name
    Then ShopWorks shall refuse the booking
    And ShopWorks shall ask for the full name

  @AC-094-1
  Scenario: TS-094-1-1 Minimum notice applies to a manager
    Given the minimum notice of "Kwik Garage" is 2 hours
    And it is 10:00 on a weekday
    When Mark looks for visit times that day
    Then ShopWorks shall not offer 11:00

  @AC-094-2
  Scenario: TS-094-2-1 Booking horizon applies to a manager
    Given the booking horizon of "Kwik Garage" is 60 days
    When Mark looks for visit times on the working day 61 days after today
    Then ShopWorks shall offer no visit time on that date

  @AC-094-3
  Scenario: TS-094-3-1 Bay plan applies to a manager
    Given only "Bay 1" can take "Diagnostics"
    And another timed booking for "Diagnostics" has the booked period from 10:00 to 11:00
    When Mark looks for visit times for "Diagnostics", 60 minutes long
    Then ShopWorks shall not offer 10:00

  @AC-095-1
  Scenario: TS-095-1-1 Manager's booking takes a cash deposit
    Given "Brake check" needs a deposit of £20.00 that does not allow a cash deposit
    When Mark books "Brake check" for Anna at a free visit time
    Then ShopWorks shall make the booking at once
    And ShopWorks shall record the deposit of £20.00 as an unpaid cash deposit

  @AC-096-1
  Scenario: TS-096-1-1 Manager chooses the client's car
    When Mark books for Anna
    Then ShopWorks shall let Mark choose "AB12CDE"

  @AC-096-2
  Scenario: TS-096-2-1 Manager adds a car that is on another client account
    Given the car "XY34ZZZ" is on Ben's client account
    When Mark books for Anna and adds the car "XY34ZZZ"
    Then ShopWorks shall refuse the car
    And ShopWorks shall say that the platform operator must move it
