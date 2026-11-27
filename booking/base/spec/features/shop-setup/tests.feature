# feature: shop-setup
# requirements: REQ-001, REQ-002, REQ-003, REQ-004, REQ-005, REQ-006, REQ-007, REQ-008, REQ-009, REQ-010, REQ-011, REQ-012, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018, REQ-019, REQ-020, REQ-021, REQ-022, REQ-023, REQ-024, REQ-025, REQ-026, REQ-027, REQ-028, REQ-029, REQ-030, REQ-031, REQ-032, REQ-033, REQ-034, REQ-035, REQ-036, REQ-069, REQ-202

Feature: Shop setup

  Background:
    Given a shop "Kwik Garage" with the shop owner "Olivia", the manager "Mark" and the mechanic "Max"

  @AC-001-1
  Scenario: TS-001-1-1 Shop owner changes the phone number
    Given the shop profile has the phone number "020 7946 0000"
    When Olivia changes the phone number to "020 7946 0999" and saves the shop profile
    Then ShopWorks shall store the phone number "020 7946 0999"

  @AC-002-1
  Scenario: TS-002-1-1 Shop profile without a name
    When Olivia saves the shop profile with an empty name
    Then ShopWorks shall refuse to save the shop profile
    And ShopWorks shall say that the name is missing

  @AC-002-2
  Scenario: TS-002-2-1 Shop profile without an address
    When Olivia saves the shop profile with an empty address
    Then ShopWorks shall refuse to save the shop profile
    And ShopWorks shall say that the address is missing

  @AC-002-3
  Scenario: TS-002-3-1 Shop profile without a phone number
    When Olivia saves the shop profile with an empty phone number
    Then ShopWorks shall refuse to save the shop profile
    And ShopWorks shall say that the phone number is missing

  @AC-002-4
  Scenario: TS-002-4-1 Shop profile with only the required details
    When Olivia saves the shop profile with a name, an address and a phone number
    And with an empty email address and an empty description
    Then ShopWorks shall save the shop profile

  @AC-003-1
  Scenario: TS-003-1-1 Description at the limit
    When Olivia saves a description of 1,000 characters
    Then ShopWorks shall save the description

  @AC-003-2
  Scenario: TS-003-2-1 Description over the limit
    When Olivia saves a description of 1,001 characters
    Then ShopWorks shall refuse to save the description
    And ShopWorks shall say that the limit is 1,000 characters

  @AC-004-1
  Scenario: TS-004-1-1 Tenth photo
    Given the shop profile holds 9 photos
    When Olivia adds a photo
    Then ShopWorks shall add the photo to the shop profile

  @AC-004-2
  Scenario: TS-004-2-1 Eleventh photo
    Given the shop profile holds 10 photos
    When Olivia adds a photo
    Then ShopWorks shall refuse the photo
    And ShopWorks shall say that the limit is 10 photos

  @AC-005-1
  Scenario: TS-005-1-1 JPEG photo
    When Olivia adds the photo "front.jpg" in JPEG format
    Then ShopWorks shall add the photo to the shop profile

  @AC-005-2
  Scenario: TS-005-2-1 PNG photo
    When Olivia adds the photo "bays.png" in PNG format
    Then ShopWorks shall add the photo to the shop profile

  @AC-005-3
  Scenario Outline: TS-005-3-1 Photo in another format
    When Olivia adds the file "<file>"
    Then ShopWorks shall refuse the file
    And ShopWorks shall say that only JPEG and PNG are accepted

    Examples:
      | file       |
      | front.gif  |
      | front.heic |
      | price.pdf  |

  @AC-006-1
  Scenario: TS-006-1-1 Photo at the size limit
    When Olivia adds a JPEG photo of 5,242,880 bytes
    Then ShopWorks shall add the photo to the shop profile

  @AC-006-2
  Scenario: TS-006-2-1 Photo over the size limit
    When Olivia adds a JPEG photo of 5,242,881 bytes
    Then ShopWorks shall refuse the photo
    And ShopWorks shall say that the limit is 5 MB

  @AC-007-1
  Scenario: TS-007-1-1 Booking page shows the shop profile
    Given the shop profile has a name, an address, a phone number, an email address, a description and 3 photos
    When a client opens the booking page of "Kwik Garage"
    Then ShopWorks shall show the name, address, phone number, email address, description and the 3 photos

  @AC-007-2
  Scenario: TS-007-2-1 Booking page shows a changed shop profile
    Given Olivia has changed the address and saved the shop profile
    When a client opens the booking page of "Kwik Garage"
    Then ShopWorks shall show the changed address

  @AC-007-3
  Scenario: TS-007-3-1 Booking page without an email address or a description
    Given the shop profile has no email address and no description
    When a client opens the booking page of "Kwik Garage"
    Then ShopWorks shall not show an empty place for the email address or the description

  @AC-008-1
  Scenario: TS-008-1-1 Shop owner changes the shop setup
    When Olivia changes the slot step of "Kwik Garage" to 60 minutes
    Then ShopWorks shall accept the change

  @AC-008-2
  Scenario Outline: TS-008-2-1 Shop staff who are not shop owners cannot change the shop setup
    When <person> tries to change the slot step of "Kwik Garage" to 60 minutes
    Then ShopWorks shall not accept the change

    Examples:
      | person |
      | Mark   |
      | Max    |

  @AC-008-3
  Scenario: TS-008-3-1 Shop owner of another shop cannot change the shop setup
    Given a shop "Fast Fit" with the shop owner "Oscar"
    When Oscar tries to change the slot step of "Kwik Garage" to 60 minutes
    Then ShopWorks shall not accept the change

  @AC-009-1
  Scenario: TS-009-1-1 Starting list of vehicle types
    Given the platform operator has added no vehicle type
    Then the list of vehicle types shall be "small car", "large car", "SUV/4x4" and "van"

  @AC-009-2
  Scenario: TS-009-2-1 Service offers use the list of vehicle types
    When Olivia gives a service a service offer
    Then ShopWorks shall let Olivia choose only "small car", "large car", "SUV/4x4" or "van" as its vehicle type

  @AC-010-1
  Scenario: TS-010-1-1 Platform operator adds a vehicle type
    When the platform operator adds the vehicle type "motorhome"
    Then ShopWorks shall let Olivia choose "motorhome" for a service offer
    And ShopWorks shall let the shop owners of every other shop choose "motorhome" for a service offer

  @AC-010-2
  Scenario: TS-010-2-1 Platform operator renames a vehicle type
    Given the service "Tyre fitting" has a service offer for "SUV/4x4"
    When the platform operator renames "SUV/4x4" to "SUV"
    Then ShopWorks shall show the vehicle type as "SUV"
    And the service "Tyre fitting" shall keep its service offer for the renamed vehicle type

  @AC-011-1
  Scenario: TS-011-1-1 Vehicle types cannot be removed
    When the platform operator manages the list of vehicle types
    Then ShopWorks shall not offer a way to remove a vehicle type

  @AC-012-1
  Scenario: TS-012-1-1 Shop owner adds a service
    When Olivia adds the service "MOT preparation" as a timed service with the price type fixed price
    Then ShopWorks shall add the service "MOT preparation" to "Kwik Garage"

  @AC-012-2
  Scenario: TS-012-2-1 Shop owner withdraws a service
    Given the service "Air conditioning recharge"
    When Olivia withdraws the service "Air conditioning recharge"
    Then "Air conditioning recharge" shall be a withdrawn service

  @AC-013-1
  Scenario: TS-013-1-1 From price applies to every service offer
    Given the service "Diagnostics" has service offers for "small car" at £40.00 and for "van" at £60.00
    When Olivia sets the price type of "Diagnostics" to from price
    Then ShopWorks shall treat £40.00 and £60.00 as from prices

  @AC-013-2
  Scenario: TS-013-2-1 Fixed price applies to every service offer
    Given the service "Tyre fitting" has service offers for "small car" at £15.00 and for "van" at £25.00
    When Olivia sets the price type of "Tyre fitting" to fixed price
    Then ShopWorks shall treat £15.00 and £25.00 as fixed prices

  @AC-013-3
  Scenario: TS-013-3-1 Service without a price type
    When Olivia saves a new service without a price type
    Then ShopWorks shall refuse to save the service

  @AC-014-1
  Scenario: TS-014-1-1 Timed service has durations in minutes
    When Olivia saves the service "Tyre fitting" as a timed service
    Then ShopWorks shall ask for the service duration of each service offer in minutes

  @AC-014-2
  Scenario: TS-014-2-1 Drop-off service has durations in working days
    When Olivia saves the service "Engine repair" as a drop-off service
    Then ShopWorks shall ask for the service duration of each service offer in working days

  @AC-014-3
  Scenario: TS-014-3-1 Service that is neither timed nor drop-off
    When Olivia saves a new service without choosing timed service or drop-off service
    Then ShopWorks shall refuse to save the service

  @AC-015-1
  Scenario: TS-015-1-1 Car of an offered vehicle type
    Given the service "Tyre fitting" has service offers for "small car" at £15.00 for 30 minutes and for "van" at £25.00 for 45 minutes
    And a client's car is a "van"
    When the client books "Tyre fitting" for the car
    Then ShopWorks shall let the client book it at £25.00 for 45 minutes

  @AC-015-2
  Scenario: TS-015-2-1 Car of a vehicle type that is not offered
    Given the service "Tyre fitting" has service offers for "small car" and "van" only
    And a client's car is a "large car"
    When the client tries to book "Tyre fitting" for the car
    Then ShopWorks shall not let the client book it

  @AC-016-1
  Scenario: TS-016-1-1 Shortest timed duration
    When Olivia gives a service offer of a timed service a service duration of 15 minutes
    Then ShopWorks shall save the service duration

  @AC-016-2
  Scenario: TS-016-2-1 Longest timed duration
    When Olivia gives a service offer of a timed service a service duration of 600 minutes
    Then ShopWorks shall save the service duration

  @AC-016-3
  Scenario: TS-016-3-1 Timed duration below the limit
    When Olivia gives a service offer of a timed service a service duration of 10 minutes
    Then ShopWorks shall refuse the service duration
    And ShopWorks shall say that it must be from 15 to 600 minutes

  @AC-016-4
  Scenario: TS-016-4-1 Timed duration above the limit
    When Olivia gives a service offer of a timed service a service duration of 605 minutes
    Then ShopWorks shall refuse the service duration
    And ShopWorks shall say that it must be from 15 to 600 minutes

  @AC-016-5
  Scenario: TS-016-5-1 Timed duration not a multiple of 5 minutes
    When Olivia gives a service offer of a timed service a service duration of 47 minutes
    Then ShopWorks shall refuse the service duration
    And ShopWorks shall say that it must be a multiple of 5 minutes

  @AC-017-1
  Scenario: TS-017-1-1 Shortest drop-off duration
    When Olivia gives a service offer of a drop-off service a service duration of 1 working day
    Then ShopWorks shall save the service duration

  @AC-017-2
  Scenario: TS-017-2-1 Longest drop-off duration
    When Olivia gives a service offer of a drop-off service a service duration of 30 working days
    Then ShopWorks shall save the service duration

  @AC-017-3
  Scenario: TS-017-3-1 Drop-off duration below the limit
    When Olivia gives a service offer of a drop-off service a service duration of 0 working days
    Then ShopWorks shall refuse the service duration
    And ShopWorks shall say that it must be from 1 to 30 working days

  @AC-017-4
  Scenario: TS-017-4-1 Drop-off duration above the limit
    When Olivia gives a service offer of a drop-off service a service duration of 31 working days
    Then ShopWorks shall refuse the service duration
    And ShopWorks shall say that it must be from 1 to 30 working days

  @AC-017-5
  Scenario: TS-017-5-1 Drop-off duration not in whole working days
    When Olivia gives a service offer of a drop-off service a service duration of 2.5 working days
    Then ShopWorks shall refuse the service duration
    And ShopWorks shall say that it must be a whole number of working days

  @AC-018-1
  Scenario: TS-018-1-1 Lowest service price
    When Olivia gives a service offer a service price of £0.00
    Then ShopWorks shall save the service price

  @AC-018-2
  Scenario: TS-018-2-1 Highest service price
    When Olivia gives a service offer a service price of £10,000.00
    Then ShopWorks shall save the service price

  @AC-018-3
  Scenario: TS-018-3-1 Service price above the limit
    When Olivia gives a service offer a service price of £10,000.01
    Then ShopWorks shall refuse the service price
    And ShopWorks shall say that it must be from £0.00 to £10,000.00

  @AC-018-4
  Scenario: TS-018-4-1 Service price not in whole pence
    When Olivia gives a service offer a service price of £12.345
    Then ShopWorks shall refuse the service price
    And ShopWorks shall say that it must be in whole pence

  @AC-019-1
  Scenario: TS-019-1-1 One deposit for every vehicle type
    Given the service "Diagnostics" has service offers for "small car" and "van"
    When Olivia marks "Diagnostics" as needing a deposit of £20.00
    Then ShopWorks shall hold a deposit of £20.00 for the "small car" service offer
    And ShopWorks shall hold a deposit of £20.00 for the "van" service offer

  @AC-019-2
  Scenario: TS-019-2-1 Deposit without an amount
    When Olivia marks "Diagnostics" as needing a deposit without giving an amount
    Then ShopWorks shall refuse to save the service

  @AC-019-3
  Scenario: TS-019-3-1 Service without a deposit
    Given the service "Tyre fitting" is not marked as needing a deposit
    Then ShopWorks shall hold no deposit for "Tyre fitting"

  @AC-020-1
  Scenario: TS-020-1-1 Lowest deposit
    Given the lowest service price of "Diagnostics" is £50.00
    When Olivia sets the deposit of "Diagnostics" to £1.00
    Then ShopWorks shall save the deposit

  @AC-020-2
  Scenario: TS-020-2-1 Deposit below the limit
    Given the lowest service price of "Diagnostics" is £50.00
    When Olivia sets the deposit of "Diagnostics" to £0.99
    Then ShopWorks shall refuse the deposit
    And ShopWorks shall say that it must be from £1.00 to £50.00

  @AC-020-3
  Scenario: TS-020-3-1 Deposit equal to the lowest service price
    Given the lowest service price of "Diagnostics" is £50.00
    When Olivia sets the deposit of "Diagnostics" to £50.00
    Then ShopWorks shall save the deposit

  @AC-020-4
  Scenario: TS-020-4-1 Deposit above the lowest service price
    Given the lowest service price of "Diagnostics" is £50.00
    When Olivia sets the deposit of "Diagnostics" to £50.01
    Then ShopWorks shall refuse the deposit
    And ShopWorks shall say that it must be from £1.00 to £50.00

  @AC-020-5
  Scenario: TS-020-5-1 Service price lowered below the deposit
    Given "Diagnostics" has a deposit of £20.00
    When Olivia changes a service price of "Diagnostics" to £19.99
    Then ShopWorks shall refuse the service price
    And ShopWorks shall say that it is below the deposit of £20.00

  @AC-020-6
  Scenario: TS-020-6-1 Deposit not in whole pence
    When Olivia sets the deposit of "Diagnostics" to £10.005
    Then ShopWorks shall refuse the deposit
    And ShopWorks shall say that it must be in whole pence

  @AC-069-1
  Scenario: TS-069-1-1 Deposit to be paid online
    When Olivia marks "Diagnostics" as needing a deposit of £20.00 without allowing a cash deposit
    Then ShopWorks shall require the deposit of "Diagnostics" to be paid online

  @AC-069-2
  Scenario: TS-069-2-1 Deposit that may be paid in cash
    When Olivia marks "Diagnostics" as needing a deposit of £20.00 and allows a cash deposit
    Then ShopWorks shall let the deposit of "Diagnostics" be paid online or as a cash deposit

  @AC-021-1
  Scenario: TS-021-1-1 Shop owner adds a service bay
    When Olivia adds the service bay "Bay 3"
    Then ShopWorks shall add "Bay 3" to "Kwik Garage"

  @AC-021-2
  Scenario: TS-021-2-1 Shop owner renames a service bay
    When Olivia renames the service bay "Bay 3" to "Tyre bay"
    Then ShopWorks shall show "Tyre bay" wherever the service bay appears

  @AC-021-3
  Scenario: TS-021-3-1 Shop owner removes a service bay that future bookings do not need
    Given the service bays "Bay 1", "Bay 2" and "Bay 3" can each take every service
    And no two future timed bookings have overlapping booked periods
    When Olivia removes "Bay 3"
    Then ShopWorks shall remove "Bay 3" from "Kwik Garage"

  @AC-022-1
  Scenario: TS-022-1-1 Service taken in one service bay only
    Given the service bays "Bay 1" and "Tyre bay"
    When Olivia chooses "Tyre fitting" for "Tyre bay" only
    Then ShopWorks shall take "Tyre fitting" only in "Tyre bay"

  @AC-022-2
  Scenario: TS-022-2-1 Service not chosen for a service bay
    Given Olivia has not chosen "Tyre fitting" for "Bay 1"
    Then ShopWorks shall not put "Tyre fitting" in "Bay 1"

  @AC-023-1
  Scenario: TS-023-1-1 Bookable service on the booking page
    Given the service "Tyre fitting" is not withdrawn
    And "Tyre fitting" has a service offer for "small car"
    And "Tyre bay" can take "Tyre fitting"
    And "Tyre fitting" needs no deposit
    When a client opens the booking page of "Kwik Garage"
    Then ShopWorks shall show "Tyre fitting"

  @AC-023-5
  Scenario: TS-023-5-1 Service with an online deposit hidden without a payment account
    Given the service "Diagnostics" is not withdrawn, has a service offer and can be taken by "Bay 1"
    And "Diagnostics" needs a deposit that must be paid online
    And "Kwik Garage" has no payment account
    When a client opens the booking page of "Kwik Garage"
    Then ShopWorks shall not show "Diagnostics"

  @AC-023-2
  Scenario: TS-023-2-1 Withdrawn service not on the booking page
    Given "Air conditioning recharge" is a withdrawn service
    When a client opens the booking page of "Kwik Garage"
    Then ShopWorks shall not show "Air conditioning recharge"

  @AC-023-3
  Scenario: TS-023-3-1 Service without service offers not on the booking page
    Given the service "Wheel alignment" has no service offer
    When a client opens the booking page of "Kwik Garage"
    Then ShopWorks shall not show "Wheel alignment"

  @AC-023-4
  Scenario: TS-023-4-1 Service no service bay can take not on the booking page
    Given no service bay can take the service "Wheel alignment"
    When a client opens the booking page of "Kwik Garage"
    Then ShopWorks shall not show "Wheel alignment"

  @AC-024-1
  Scenario: TS-024-1-1 Open weekday
    When Olivia sets Monday as open from 08:00 to 18:00
    Then ShopWorks shall hold "Kwik Garage" as open on Mondays from 08:00 to 18:00

  @AC-024-2
  Scenario: TS-024-2-1 Closed weekday
    When Olivia sets Sunday as closed
    Then ShopWorks shall hold "Kwik Garage" as closed on Sundays

  @AC-025-1
  Scenario: TS-025-1-1 Closing time equal to opening time
    When Olivia sets Monday as open from 08:00 to 08:00
    Then ShopWorks shall refuse the opening hours

  @AC-025-2
  Scenario: TS-025-2-1 Closing time before opening time
    When Olivia sets Monday as open from 18:00 to 08:00
    Then ShopWorks shall refuse the opening hours

  @AC-025-3
  Scenario: TS-025-3-1 Closing time just after opening time
    When Olivia sets Monday as open from 08:00 to 08:01
    Then ShopWorks shall save the opening hours

  @AC-026-1
  Scenario: TS-026-1-1 Closed date on an open weekday
    Given "Kwik Garage" is open on Mondays
    When Olivia adds the closed date Monday 28 December 2026
    Then ShopWorks shall hold "Kwik Garage" as closed on 28 December 2026

  @AC-026-2
  Scenario: TS-026-2-1 Closed date removed
    Given "Kwik Garage" is open on Mondays from 08:00 to 18:00
    And 28 December 2026 is a closed date
    When Olivia removes the closed date 28 December 2026
    Then ShopWorks shall hold "Kwik Garage" as open on 28 December 2026 from 08:00 to 18:00

  @AC-027-1
  Scenario: TS-027-1-1 Default slot step
    Given Olivia has not set the slot step
    Then ShopWorks shall use a slot step of 30 minutes for "Kwik Garage"

  @AC-027-2
  Scenario: TS-027-2-1 Visit times follow the slot step
    Given "Kwik Garage" opens at 08:00 on Mondays
    When Olivia sets the slot step to 15 minutes
    Then the visit times on a Monday shall be 08:00, 08:15, 08:30 and every 15 minutes after them
    And no other time shall be a visit time on a Monday

  @AC-027-3
  Scenario Outline: TS-027-3-1 Slot step outside the allowed values
    When Olivia sets the slot step to <minutes> minutes
    Then ShopWorks shall refuse the slot step

    Examples:
      | minutes |
      | 10      |
      | 20      |
      | 45      |
      | 90      |

  @AC-028-1
  Scenario: TS-028-1-1 Default cancellation cut-off
    Given Olivia has not set the cancellation cut-off
    Then ShopWorks shall use a cancellation cut-off of 24 hours for "Kwik Garage"

  @AC-028-2
  Scenario: TS-028-2-1 Shortest cancellation cut-off
    When Olivia sets the cancellation cut-off to 0 hours
    Then ShopWorks shall save the cancellation cut-off

  @AC-028-3
  Scenario: TS-028-3-1 Longest cancellation cut-off
    When Olivia sets the cancellation cut-off to 168 hours
    Then ShopWorks shall save the cancellation cut-off

  @AC-028-4
  Scenario: TS-028-4-1 Cancellation cut-off above the limit
    When Olivia sets the cancellation cut-off to 169 hours
    Then ShopWorks shall refuse the cancellation cut-off
    And ShopWorks shall say that it must be from 0 to 168 hours

  @AC-029-1
  Scenario: TS-029-1-1 Default minimum notice
    Given Olivia has not set the minimum notice
    Then ShopWorks shall use a minimum notice of 2 hours for "Kwik Garage"

  @AC-029-2
  Scenario: TS-029-2-1 Shortest minimum notice
    When Olivia sets the minimum notice to 0 hours
    Then ShopWorks shall save the minimum notice

  @AC-029-3
  Scenario: TS-029-3-1 Longest minimum notice
    When Olivia sets the minimum notice to 72 hours
    Then ShopWorks shall save the minimum notice

  @AC-029-4
  Scenario: TS-029-4-1 Minimum notice above the limit
    When Olivia sets the minimum notice to 73 hours
    Then ShopWorks shall refuse the minimum notice
    And ShopWorks shall say that it must be from 0 to 72 hours

  @AC-030-1
  Scenario: TS-030-1-1 Default booking horizon
    Given Olivia has not set the booking horizon
    Then ShopWorks shall use a booking horizon of 60 days for "Kwik Garage"

  @AC-030-2
  Scenario: TS-030-2-1 Shortest booking horizon
    When Olivia sets the booking horizon to 1 day
    Then ShopWorks shall save the booking horizon

  @AC-030-3
  Scenario: TS-030-3-1 Longest booking horizon
    When Olivia sets the booking horizon to 180 days
    Then ShopWorks shall save the booking horizon

  @AC-030-4
  Scenario: TS-030-4-1 Booking horizon below the limit
    When Olivia sets the booking horizon to 0 days
    Then ShopWorks shall refuse the booking horizon
    And ShopWorks shall say that it must be from 1 to 180 days

  @AC-030-5
  Scenario: TS-030-5-1 Booking horizon above the limit
    When Olivia sets the booking horizon to 181 days
    Then ShopWorks shall refuse the booking horizon
    And ShopWorks shall say that it must be from 1 to 180 days

  @AC-031-1
  Scenario: TS-031-1-1 Default daily drop-off limit
    Given Olivia has not set the daily drop-off limit
    Then ShopWorks shall use a daily drop-off limit of 3 for "Kwik Garage"

  @AC-031-2
  Scenario: TS-031-2-1 Lowest daily drop-off limit
    When Olivia sets the daily drop-off limit to 0
    Then ShopWorks shall save the daily drop-off limit

  @AC-031-3
  Scenario: TS-031-3-1 Highest daily drop-off limit
    When Olivia sets the daily drop-off limit to 50
    Then ShopWorks shall save the daily drop-off limit

  @AC-031-4
  Scenario: TS-031-4-1 Daily drop-off limit above the limit
    When Olivia sets the daily drop-off limit to 51
    Then ShopWorks shall refuse the daily drop-off limit
    And ShopWorks shall say that it must be from 0 to 50

  @AC-202-1
  Scenario: TS-202-1-1 Default reminder lead time
    Given Olivia has not set the reminder lead time
    Then ShopWorks shall use a reminder lead time of 24 hours for "Kwik Garage"

  @AC-202-2
  Scenario Outline: TS-202-2-1 Reminder lead time at the limits
    When Olivia sets the reminder lead time to <hours> hours
    Then ShopWorks shall save it

    Examples:
      | hours |
      | 2     |
      | 72    |

  @AC-202-3
  Scenario Outline: TS-202-3-1 Reminder lead time outside the limits
    When Olivia sets the reminder lead time to <hours> hours
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be from 2 to 72 hours

    Examples:
      | hours |
      | 1     |
      | 73    |

  @AC-032-1
  Scenario: TS-032-1-1 Service price change applies to new bookings
    Given a client booked "Tyre fitting" for a small car at a service price of £60.00
    When Olivia changes the service price of "Tyre fitting" for "small car" to £70.00
    Then ShopWorks shall keep the service price of £60.00 for that booking
    And a booking of "Tyre fitting" for a small car made after the change shall have the service price £70.00

  @AC-032-2
  Scenario: TS-032-2-1 Deposit change applies to new bookings
    Given a client booked "Diagnostics" with a deposit of £20.00
    When Olivia changes the deposit of "Diagnostics" to £30.00
    Then ShopWorks shall keep the deposit of £20.00 for that booking

  @AC-032-3
  Scenario: TS-032-3-1 Withdrawn service keeps its future bookings
    Given a future booking of "Air conditioning recharge"
    When Olivia withdraws the service "Air conditioning recharge"
    Then ShopWorks shall keep the future booking

  @AC-033-1
  Scenario: TS-033-1-1 Booking keeps its cancellation cut-off
    Given a client made a booking while the cancellation cut-off was 24 hours
    When Olivia sets the cancellation cut-off to 48 hours
    Then ShopWorks shall keep the cancellation cut-off of 24 hours for that booking
    And a booking made after the change shall have the cancellation cut-off of 48 hours

  @AC-034-1
  Scenario: TS-034-1-1 Closed date on a day with a booking
    Given a future booking has its visit time on 28 December 2026
    When Olivia adds the closed date 28 December 2026
    Then ShopWorks shall refuse the closed date
    And ShopWorks shall list that booking

  @AC-034-2
  Scenario: TS-034-2-1 Closing time moved into a booked period
    Given "Kwik Garage" is open on Mondays from 08:00 to 18:00
    And a future timed booking on a Monday has the booked period from 16:00 to 17:30
    When Olivia changes the closing time on Mondays to 17:00
    Then ShopWorks shall refuse the change
    And ShopWorks shall list that booking

  @AC-034-3
  Scenario: TS-034-3-1 Closing time moved to the end of a booked period
    Given "Kwik Garage" is open on Mondays from 08:00 to 18:00
    And a future timed booking on a Monday has the booked period from 16:00 to 17:30
    When Olivia changes the closing time on Mondays to 17:30
    Then ShopWorks shall save the change

  @AC-034-4
  Scenario: TS-034-4-1 Opening hours changed on a weekday without bookings
    Given no future booking has a visit time, a booked period or a bay reservation on a Saturday
    When Olivia sets Saturday as closed
    Then ShopWorks shall save the change

  @AC-034-5
  Scenario: TS-034-5-1 Closing time moved into a drop-off bay reservation
    Given "Kwik Garage" is open on Tuesdays from 08:00 to 18:00
    And a future drop-off booking has a bay reservation on a Tuesday from 16:00 to 18:00
    When Olivia changes the closing time on Tuesdays to 17:00
    Then ShopWorks shall refuse the change
    And ShopWorks shall list that booking

  @AC-035-1
  Scenario: TS-035-1-1 Removing a service bay with a future booking
    Given "Bay 1" holds a bay reservation of a future booking
    When Olivia removes "Bay 1"
    Then ShopWorks shall refuse the removal
    And ShopWorks shall list that booking

  @AC-035-2
  Scenario: TS-035-2-1 Removing a booked service from a service bay
    Given "Tyre bay" holds a bay reservation of a future booking for "Tyre fitting"
    When Olivia removes "Tyre fitting" from the services "Tyre bay" can take
    Then ShopWorks shall refuse the change
    And ShopWorks shall list that booking

  @AC-035-3
  Scenario: TS-035-3-1 Removing a service that future bookings do not need in that service bay
    Given "Tyre bay" and "Bay 1" can both take "Tyre fitting"
    And every bay reservation of a future booking in "Tyre bay" is for "Wheel alignment"
    And no two future timed bookings for "Tyre fitting" have overlapping booked periods
    When Olivia removes "Tyre fitting" from the services "Tyre bay" can take
    Then ShopWorks shall save the change

  @AC-035-4
  Scenario: TS-035-4-1 Removing a service bay that requested bookings need
    Given "Bay 1", "Bay 2" and "Bay 3" can each take "Diagnostics"
    And 3 requested bookings for "Diagnostics" have booked periods that overlap from 10:00 to 11:00 on 15 December 2026
    When Olivia removes "Bay 3"
    Then ShopWorks shall refuse the removal
    And ShopWorks shall list the booking that could not be given a service bay

  @AC-036-1
  Scenario: TS-036-1-1 Lower daily drop-off limit keeps existing bookings
    Given 15 December 2026 has 3 future bookings for drop-off services
    When Olivia sets the daily drop-off limit to 2
    Then ShopWorks shall keep all 3 bookings on 15 December 2026

  @AC-036-2
  Scenario: TS-036-2-1 Slot step change keeps visit times
    Given a future booking has the visit time 08:30
    When Olivia changes the slot step from 30 to 60 minutes
    Then ShopWorks shall keep the visit time 08:30 for that booking
