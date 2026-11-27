# feature: notifications
# requirements: REQ-198, REQ-199, REQ-200, REQ-201, REQ-203, REQ-204, REQ-205, REQ-206, REQ-207, REQ-208, REQ-209, REQ-210, REQ-211, REQ-212, REQ-213

Feature: Notifications

  Background:
    Given a shop "Kwik Garage" with the shop owner "Olivia", the managers "Mark" and "Mel" and the mechanic "Max"
    And the client "Anna" with the UK mobile number 07700900123, the email address anna@example.co.uk and the car "AB12CDE"

  @AC-198-1
  Scenario: TS-198-1-1 Booking received
    When Anna makes a booking at "Kwik Garage"
    Then ShopWorks shall send Anna a notice that the booking was received and waits for confirmation

  @AC-198-2
  Scenario: TS-198-2-1 Booking confirmed
    When Mark confirms Anna's booking
    Then ShopWorks shall send Anna a notice that it is confirmed

  @AC-198-3
  Scenario Outline: TS-198-3-1 Booking rejected
    When Anna's booking is rejected <how>
    Then ShopWorks shall send Anna a notice with the reason "<reason>"

    Examples:
      | how                                                    | reason                |
      | by Mark with the reason "Fully booked"                 | Fully booked          |
      | at its confirmation deadline                           | not confirmed in time |

  @AC-198-4
  Scenario: TS-198-4-1 Booking rescheduled by a manager
    When Mark reschedules Anna's booking to 16 December 2026 at 14:00
    Then ShopWorks shall send Anna a notice with the new visit time 16 December 2026 14:00

  @AC-198-5
  Scenario: TS-198-5-1 Booking cancelled by a manager
    When Mark cancels Anna's booking with the reason "Lift out of order"
    Then ShopWorks shall send Anna a notice with the reason "Lift out of order"

  @AC-198-6
  Scenario: TS-198-6-1 No notice about the client's own change
    When Anna reschedules the booking
    Then ShopWorks shall not send Anna a notice about the change

  @AC-199-1
  Scenario: TS-199-1-1 Cost estimate given
    When Mark gives Anna's booking a cost estimate of £180.00
    Then ShopWorks shall send Anna a notice asking Anna to accept or decline it

  @AC-199-2
  Scenario: TS-199-2-1 Cost estimate revised
    When Mark revises the cost estimate of Anna's booking to £220.00
    Then ShopWorks shall send Anna a notice asking Anna to answer the new cost estimate

  @AC-199-3
  Scenario: TS-199-3-1 Extra work sent
    When Mark sends extra work at £85.00 for Anna's booking
    Then ShopWorks shall send Anna a notice asking Anna to approve or decline it

  @AC-200-1
  Scenario: TS-200-1-1 Waiting for parts
    When Max records waiting for parts on Anna's booking with the expected parts date 18 December 2026
    Then ShopWorks shall send Anna a notice with the expected parts date 18 December 2026

  @AC-200-2
  Scenario: TS-200-2-1 Ready for pickup
    When Max records ready for pickup on Anna's booking
    Then ShopWorks shall send Anna a notice that the car is ready

  @AC-200-3
  Scenario Outline: TS-200-3-1 No notice for arrival or work start
    When Anna's booking gets the job status <status>
    Then ShopWorks shall not send Anna a notice

    Examples:
      | status      |
      | arrived     |
      | in progress |

  @AC-201-1
  Scenario: TS-201-1-1 Receipt for a balance payment
    When Anna pays the balance of £245.00 online
    Then ShopWorks shall send Anna a notice with the receipt for £245.00

  @AC-201-2
  Scenario: TS-201-2-1 Late deposit refunded
    When ShopWorks refunds a deposit Anna paid after the booking hold ended
    Then ShopWorks shall send Anna a notice with the receipt for the refund
    And the notice shall say that the visit time was released

  @AC-203-1
  Scenario: TS-203-1-1 Reminder sent at the lead time
    Given the reminder lead time of "Kwik Garage" is 24 hours
    And Anna's confirmed booking has the visit time 16 December 2026 10:00
    Then ShopWorks shall send Anna a reminder at 10:00 on 15 December 2026

  @AC-203-2
  Scenario: TS-203-2-1 No reminder for a requested booking
    Given the reminder lead time of "Kwik Garage" is 24 hours
    And Anna's booking with the visit time 16 December 2026 10:00 is still a requested booking at 10:00 on 15 December 2026
    Then ShopWorks shall not send Anna a reminder for it

  @AC-203-3
  Scenario: TS-203-3-1 No reminder for a booking confirmed late
    Given the reminder lead time of "Kwik Garage" is 24 hours
    And Anna's booking has the visit time 16 December 2026 10:00
    When Mark confirms it at 15:00 on 15 December 2026
    Then ShopWorks shall not send Anna a reminder for it

  @AC-203-4
  Scenario: TS-203-4-1 New reminder after rescheduling
    Given the reminder lead time of "Kwik Garage" is 24 hours
    And Anna was reminded of the booking with the visit time 16 December 2026 10:00
    When the booking is rescheduled to 21 December 2026 10:00 and confirmed again on 16 December 2026
    Then ShopWorks shall send Anna one reminder at 10:00 on 20 December 2026

  @AC-203-5
  Scenario: TS-203-5-1 One reminder per visit time
    Given ShopWorks has sent Anna the reminder for the visit time 16 December 2026 10:00
    Then ShopWorks shall not send another reminder for that visit time

  @AC-204-1
  Scenario: TS-204-1-1 Extra work notice by SMS and email
    When Mark sends extra work for Anna's booking
    Then ShopWorks shall send the notice by SMS to 07700900123
    And ShopWorks shall send the notice by email to anna@example.co.uk

  @AC-204-2
  Scenario: TS-204-2-1 Confirmation by email only
    When Mark confirms Anna's booking
    Then ShopWorks shall send the notice by email to anna@example.co.uk
    And ShopWorks shall not send it by SMS

  @AC-204-3
  Scenario: TS-204-3-1 Client with only a mobile number
    Given the client "Ben" has only the UK mobile number 07700900456
    When Mark confirms Ben's booking
    Then ShopWorks shall send the notice by SMS to 07700900456

  @AC-204-4
  Scenario: TS-204-4-1 Client with only an email address
    Given the client "Cara" has only the email address cara@example.co.uk
    When Mark sends extra work for Cara's booking
    Then ShopWorks shall send the notice by email to cara@example.co.uk

  @AC-205-1
  Scenario: TS-205-1-1 Content of a notice
    Given Anna's booking at "Kwik Garage" for "AB12CDE" has the visit time 16 December 2026 10:00
    When Mark confirms it
    Then the notice shall contain "Kwik Garage", "AB12CDE", "16 December 2026 10:00", that the booking is confirmed and a link to the booking

  @AC-205-2
  Scenario: TS-205-2-1 Link asks for sign-in
    Given someone is not signed in
    When they open the link in a notice
    Then ShopWorks shall ask them to sign in before showing the booking

  @AC-206-1
  Scenario: TS-206-1-1 Notices listed on the client account
    Given ShopWorks has sent Anna three notices
    When Anna opens the client account
    Then ShopWorks shall show all three notices with their times

  @AC-206-2
  Scenario: TS-206-2-1 Undelivered notice still listed
    Given a notice to Anna could not be delivered
    When Anna opens the client account
    Then ShopWorks shall show that notice

  @AC-207-1
  Scenario: TS-207-1-1 Only codes and booking notices
    When ShopWorks sends Anna a message
    Then it shall be a one-time code Anna asked for or a notice about one of Anna's bookings or payments

  @AC-207-2
  Scenario: TS-207-2-1 No messages without a reason
    Given nothing has happened to any booking or payment of Anna's
    And Anna has asked for no one-time code
    Then ShopWorks shall send Anna no message

  @AC-208-1
  Scenario: TS-208-1-1 SMS just before quiet hours
    When a notice SMS to Anna falls due at 20:59
    Then ShopWorks shall send it at 20:59

  @AC-208-2
  Scenario: TS-208-2-1 SMS at the start of quiet hours
    When a notice SMS to Anna falls due at 21:00 on 15 December 2026
    Then ShopWorks shall send it at 08:00 on 16 December 2026

  @AC-208-3
  Scenario: TS-208-3-1 SMS just before the end of quiet hours
    When a notice SMS to Anna falls due at 07:59
    Then ShopWorks shall send it at 08:00

  @AC-208-4
  Scenario: TS-208-4-1 Email during quiet hours
    When a notice to Anna falls due at 23:00
    Then ShopWorks shall send its email at 23:00

  @AC-208-5
  Scenario: TS-208-5-1 One-time code during quiet hours
    When Anna asks for a one-time code at 23:00
    Then ShopWorks shall send it at 23:00

  @AC-208-6
  Scenario: TS-208-6-1 Early reminder for an 08:00 visit
    Given Anna's confirmed booking has the visit time 08:00 and the reminder lead time is 2 hours
    When the reminder SMS falls due at 06:00
    Then ShopWorks shall send it at 06:00

  @AC-208-7
  Scenario: TS-208-7-1 Reminder held until 08:00 for an 08:30 visit
    Given Anna's confirmed booking has the visit time 08:30 and the reminder lead time is 2 hours
    When the reminder SMS falls due at 06:30
    Then ShopWorks shall send it at 08:00

  @AC-209-1
  Scenario: TS-209-1-1 Notice delivered on a retry
    Given an SMS notice to Anna failed at 10:00
    When it is delivered at 10:50
    Then ShopWorks shall not mark it as undelivered

  @AC-209-2
  Scenario: TS-209-2-1 Notice still undelivered after 1 hour
    Given an SMS notice to Anna was first sent at 10:00 and failed
    When it has still not been delivered at 11:00
    Then ShopWorks shall mark it as undelivered on Anna's booking
    And ShopWorks shall show it to Mark and Mel

  @AC-209-3
  Scenario: TS-209-3-1 Only the email delivered
    Given a notice to Anna was sent by SMS and email at 10:00
    And the email was delivered
    When the SMS has still not been delivered at 11:00
    Then ShopWorks shall mark the SMS as undelivered

  @AC-210-1
  Scenario: TS-210-1-1 Client's answer in the managers' list
    When Anna declines extra work on Anna's booking
    Then ShopWorks shall add the answer to the managers' list of things to act on

  @AC-210-2
  Scenario: TS-210-2-1 Client's cancellation in the managers' list
    When Anna cancels the booking
    Then ShopWorks shall add the cancellation to the managers' list of things to act on

  @AC-210-3
  Scenario: TS-210-3-1 Refund to settle in the managers' list
    When a refund to settle of £20.00 arises for Anna's booking
    Then ShopWorks shall add it to the managers' list of things to act on

  @AC-211-1
  Scenario: TS-211-1-1 Email to every manager about a new booking
    When Anna makes a booking at "Kwik Garage"
    Then ShopWorks shall send an email about it to Mark and to Mel

  @AC-211-2
  Scenario: TS-211-2-1 Email when a booking becomes urgent
    Given Anna's requested booking has the visit time 16 December 2026 10:00
    When it is still a requested booking at 10:00 on 15 December 2026
    Then ShopWorks shall send Mark and Mel an email that it is urgent

  @AC-211-3
  Scenario: TS-211-3-1 One email for a booking urgent from the start
    When Anna makes a booking whose visit time is 5 hours away
    Then ShopWorks shall send Mark one email about it
    And ShopWorks shall send Mel one email about it

  @AC-212-1
  Scenario: TS-212-1-1 Mechanic told about a new job
    When Mark gives Max Anna's booking
    Then ShopWorks shall show Max a notice about it

  @AC-212-2
  Scenario: TS-212-2-1 Mechanic told about an answer
    Given Max reported extra work on Anna's booking
    When Anna approves it
    Then ShopWorks shall show Max a notice that it was approved

  @AC-213-1
  Scenario: TS-213-1-1 No SMS to staff
    When ShopWorks tells Mark or Max about anything
    Then ShopWorks shall not use SMS
