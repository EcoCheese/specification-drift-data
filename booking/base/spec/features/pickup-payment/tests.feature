# feature: pickup-payment
# requirements: REQ-156, REQ-157, REQ-158, REQ-159, REQ-160, REQ-161, REQ-162, REQ-163, REQ-164, REQ-165, REQ-166, REQ-167, REQ-168, REQ-169, REQ-170, REQ-171

Feature: Pickup and payment

  Background:
    Given a shop "Kwik Garage" at "1 High Street, Leeds" with the manager "Mark" and the mechanic "Max"
    And the client "Anna" with a booking at "Kwik Garage" whose mechanic is Max

  @AC-156-1
  Scenario: TS-156-1-1 Bill total and balance
    Given Anna's booking has an accepted cost estimate of £180.00
    And approved extra work at £85.00
    And no discount
    And a paid deposit of £20.00
    Then ShopWorks shall show the bill total £265.00
    And ShopWorks shall show the balance £245.00

  @AC-156-2
  Scenario: TS-156-2-1 Declined extra work not in the bill
    Given Anna's booking has an accepted cost estimate of £180.00
    And declined extra work at £40.00
    Then the bill total shall be £180.00

  @AC-156-3
  Scenario: TS-156-3-1 Unpaid cash deposit not subtracted
    Given Anna's booking has an accepted cost estimate of £180.00
    And an unpaid cash deposit of £20.00
    Then the balance shall be £180.00

  @AC-157-1
  Scenario: TS-157-1-1 Itemised bill after work start
    Given work start has been recorded for Anna's booking
    When Anna opens the booking
    Then ShopWorks shall show the accepted cost estimate, each approved extra work, the discount with its reason, the paid deposit, the payments and refunds, and the balance

  @AC-157-2
  Scenario: TS-157-2-1 Bill without a VAT breakdown
    When Anna opens the itemised bill
    Then ShopWorks shall not show a VAT breakdown
    And ShopWorks shall say that the amounts include VAT

  @AC-158-1
  Scenario: TS-158-1-1 Manager gives a discount
    Given Anna's booking has the bill total £265.00 without a discount
    When Mark gives a discount of £15.00 with the reason "Loyal customer"
    Then the bill total shall be £250.00
    And ShopWorks shall show Anna the reason "Loyal customer"

  @AC-158-2
  Scenario Outline: TS-158-2-1 Discount without a proper reason
    When Mark gives a discount of £15.00 with <reason>
    Then ShopWorks shall refuse it

    Examples:
      | reason                     |
      | an empty reason            |
      | a reason of 201 characters |

  @AC-158-3
  Scenario: TS-158-3-1 Mechanic cannot give a discount
    When Max tries to give a discount of £15.00
    Then ShopWorks shall refuse

  @AC-158-4
  Scenario: TS-158-4-1 Discount changed before payment
    Given Anna's booking has a discount of £15.00 and no balance payment
    When Mark changes the discount to £10.00
    Then ShopWorks shall use the discount £10.00

  @AC-159-1
  Scenario Outline: TS-159-1-1 Discount at the limits
    Given the accepted cost estimate plus the approved extra work of Anna's booking is £265.00
    When Mark gives a discount of <amount>
    Then ShopWorks shall accept it

    Examples:
      | amount  |
      | £0.01   |
      | £265.00 |

  @AC-159-2
  Scenario Outline: TS-159-2-1 Discount outside the limits
    Given the accepted cost estimate plus the approved extra work of Anna's booking is £265.00
    When Mark gives a discount of <amount>
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be from £0.01 to £265.00

    Examples:
      | amount  |
      | £0.00   |
      | £265.01 |

  @AC-159-3
  Scenario: TS-159-3-1 Discount not in whole pence
    When Mark gives a discount of £15.005
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be in whole pence

  @AC-160-1
  Scenario: TS-160-1-1 Discount fixed after a balance payment
    Given a balance payment has been made for Anna's booking
    When Mark tries to change its discount
    Then ShopWorks shall refuse

  @AC-161-1
  Scenario: TS-161-1-1 Client pays the balance online
    Given Anna's booking is ready for pickup with the balance £245.00
    When Anna pays online
    Then ShopWorks shall take £245.00
    And ShopWorks shall record a balance payment of £245.00
    And the balance shall be £0.00

  @AC-161-2
  Scenario: TS-161-2-1 No online payment before ready for pickup
    Given Anna's booking has the job status in progress
    Then ShopWorks shall not let Anna pay the balance online

  @AC-161-3
  Scenario: TS-161-3-1 Nothing to pay
    Given Anna's booking is ready for pickup with the balance £0.00
    Then ShopWorks shall not offer Anna a payment

  @AC-161-4
  Scenario: TS-161-4-1 Online balance payment fails
    Given Anna's booking is ready for pickup with the balance £245.00
    When Anna's online payment fails
    Then the balance shall stay £245.00
    And ShopWorks shall let Anna try again

  @AC-162-1
  Scenario: TS-162-1-1 Manager records a cash payment
    Given Anna's booking is ready for pickup with the balance £245.00
    When Mark records a payment of £245.00 in cash at 16:10
    Then ShopWorks shall record a balance payment of £245.00 in cash at 16:10
    And the balance shall be £0.00

  @AC-162-2
  Scenario: TS-162-2-1 Part payment at the counter
    Given Anna's booking is ready for pickup with the balance £245.00
    When Mark tries to record a payment of £200.00
    Then ShopWorks shall refuse

  @AC-162-3
  Scenario: TS-162-3-1 Counter payment without a means of payment
    Given Anna's booking is ready for pickup with the balance £245.00
    When Mark tries to record a payment of £245.00 without a means of payment
    Then ShopWorks shall refuse

  @AC-162-4
  Scenario: TS-162-4-1 Mechanic cannot record a payment
    Given Anna's booking is ready for pickup with the balance £245.00
    When Max tries to record a payment of £245.00 by card terminal
    Then ShopWorks shall refuse

  @AC-163-1
  Scenario: TS-163-1-1 Online payment after a counter payment
    Given Anna's booking is ready for pickup with the balance £245.00
    And Anna has started to pay online
    When Mark records a payment of £245.00 by card terminal
    And Anna's online payment of £245.00 then succeeds
    Then ShopWorks shall refund £245.00 to Anna in full
    And ShopWorks shall tell Anna that the balance had already been paid

  @AC-164-1
  Scenario: TS-164-1-1 New balance after a reopening
    Given Anna has paid the balance of £245.00
    When Mark reopens the booking
    And Anna approves extra work at £40.00
    Then ShopWorks shall keep the payment of £245.00
    And the balance shall be £40.00

  @AC-165-1
  Scenario: TS-165-1-1 Online deposit above the bill refunded
    Given Anna's booking has a paid online deposit of £50.00 and the bill total £35.00
    When Mark records the pickup
    Then ShopWorks shall refund £15.00 through the payment provider

  @AC-165-2
  Scenario: TS-165-2-1 Cash deposit above the bill
    Given Anna's booking is ready for pickup with a paid cash deposit of £50.00 and the bill total £35.00
    When Mark goes to record the pickup
    Then ShopWorks shall ask Mark to record a cash refund of £15.00 first

  @AC-165-3
  Scenario: TS-165-3-1 No refund when the bill covers the deposit
    Given Anna's booking has a paid deposit of £20.00 and the bill total £265.00
    When the booking is completed
    Then ShopWorks shall refund nothing

  @AC-166-1
  Scenario: TS-166-1-1 Manager records the pickup
    Given Anna's booking is ready for pickup with the balance £0.00
    And it has a bay reservation for tomorrow
    When Mark records the pickup
    Then the booking shall be a completed booking
    And ShopWorks shall free the bay reservation for tomorrow

  @AC-166-2
  Scenario: TS-166-2-1 Completed booking is no longer open
    Given Mark has recorded the pickup of Anna's booking
    Then the booking shall have no job status
    And it shall not be an open booking

  @AC-167-1
  Scenario: TS-167-1-1 Pickup with an unpaid balance
    Given Anna's booking is ready for pickup with the balance £0.01
    When Mark tries to record the pickup
    Then ShopWorks shall refuse
    And ShopWorks shall say that the balance is unpaid

  @AC-167-2
  Scenario: TS-167-2-1 Pickup before ready
    Given Anna's booking has the job status in progress
    When Mark tries to record the pickup
    Then ShopWorks shall refuse
    And ShopWorks shall say that the car is not ready

  @AC-167-3
  Scenario: TS-167-3-1 Pickup before the cash refund is recorded
    Given Anna's booking is ready for pickup with a cash refund of £15.00 still to be recorded
    When Mark tries to record the pickup
    Then ShopWorks shall refuse
    And ShopWorks shall say that the cash refund must be recorded first

  @AC-167-4
  Scenario: TS-167-4-1 Mechanic cannot record the pickup
    Given Anna's booking is ready for pickup with the balance £0.00
    When Max tries to record the pickup
    Then ShopWorks shall refuse

  @AC-168-1
  Scenario: TS-168-1-1 Receipt for an online balance payment
    When Anna pays the balance of £245.00 online at 15:30
    Then Anna's client account shall have a receipt with "Kwik Garage", "1 High Street, Leeds", the booking, £245.00, online and 15:30

  @AC-168-2
  Scenario: TS-168-2-1 Receipt for a cash deposit
    When Mark records Anna's cash deposit of £20.00 as paid
    Then Anna's client account shall have a receipt for the deposit of £20.00 in cash

  @AC-168-3
  Scenario: TS-168-3-1 Receipt for a refund
    When ShopWorks refunds Anna's deposit of £20.00
    Then Anna's client account shall have a receipt for the refund of £20.00

  @AC-169-1
  Scenario: TS-169-1-1 Bill kept after completion
    Given Anna's booking has been completed
    When Anna or Mark opens the booking
    Then ShopWorks shall show its itemised bill with every payment and refund

  @AC-170-1
  Scenario: TS-170-1-1 Receipt is not a VAT invoice
    When Anna opens a receipt or a bill
    Then ShopWorks shall not call it an invoice
    And ShopWorks shall not show a VAT number or a VAT breakdown

  @AC-171-1
  Scenario Outline: TS-171-1-1 Manager of another shop cannot handle the money
    Given the manager "Oscar" of the shop "Fast Fit"
    When Oscar tries to record <step> for Anna's booking at "Kwik Garage"
    Then ShopWorks shall refuse

    Examples:
      | step            |
      | a payment       |
      | a cash refund   |
      | the pickup      |
