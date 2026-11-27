# feature: job-progress
# requirements: REQ-118, REQ-119, REQ-120, REQ-121, REQ-122, REQ-123, REQ-124, REQ-125, REQ-126, REQ-127, REQ-128, REQ-129, REQ-130, REQ-131, REQ-132, REQ-133, REQ-134, REQ-135, REQ-136, REQ-137

Feature: Job progress

  Background:
    Given a shop "Kwik Garage" open from 08:00 to 18:00 on weekdays with a slot step of 30 minutes
    And the manager "Mark" and the mechanics "Max" and "Mia" of "Kwik Garage"
    And the client "Anna" with the car "AB12CDE"
    And today is 15 December 2026

  @AC-118-1
  Scenario: TS-118-1-1 Arrived car has one job status
    Given a confirmed booking of Anna's whose car has arrived
    Then the booking shall have exactly one of the job statuses arrived, in progress, waiting for parts and ready for pickup

  @AC-118-2
  Scenario: TS-118-2-1 No job status before arrival
    Given a confirmed booking of Anna's whose car has not arrived
    Then the booking shall have no job status

  @AC-119-1
  Scenario: TS-119-1-1 Car arrives early on the visit date
    Given a confirmed booking with the visit time 15 December 2026 10:00
    When Mark records the car's arrival at 09:40
    Then the booking shall have the job status arrived

  @AC-119-2
  Scenario: TS-119-2-1 Car arrives late on the visit date
    Given a confirmed booking with the visit time 15 December 2026 10:00
    When Mark records the car's arrival at 15:00
    Then the booking shall have the job status arrived

  @AC-119-3
  Scenario: TS-119-3-1 Car arrives on another day
    Given a confirmed booking with the visit time 16 December 2026 10:00
    When Mark tries to record the car's arrival on 15 December 2026
    Then ShopWorks shall refuse
    And ShopWorks shall say that the booking must be rescheduled first

  @AC-119-4
  Scenario Outline: TS-119-4-1 Arrival of a booking that is not confirmed
    Given a <booking> with the visit time 15 December 2026 10:00
    When Mark tries to record the car's arrival
    Then ShopWorks shall refuse

    Examples:
      | booking           |
      | requested booking |
      | no-show booking   |

  @AC-120-1
  Scenario: TS-120-1-1 Manager records a cash deposit
    Given an open booking with an unpaid cash deposit of £20.00
    When Mark records the cash deposit as paid at 09:45
    Then the deposit of £20.00 shall be recorded as paid at 09:45

  @AC-120-2
  Scenario: TS-120-2-1 Deposit already paid
    Given an open booking whose deposit is paid
    Then ShopWorks shall not offer Mark to record the deposit

  @AC-121-1
  Scenario: TS-121-1-1 Mechanic records work start
    Given a booking of Max's with the job status arrived, an accepted cost estimate and no unpaid cash deposit
    When Max records work start at 10:05
    Then ShopWorks shall record the work start at 10:05
    And the booking shall have the job status in progress

  @AC-122-1
  Scenario: TS-122-1-1 Everything ready for work start
    Given a booking with the job status arrived
    And an accepted cost estimate
    And no unpaid cash deposit
    When Max records work start
    Then ShopWorks shall record the work start

  @AC-122-2
  Scenario Outline: TS-122-2-1 Work start without an accepted cost estimate
    Given a booking with the job status arrived and <estimate>
    When Max records work start
    Then ShopWorks shall refuse
    And ShopWorks shall say that an accepted cost estimate is missing

    Examples:
      | estimate                                        |
      | no cost estimate                                |
      | a cost estimate Anna has not answered           |

  @AC-122-3
  Scenario: TS-122-3-1 Work start with an unpaid cash deposit
    Given a booking with the job status arrived, an accepted cost estimate and an unpaid cash deposit
    When Max records work start
    Then ShopWorks shall refuse
    And ShopWorks shall say that the cash deposit is unpaid

  @AC-122-4
  Scenario: TS-122-4-1 Work start before the car has arrived
    Given a confirmed booking whose car has not arrived
    When Max records work start
    Then ShopWorks shall refuse
    And ShopWorks shall say that the car has not arrived

  @AC-123-1
  Scenario: TS-123-1-1 Booking's mechanic records a change
    Given a booking of Max's with the job status in progress
    When Max records waiting for parts
    Then ShopWorks shall accept it

  @AC-123-2
  Scenario: TS-123-2-1 Manager records a change for the mechanic
    Given a booking of Max's with the job status in progress
    When Mark records ready for pickup
    Then ShopWorks shall accept it
    And ShopWorks shall record Mark as the one who made the change

  @AC-123-3
  Scenario: TS-123-3-1 Another mechanic cannot record a change
    Given a booking of Max's with the job status in progress
    When Mia tries to record ready for pickup
    Then ShopWorks shall refuse

  @AC-123-4
  Scenario Outline: TS-123-4-1 Mechanic cannot record arrival or a cash deposit
    Given a confirmed booking of Max's
    When Max tries to record <step>
    Then ShopWorks shall refuse

    Examples:
      | step                     |
      | the car's arrival        |
      | the cash deposit as paid |

  @AC-124-1
  Scenario: TS-124-1-1 Waiting for parts with a date and a note
    Given a booking with the job status in progress
    When Max records waiting for parts with the expected parts date 18 December 2026 and the parts note "Brake discs ordered from supplier"
    Then the booking shall have the job status waiting for parts
    And the expected parts date shall be 18 December 2026 and the parts note "Brake discs ordered from supplier"

  @AC-124-2
  Scenario: TS-124-2-1 Waiting for parts without a date or a note
    Given a booking with the job status in progress
    When Max records waiting for parts without a date or a note
    Then the booking shall have the job status waiting for parts

  @AC-125-1
  Scenario Outline: TS-125-1-1 Expected parts date at the limits
    When Max records waiting for parts with the expected parts date <date>
    Then ShopWorks shall accept the date

    Examples:
      | date             |
      | 15 December 2026 |
      | 15 March 2027    |

  @AC-125-2
  Scenario Outline: TS-125-2-1 Expected parts date outside the limits
    When Max records waiting for parts with the expected parts date <date>
    Then ShopWorks shall refuse the date
    And ShopWorks shall say that it must be from today to 90 days after today

    Examples:
      | date             |
      | 14 December 2026 |
      | 16 March 2027    |

  @AC-125-3
  Scenario: TS-125-3-1 Parts note at the limit
    When Max records waiting for parts with a parts note of 200 characters
    Then ShopWorks shall accept the parts note

  @AC-125-4
  Scenario: TS-125-4-1 Parts note over the limit
    When Max records waiting for parts with a parts note of 201 characters
    Then ShopWorks shall refuse the parts note
    And ShopWorks shall say that the limit is 200 characters

  @AC-126-1
  Scenario: TS-126-1-1 Expected parts date changed
    Given a booking of Anna's waiting for parts with the expected parts date 18 December 2026
    When Max changes the expected parts date to 21 December 2026
    Then ShopWorks shall show Anna the expected parts date 21 December 2026

  @AC-127-1
  Scenario: TS-127-1-1 Work resumed when the parts come
    Given a booking waiting for parts with an expected parts date and a parts note
    When Max records resuming work
    Then the booking shall have the job status in progress
    And it shall have no expected parts date and no parts note

  @AC-128-1
  Scenario: TS-128-1-1 Ready for pickup
    Given a booking with the job status in progress and no pending extra work
    When Max records ready for pickup
    Then the booking shall have the job status ready for pickup

  @AC-128-2
  Scenario: TS-128-2-1 Ready for pickup with pending extra work
    Given a booking with the job status in progress and pending extra work
    When Max records ready for pickup
    Then ShopWorks shall refuse
    And ShopWorks shall say that the client has not answered the extra work

  @AC-128-3
  Scenario: TS-128-3-1 Ready for pickup with approved extra work not started
    Given a booking with the job status in progress
    And the approved extra work "Replace rear brake pads" has not been started
    When Max records ready for pickup
    Then ShopWorks shall refuse
    And ShopWorks shall name "Replace rear brake pads"

  @AC-129-1
  Scenario: TS-129-1-1 Manager reopens a ready booking
    Given a booking with the job status ready for pickup
    When Mark reopens it
    Then the booking shall have the job status in progress

  @AC-129-2
  Scenario: TS-129-2-1 Mechanic cannot reopen a ready booking
    Given a booking of Max's with the job status ready for pickup
    When Max tries to reopen it
    Then ShopWorks shall refuse

  @AC-130-1
  Scenario Outline: TS-130-1-1 Ready for pickup from the wrong status
    Given a booking with the job status <status>
    When Max tries to record ready for pickup
    Then ShopWorks shall refuse

    Examples:
      | status            |
      | arrived           |
      | waiting for parts |

  @AC-130-2
  Scenario: TS-130-2-1 Waiting for parts before work start
    Given a booking with the job status arrived
    When Max tries to record waiting for parts
    Then ShopWorks shall refuse

  @AC-131-1
  Scenario: TS-131-1-1 More bay time after the booked period
    Given a timed booking whose booked period ended on Monday 14 December 2026 at 11:00
    And its work start has been recorded and it is waiting for parts
    When Mark adds a bay reservation of "Bay 1" on Wednesday 16 December 2026 from 08:00 to 10:00
    And "Bay 1" can take its services and has no other bay reservation then
    Then ShopWorks shall add the bay reservation

  @AC-131-2
  Scenario: TS-131-2-1 Extra bay time overlapping another reservation
    Given a booking whose work start has been recorded
    And "Bay 1" has a bay reservation on 16 December 2026 from 09:00 to 10:00
    When Mark adds a bay reservation of "Bay 1" on 16 December 2026 from 08:00 to 10:00 to the booking
    Then ShopWorks shall refuse the bay reservation

  @AC-131-3
  Scenario: TS-131-3-1 No second bay reservation for a timed booking before work start
    Given a confirmed timed booking whose work start has not been recorded
    When Mark tries to add a second bay reservation to it
    Then ShopWorks shall refuse

  @AC-132-1
  Scenario: TS-132-1-1 Manager marks a no-show
    Given a confirmed booking with the visit time 10:00 today and a paid deposit of £20.00
    And its car has not arrived
    When Mark marks it as a no-show at 10:30
    Then the booking shall be a no-show booking
    And ShopWorks shall free its bay reservations
    And ShopWorks shall not refund the £20.00

  @AC-132-2
  Scenario: TS-132-2-1 No-show marked too early
    Given a confirmed booking with the visit time 10:00 today whose car has not arrived
    When Mark tries to mark it as a no-show at 10:29
    Then ShopWorks shall refuse

  @AC-132-3
  Scenario: TS-132-3-1 No-show after the car arrived
    Given a confirmed booking whose car has arrived
    Then ShopWorks shall not let Mark mark it as a no-show

  @AC-132-4
  Scenario: TS-132-4-1 Unmarked missing car
    Given a confirmed booking with the visit time 10:00 on 14 December 2026 whose car never arrived
    And no manager marked it as a no-show
    Then on 15 December 2026 it shall still be a confirmed booking

  @AC-133-1
  Scenario: TS-133-1-1 Mechanic's jobs in order
    Given Max has open confirmed bookings with work periods starting at 14:00 and at 09:00 today
    When Max opens the list of jobs
    Then ShopWorks shall show the one starting at 09:00 first

  @AC-133-2
  Scenario: TS-133-2-1 Details of a mechanic's job
    Given an open confirmed booking of Max's for Anna's car "AB12CDE"
    When Max opens it
    Then ShopWorks shall show the registration number, vehicle type, make, model and year of "AB12CDE"
    And ShopWorks shall show Anna's full name, the services, the client's note, the bay reservations, the job status and the approved extra work

  @AC-133-3
  Scenario: TS-133-3-1 Another mechanic's job not shown
    Given an open confirmed booking whose mechanic is Mia
    When Max opens the list of jobs
    Then ShopWorks shall not show that booking

  @AC-134-1
  Scenario: TS-134-1-1 Mechanic sees no contacts or money
    Given an open confirmed booking of Max's with a cost estimate and a paid deposit
    When Max opens it
    Then ShopWorks shall not show Anna's contacts
    And ShopWorks shall not show any price, the cost estimate or the deposit

  @AC-135-1
  Scenario: TS-135-1-1 Client sees the status and its history
    Given Anna's booking went to arrived at 09:40 and to in progress at 10:05
    When Anna opens the booking
    Then ShopWorks shall show the job status in progress
    And ShopWorks shall show the change to arrived at 09:40 and to in progress at 10:05

  @AC-135-2
  Scenario: TS-135-2-1 Client sees the parts information
    Given Anna's booking is waiting for parts with the expected parts date 18 December 2026 and the parts note "Brake discs ordered from supplier"
    When Anna opens the booking
    Then ShopWorks shall show the expected parts date 18 December 2026 and the parts note "Brake discs ordered from supplier"

  @AC-136-1
  Scenario: TS-136-1-1 Client sees neither mechanic nor service bay
    Given Anna's booking has the mechanic Max and a bay reservation of "Bay 1"
    When Anna opens the booking
    Then ShopWorks shall not show "Max" or "Bay 1"

  @AC-137-1
  Scenario: TS-137-1-1 Managers see who made a change
    Given a booking of Max's with the job status in progress
    When Mark records ready for pickup at 15:20
    Then ShopWorks shall show the managers the change to ready for pickup at 15:20 made by Mark
