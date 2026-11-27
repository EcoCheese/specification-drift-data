# feature: booking-changes
# requirements: REQ-172, REQ-173, REQ-174, REQ-175, REQ-176, REQ-177, REQ-178, REQ-179, REQ-180, REQ-181, REQ-182, REQ-183, REQ-184

Feature: Booking changes

  Background:
    Given a shop "Kwik Garage" with the phone number "020 7946 0000", the manager "Mark" and the mechanic "Max"
    And the client "Anna" with the car "AB12CDE"
    And it is 10:00 on 14 December 2026

  @AC-172-1
  Scenario: TS-172-1-1 Reschedule exactly at the cut-off
    Given Anna's confirmed booking with the cancellation cut-off 24 hours has the visit time 15 December 2026 10:00
    Then ShopWorks shall let Anna reschedule it

  @AC-172-2
  Scenario: TS-172-2-1 Reschedule just after the cut-off
    Given Anna's confirmed booking with the cancellation cut-off 24 hours has the visit time 15 December 2026 09:59
    Then ShopWorks shall not let Anna reschedule it

  @AC-172-3
  Scenario: TS-172-3-1 Reschedule only to free visit times
    Given Anna's booking can be rescheduled
    And the minimum notice of "Kwik Garage" is 2 hours
    When Anna looks for new visit times on 14 December 2026
    Then ShopWorks shall not offer 11:30
    And ShopWorks shall offer only free visit times under the rules for making a booking

  @AC-172-4
  Scenario Outline: TS-172-4-1 Bookings that cannot be rescheduled
    Given Anna's booking <state>
    Then ShopWorks shall not let Anna reschedule it

    Examples:
      | state                    |
      | is a cancelled booking   |
      | is a rejected booking    |
      | is a no-show booking     |
      | is a completed booking   |
      | has its car arrived      |

  @AC-173-1
  Scenario: TS-173-1-1 Booking moved by half an hour
    Given Anna's booking has the booked period from 10:00 to 11:00 on 16 December 2026
    And only its own service bay can take its services
    And nothing else is booked on 16 December 2026
    When Anna looks for new visit times on 16 December 2026
    Then ShopWorks shall offer 10:30

  @AC-173-2
  Scenario: TS-173-2-1 Drop-off booking moved within a full day
    Given the daily drop-off limit of "Kwik Garage" is 3
    And 16 December 2026 has 3 drop-off bookings, one of which is Anna's
    When Anna looks for new visit times on 16 December 2026 for that booking
    Then ShopWorks shall offer visit times on that date

  @AC-174-1
  Scenario: TS-174-1-1 Reschedule keeps the deposit and estimate
    Given Anna's booking has a paid deposit of £20.00 and an accepted cost estimate of £180.00
    When Anna reschedules it to 17 December 2026 at 09:00
    Then the booking shall keep the paid deposit of £20.00
    And it shall keep the accepted cost estimate of £180.00

  @AC-174-2
  Scenario: TS-174-2-1 Reschedule does not change car or services
    When Anna reschedules a booking
    Then ShopWorks shall not offer to change its car or its services

  @AC-174-3
  Scenario: TS-174-3-1 No new deposit payment
    Given Anna's booking has a paid deposit of £20.00
    When Anna reschedules it
    Then ShopWorks shall not ask Anna to pay a deposit

  @AC-175-1
  Scenario: TS-175-1-1 Confirmed booking requested again
    Given Anna's confirmed booking has a bay reservation of "Bay 1" and the mechanic Max
    When Anna reschedules it
    Then it shall be a requested booking
    And it shall have no bay reservation and no mechanic

  @AC-175-2
  Scenario: TS-175-2-1 Requested booking stays requested
    Given Anna's booking is a requested booking
    When Anna reschedules it
    Then it shall be a requested booking

  @AC-176-1
  Scenario: TS-176-1-1 Client cancels exactly at the cut-off
    Given Anna's confirmed booking with the cancellation cut-off 24 hours has the visit time 15 December 2026 10:00
    And a paid online deposit of £20.00
    When Anna cancels it
    Then it shall be a cancelled booking
    And ShopWorks shall free its visit time and bay reservations
    And ShopWorks shall refund £20.00

  @AC-176-2
  Scenario: TS-176-2-1 Client cannot cancel after the cut-off
    Given Anna's confirmed booking with the cancellation cut-off 24 hours has the visit time 15 December 2026 09:59
    Then ShopWorks shall not let Anna cancel it

  @AC-177-1
  Scenario: TS-177-1-1 Requested booking cancelled shortly before the visit
    Given Anna's requested booking with a paid deposit of £20.00 has the visit time 14 December 2026 11:00
    When Anna cancels it
    Then it shall be a cancelled booking
    And ShopWorks shall refund £20.00

  @AC-178-1
  Scenario: TS-178-1-1 Client told to call the shop
    Given Anna's confirmed booking with the cancellation cut-off 24 hours has the visit time 14 December 2026 16:00
    When Anna opens the booking
    Then ShopWorks shall show the phone number "020 7946 0000"
    And ShopWorks shall not offer to reschedule or cancel it

  @AC-179-1
  Scenario: TS-179-1-1 Manager reschedules after the cut-off
    Given Anna's confirmed booking with the cancellation cut-off 24 hours has the visit time 14 December 2026 13:00
    When Mark reschedules it to the free visit time 16 December 2026 09:00
    Then the booking shall have the visit time 16 December 2026 09:00
    And it shall be a requested booking

  @AC-179-2
  Scenario: TS-179-2-1 Manager bound by the booking rules
    Given the minimum notice of "Kwik Garage" is 2 hours
    When Mark looks for new visit times for Anna's booking on 14 December 2026
    Then ShopWorks shall not offer 11:30

  @AC-179-3
  Scenario: TS-179-3-1 Manager cannot reschedule after arrival
    Given the car of Anna's booking has arrived
    Then ShopWorks shall not let Mark reschedule it

  @AC-180-1
  Scenario: TS-180-1-1 Manager cancels with a reason
    When Mark cancels Anna's booking with the reason "Client asked by phone"
    Then it shall be a cancelled booking
    And ShopWorks shall free its visit time and bay reservations
    And ShopWorks shall show Anna the reason "Client asked by phone"

  @AC-180-2
  Scenario Outline: TS-180-2-1 Manager cancels without a proper reason
    When Mark tries to cancel Anna's booking with <reason>
    Then ShopWorks shall refuse

    Examples:
      | reason                     |
      | no reason                  |
      | a reason of 501 characters |

  @AC-180-3
  Scenario: TS-180-3-1 Mechanic cannot cancel
    When Max tries to cancel Anna's booking
    Then ShopWorks shall refuse

  @AC-181-1
  Scenario: TS-181-1-1 Manager cancels before the cut-off
    Given Anna's booking with the cancellation cut-off 24 hours has the visit time 16 December 2026 10:00 and a paid deposit of £20.00
    When Mark cancels it
    Then ShopWorks shall refund £20.00
    And ShopWorks shall not offer Mark to keep the deposit

  @AC-181-2
  Scenario: TS-181-2-1 Manager keeps the deposit when the client cancels late
    Given Anna's booking with the cancellation cut-off 24 hours has the visit time 14 December 2026 16:00 and a paid deposit of £20.00
    When Mark cancels it, records that Anna asked to cancel, and chooses to keep the deposit
    Then ShopWorks shall not refund the £20.00

  @AC-181-3
  Scenario: TS-181-3-1 Manager refunds the deposit when the client cancels late
    Given Anna's booking with the cancellation cut-off 24 hours has the visit time 14 December 2026 16:00 and a paid deposit of £20.00
    When Mark cancels it, records that Anna asked to cancel, and chooses to refund the deposit
    Then ShopWorks shall refund £20.00

  @AC-181-4
  Scenario: TS-181-4-1 Shop cancels after the cut-off
    Given Anna's booking with the cancellation cut-off 24 hours has the visit time 14 December 2026 16:00 and a paid deposit of £20.00
    When Mark cancels it and records that the shop is cancelling
    Then ShopWorks shall refund £20.00
    And ShopWorks shall not offer Mark to keep the deposit

  @AC-181-5
  Scenario: TS-181-5-1 Manager cancels without saying who asked
    Given Anna's booking has a paid deposit of £20.00
    When Mark tries to cancel it without recording whether Anna asked to cancel or the shop is cancelling
    Then ShopWorks shall refuse the cancellation

  @AC-182-1
  Scenario: TS-182-1-1 No cancellation after arrival
    Given the car of Anna's booking has arrived
    Then ShopWorks shall not offer Anna or Mark a way to cancel it

  @AC-182-2
  Scenario: TS-182-2-1 Declining the estimate after arrival still cancels
    Given the car of Anna's booking has arrived and work start has not been recorded
    When Anna declines the cost estimate
    Then it shall be a cancelled booking

  @AC-183-1
  Scenario: TS-183-1-1 Cash refund to be recorded
    Given Anna's booking has a paid cash deposit of £20.00 and can be cancelled
    When Anna cancels it
    Then ShopWorks shall show the managers a cash refund of £20.00 to be recorded

  @AC-183-2
  Scenario: TS-183-2-1 Receipt for the cash refund
    Given a cash refund of £20.00 to Anna is to be recorded
    When Mark records it
    Then Anna's client account shall have a receipt for the refund of £20.00

  @AC-184-1
  Scenario: TS-184-1-1 Client sees a manager's reschedule
    When Mark reschedules Anna's booking to 16 December 2026 at 14:00
    Then ShopWorks shall show Anna the visit time 16 December 2026 14:00
    And ShopWorks shall show that it is a requested booking

  @AC-184-2
  Scenario: TS-184-2-1 Client sees a manager's cancellation
    Given Anna's booking has a paid deposit of £20.00
    When Mark cancels it with the reason "Lift out of order" and a refund
    Then ShopWorks shall show Anna the cancellation, the reason "Lift out of order" and the refund of £20.00
