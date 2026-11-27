# feature: booking-confirmation
# requirements: REQ-098, REQ-099, REQ-100, REQ-101, REQ-102, REQ-103, REQ-104, REQ-105, REQ-106, REQ-107, REQ-108, REQ-109, REQ-110, REQ-111, REQ-112, REQ-113, REQ-114, REQ-115, REQ-116, REQ-117

Feature: Booking confirmation

  Background:
    Given a shop "Kwik Garage" open from 08:00 to 18:00 on weekdays with a slot step of 30 minutes
    And the service bays "Bay 1", "Bay 2" and "Tyre bay"
    And the manager "Mark" and the mechanics "Max" and "Mia" of "Kwik Garage"
    And the client "Anna"

  @AC-098-1
  Scenario: TS-098-1-1 Earliest requested booking first
    Given a requested booking made at 09:00 and another made at 10:00
    When Mark opens the requested bookings
    Then ShopWorks shall show the booking made at 09:00 first

  @AC-098-2
  Scenario: TS-098-2-1 Visit time less than 24 hours away
    Given a requested booking whose visit time is 23 hours 59 minutes away
    When Mark opens the requested bookings
    Then ShopWorks shall mark it as urgent

  @AC-098-3
  Scenario: TS-098-3-1 Visit time 24 hours away
    Given a requested booking whose visit time is 24 hours away
    When Mark opens the requested bookings
    Then ShopWorks shall not mark it as urgent

  @AC-099-1
  Scenario: TS-099-1-1 Manager confirms a booking
    Given a requested booking of "Kwik Garage"
    When Mark confirms it with "Bay 1" and Max
    Then ShopWorks shall accept the confirmation

  @AC-099-2
  Scenario Outline: TS-099-2-1 Others cannot decide on a booking
    Given a requested booking of "Kwik Garage"
    And the manager "Oscar" of the shop "Fast Fit"
    When <person> tries to <action> the booking
    Then ShopWorks shall not accept it

    Examples:
      | person | action                     |
      | Max    | confirm                    |
      | Max    | give a cost estimate for   |
      | Oscar  | confirm                    |
      | Oscar  | reject                     |

  @AC-100-1
  Scenario: TS-100-1-1 Confirm a timed booking
    Given a requested timed booking with the booked period from 10:00 to 11:15
    When Mark confirms it with "Bay 1" and Max
    Then the booking shall be a confirmed booking
    And it shall have a bay reservation of "Bay 1" from 10:00 to 11:15
    And its mechanic shall be Max

  @AC-100-2
  Scenario Outline: TS-100-2-1 Timed booking confirmed without a bay or a mechanic
    Given a requested timed booking
    When Mark tries to confirm it <without>
    Then ShopWorks shall refuse
    And the booking shall stay a requested booking

    Examples:
      | without               |
      | with Max but no bay   |
      | with "Bay 1" but no mechanic |

  @AC-101-1
  Scenario: TS-101-1-1 Service bay that cannot take the service
    Given "Bay 1" cannot take "Tyre fitting"
    And a requested timed booking for "Tyre fitting"
    When Mark gives it "Bay 1"
    Then ShopWorks shall refuse the service bay

  @AC-101-2
  Scenario: TS-101-2-1 Service bay with an overlapping bay reservation
    Given a requested timed booking with the booked period from 10:00 to 11:00
    And "Bay 1" has a bay reservation from 10:30 to 11:30
    When Mark gives the booking "Bay 1"
    Then ShopWorks shall refuse the service bay

  @AC-101-3
  Scenario: TS-101-3-1 Service bay with a bay reservation that only touches
    Given a requested timed booking with the booked period from 10:00 to 11:00
    And "Bay 1" has a bay reservation from 11:00 to 12:00
    When Mark gives the booking "Bay 1"
    Then ShopWorks shall accept the service bay

  @AC-101-4
  Scenario: TS-101-4-1 Service bay another requested booking needs
    Given a requested booking A for "Brake check", which only "Bay 1" can take, from 10:00 to 11:00
    And a requested booking B for "Diagnostics", which "Bay 1" and "Bay 2" can take, from 10:00 to 11:00
    When Mark gives booking B "Bay 1"
    Then ShopWorks shall refuse the service bay
    And ShopWorks shall say that it would leave booking A without a service bay

  @AC-102-1
  Scenario: TS-102-1-1 Confirm a drop-off booking
    Given a requested drop-off booking with the booked period from Monday 14 December 2026 08:30 to Wednesday 16 December 2026 18:00
    When Mark confirms it with Max and a bay reservation of "Bay 2" on Tuesday 15 December 2026 from 08:00 to 12:00
    Then the booking shall be a confirmed booking with the mechanic Max
    And it shall have a bay reservation of "Bay 2" on 15 December 2026 from 08:00 to 12:00

  @AC-102-2
  Scenario Outline: TS-102-2-1 Drop-off booking confirmed without a mechanic or a bay reservation
    Given a requested drop-off booking
    When Mark tries to confirm it <without>
    Then ShopWorks shall refuse
    And the booking shall stay a requested booking

    Examples:
      | without                                  |
      | with Max but no bay reservation          |
      | with a bay reservation but no mechanic   |

  @AC-103-1
  Scenario: TS-103-1-1 Bay reservation for a whole day of the booked period
    Given a drop-off booking with the booked period from Monday 14 December 2026 08:30 to Wednesday 16 December 2026 18:00
    And "Bay 2" can take its services and has no bay reservation on 15 December 2026
    When Mark gives it a bay reservation of "Bay 2" on 15 December 2026 from 08:00 to 18:00
    Then ShopWorks shall accept the bay reservation

  @AC-103-2
  Scenario: TS-103-2-1 Bay reservation off the slot step
    Given a drop-off booking
    When Mark gives it a bay reservation from 08:00 to 12:15
    Then ShopWorks shall refuse the bay reservation

  @AC-103-3
  Scenario Outline: TS-103-3-1 Bay reservation outside one day's opening hours
    Given a drop-off booking
    When Mark gives it a bay reservation <period>
    Then ShopWorks shall refuse the bay reservation

    Examples:
      | period                                   |
      | on Tuesday from 16:00 to 18:30           |
      | from Tuesday 16:00 to Wednesday 10:00    |

  @AC-103-4
  Scenario: TS-103-4-1 Bay reservation after the booked period
    Given a drop-off booking whose booked period ends on Wednesday 16 December 2026 at 18:00
    When Mark gives it a bay reservation on Thursday 17 December 2026 from 08:00 to 10:00
    Then ShopWorks shall refuse the bay reservation

  @AC-103-5
  Scenario: TS-103-5-1 Bay reservation before the visit time
    Given a drop-off booking with the visit time Monday 14 December 2026 08:30
    When Mark gives it a bay reservation on 14 December 2026 from 08:00 to 10:00
    Then ShopWorks shall refuse the bay reservation

  @AC-103-6
  Scenario: TS-103-6-1 Bay reservation in a service bay that cannot take the services
    Given a drop-off booking for "Engine repair"
    And "Tyre bay" cannot take "Engine repair"
    When Mark gives it a bay reservation of "Tyre bay"
    Then ShopWorks shall refuse the bay reservation

  @AC-103-7
  Scenario: TS-103-7-1 Bay reservation overlapping another
    Given "Bay 2" has a bay reservation on 15 December 2026 from 10:00 to 11:00
    And a drop-off booking whose booked period includes 15 December 2026
    When Mark gives it a bay reservation of "Bay 2" on 15 December 2026 from 08:00 to 10:30
    Then ShopWorks shall refuse the bay reservation

  @AC-103-8
  Scenario: TS-103-8-1 Bay reservation that leaves a timed booking without a bay
    Given only "Bay 2" can take "Brake check"
    And a requested timed booking for "Brake check" on 15 December 2026 from 10:00 to 11:00
    And a drop-off booking whose booked period includes 15 December 2026
    When Mark gives the drop-off booking a bay reservation of "Bay 2" on 15 December 2026 from 08:00 to 12:00
    Then ShopWorks shall refuse the bay reservation
    And ShopWorks shall name the "Brake check" booking as left without a service bay

  @AC-104-1
  Scenario: TS-104-1-1 Move a timed booking to another service bay
    Given a confirmed timed booking with a bay reservation of "Bay 1" from 10:00 to 11:00
    And "Bay 2" can take its services and is free from 10:00 to 11:00
    When Mark moves the bay reservation to "Bay 2"
    Then the booking shall have a bay reservation of "Bay 2" from 10:00 to 11:00

  @AC-104-2
  Scenario: TS-104-2-1 Add a bay reservation to a drop-off booking
    Given a confirmed drop-off booking with one bay reservation
    When Mark adds a second bay reservation that keeps the rules for drop-off bay reservations
    Then the booking shall have two bay reservations

  @AC-104-3
  Scenario: TS-104-3-1 Remove the last bay reservation of a drop-off booking
    Given a confirmed drop-off booking with one bay reservation
    When Mark tries to remove it
    Then ShopWorks shall refuse
    And ShopWorks shall say that at least one bay reservation is needed

  @AC-104-4
  Scenario: TS-104-4-1 Move a bay reservation against the rules
    Given a confirmed timed booking with a bay reservation of "Bay 1" from 10:00 to 11:00
    And "Bay 2" has a bay reservation from 10:30 to 11:30
    When Mark moves the bay reservation to "Bay 2"
    Then ShopWorks shall refuse
    And the booking shall keep its bay reservation of "Bay 1" from 10:00 to 11:00

  @AC-104-5
  Scenario: TS-104-5-1 Move a timed booking's bay reservation to another time
    Given a confirmed timed booking with a bay reservation of "Bay 1" from 10:00 to 11:00
    When Mark tries to move it to 14:00
    Then ShopWorks shall refuse
    And ShopWorks shall say that the visit time is changed by rescheduling

  @AC-105-1
  Scenario: TS-105-1-1 Replace the mechanic
    Given an open confirmed booking with the mechanic Max
    When Mark replaces Max with Mia
    Then Mia shall be the only mechanic of the booking

  @AC-105-2
  Scenario: TS-105-2-1 No second mechanic
    Given an open confirmed booking with the mechanic Max
    When Mark tries to add Mia as a second mechanic
    Then the booking shall still have one mechanic

  @AC-105-3
  Scenario: TS-105-3-1 Mechanic of another shop
    Given the mechanic "Mo" of the shop "Fast Fit"
    When Mark tries to give a booking of "Kwik Garage" the mechanic Mo
    Then ShopWorks shall refuse

  @AC-106-1
  Scenario: TS-106-1-1 Mechanic with an overlapping booking
    Given Max has an open booking with the work period from 10:00 to 11:00
    When Mark gives Max a booking with the work period from 10:30 to 11:30
    Then ShopWorks shall warn Mark
    And ShopWorks shall name Max's other booking

  @AC-106-2
  Scenario: TS-106-2-1 Manager goes on after the warning
    Given ShopWorks has warned Mark that Max has an overlapping booking
    When Mark goes on
    Then the booking shall have the mechanic Max

  @AC-106-3
  Scenario: TS-106-3-1 Mechanic with a booking that only touches
    Given Max has an open booking with the work period from 10:00 to 11:00
    When Mark gives Max a booking with the work period from 11:00 to 12:00
    Then ShopWorks shall not warn Mark

  @AC-107-1
  Scenario: TS-107-1-1 Reject a booking with a paid deposit
    Given a requested booking with a paid deposit of £20.00
    When Mark rejects it with the reason "No diagnostics equipment that day"
    Then the booking shall be a rejected booking
    And ShopWorks shall free its visit time
    And ShopWorks shall refund £20.00

  @AC-107-2
  Scenario: TS-107-2-1 Reject a booking with an unpaid cash deposit
    Given a requested booking with an unpaid cash deposit of £20.00
    When Mark rejects it with the reason "Fully booked"
    Then the booking shall be a rejected booking
    And ShopWorks shall refund nothing

  @AC-107-3
  Scenario Outline: TS-107-3-1 Reject without a proper reason
    Given a requested booking
    When Mark tries to reject it with <reason>
    Then ShopWorks shall refuse
    And the booking shall stay a requested booking

    Examples:
      | reason                      |
      | no reason                   |
      | a reason of 501 characters  |

  @AC-107-4
  Scenario: TS-107-4-1 Confirmed booking cannot be rejected
    Given a confirmed booking
    When Mark tries to reject it
    Then ShopWorks shall refuse

  @AC-108-1
  Scenario: TS-108-1-1 Requested booking at its confirmation deadline
    Given a booking made 2 days before its visit time of 10:00 on 15 December 2026
    And a paid deposit of £20.00
    When it is still a requested booking at 09:00 on 15 December 2026
    Then ShopWorks shall reject it with the reason "not confirmed in time"
    And ShopWorks shall refund £20.00

  @AC-108-2
  Scenario: TS-108-2-1 Requested booking just before its confirmation deadline
    Given a booking made 2 days before its visit time of 10:00 on 15 December 2026
    When it is still a requested booking at 08:59 on 15 December 2026
    Then ShopWorks shall not reject it

  @AC-108-3
  Scenario: TS-108-3-1 Short-notice booking before its visit time
    Given a booking made at 09:30 for the visit time 10:00
    When it is still a requested booking at 09:59
    Then ShopWorks shall not reject it

  @AC-108-4
  Scenario: TS-108-4-1 Short-notice booking at its visit time
    Given a booking made at 09:30 for the visit time 10:00
    When it is still a requested booking at 10:00
    Then ShopWorks shall reject it with the reason "not confirmed in time"

  @AC-108-5
  Scenario: TS-108-5-1 Short-notice booking urgent from the start
    When a booking is made at 09:30 for the visit time 10:00
    Then ShopWorks shall mark it as urgent

  @AC-109-1
  Scenario: TS-109-1-1 Manager confirms while booking
    When Mark books a timed booking for Anna and gives it "Bay 1" and Max in the same step
    Then the booking shall be a confirmed booking

  @AC-109-2
  Scenario: TS-109-2-1 Manager books without confirming
    When Mark books for Anna without giving a mechanic
    Then the booking shall be a requested booking

  @AC-110-1
  Scenario: TS-110-1-1 Client sees a confirmation
    When Mark confirms Anna's booking
    Then ShopWorks shall show it to Anna as a confirmed booking

  @AC-110-2
  Scenario: TS-110-2-1 Client sees a rejection
    When Mark rejects Anna's booking with the reason "Fully booked"
    Then ShopWorks shall show it to Anna as a rejected booking with the reason "Fully booked"

  @AC-110-3
  Scenario: TS-110-3-1 Client does not see the service bay
    When Mark confirms Anna's booking with "Bay 1"
    Then ShopWorks shall not show Anna "Bay 1"

  @AC-111-1
  Scenario: TS-111-1-1 Cost estimate with a comment
    Given a confirmed booking of Anna's
    When Mark gives it a cost estimate of £180.00 with the comment "Includes front brake pads"
    Then ShopWorks shall show Anna the cost estimate £180.00 including VAT with the comment "Includes front brake pads"

  @AC-111-2
  Scenario: TS-111-2-1 Cost estimate for a requested booking
    Given a requested booking
    When Mark gives it a cost estimate of £90.00
    Then ShopWorks shall save the cost estimate

  @AC-111-3
  Scenario: TS-111-3-1 No first cost estimate after work start
    Given a booking without a cost estimate for which work start has been recorded
    When Mark tries to give it a cost estimate
    Then ShopWorks shall refuse

  @AC-112-1
  Scenario Outline: TS-112-1-1 Cost estimate at the limits
    When Mark gives a booking a cost estimate of <amount>
    Then ShopWorks shall save the cost estimate

    Examples:
      | amount     |
      | £0.00      |
      | £50,000.00 |

  @AC-112-2
  Scenario: TS-112-2-1 Cost estimate above the limit
    When Mark gives a booking a cost estimate of £50,000.01
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be from £0.00 to £50,000.00

  @AC-112-3
  Scenario: TS-112-3-1 Cost estimate not in whole pence
    When Mark gives a booking a cost estimate of £99.999
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be in whole pence

  @AC-112-4
  Scenario: TS-112-4-1 Comment at the limit
    When Mark gives a booking a cost estimate with a comment of 500 characters
    Then ShopWorks shall save the cost estimate

  @AC-112-5
  Scenario: TS-112-5-1 Comment over the limit
    When Mark gives a booking a cost estimate with a comment of 501 characters
    Then ShopWorks shall refuse it
    And ShopWorks shall say that the limit is 500 characters

  @AC-113-1
  Scenario: TS-113-1-1 Client accepts the cost estimate
    Given Anna's booking has a cost estimate of £180.00 that Anna has not answered
    When Anna accepts it at 14:05 on 10 December 2026
    Then ShopWorks shall record it as an accepted cost estimate, accepted at 14:05 on 10 December 2026

  @AC-113-2
  Scenario: TS-113-2-1 Nothing to accept without a cost estimate
    Given Anna's booking has no cost estimate
    Then ShopWorks shall not offer Anna anything to accept

  @AC-114-1
  Scenario: TS-114-1-1 Client declines the cost estimate
    Given Anna's confirmed booking has a paid deposit of £20.00 and a cost estimate of £180.00
    When Anna declines the cost estimate
    Then the booking shall be a cancelled booking
    And ShopWorks shall free its visit time and bay reservations
    And ShopWorks shall refund £20.00

  @AC-114-2
  Scenario: TS-114-2-1 Client declines the cost estimate within the cancellation cut-off
    Given Anna's booking has a cancellation cut-off of 24 hours and a paid deposit of £20.00
    And its visit time is 3 hours away
    When Anna declines its cost estimate
    Then ShopWorks shall refund £20.00

  @AC-115-1
  Scenario: TS-115-1-1 Revised cost estimate needs a new answer
    Given Anna has accepted a cost estimate of £180.00
    When Mark revises it to £220.00 before work start
    Then ShopWorks shall show Anna £220.00 as a cost estimate Anna has not answered

  @AC-115-2
  Scenario: TS-115-2-1 Earlier acceptance does not carry over
    Given Anna has accepted a cost estimate of £180.00
    When Mark revises it to £220.00 before work start
    Then the booking shall have no accepted cost estimate

  @AC-116-1
  Scenario: TS-116-1-1 Cost estimate cannot be revised after work start
    Given work start has been recorded for Anna's booking
    When Mark tries to revise its cost estimate
    Then ShopWorks shall refuse
    And ShopWorks shall say that extra work is the way to change the cost

  @AC-117-1
  Scenario: TS-117-1-1 Client sees an accepted cost estimate
    Given Anna's booking has an accepted cost estimate of £180.00
    When Anna opens the booking
    Then ShopWorks shall show £180.00 including VAT as accepted

  @AC-117-2
  Scenario: TS-117-2-1 Client sees a cost estimate waiting for an answer
    Given Anna's booking has a cost estimate Anna has not answered
    When Anna opens the booking
    Then ShopWorks shall show it as waiting for Anna's answer
