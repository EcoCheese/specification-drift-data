# feature: shop-subscription
# requirements: REQ-232, REQ-233, REQ-234, REQ-235, REQ-236, REQ-237, REQ-238, REQ-239, REQ-240, REQ-241, REQ-242, REQ-243, REQ-244, REQ-245, REQ-246, REQ-247, REQ-248, REQ-249, REQ-250

Feature: Shop subscription

  Background:
    Given the operator account "Pat"
    And the plans "Standard" at £49.00 and "Plus" at £79.00 a month excluding VAT
    And the VAT rate is 20%
    And the shop "Kwik Garage" on the plan "Standard" with the shop owner "Olivia", the manager "Mark" and the mechanic "Max"

  @AC-232-1
  Scenario: TS-232-1-1 Operator defines a plan
    When Pat defines the plan "Starter" at £29.00 a month
    Then ShopWorks shall offer "Starter" when Pat creates a shop

  @AC-232-2
  Scenario: TS-232-2-1 Only the operator defines plans
    When Olivia tries to define a plan
    Then ShopWorks shall refuse

  @AC-233-1
  Scenario Outline: TS-233-1-1 Plan at the limits
    When Pat defines a plan with a name of 50 characters and a monthly price of <price>
    Then ShopWorks shall save the plan

    Examples:
      | price      |
      | £1.00      |
      | £10,000.00 |

  @AC-233-2
  Scenario Outline: TS-233-2-1 Plan name not accepted
    When Pat defines a plan with <name>
    Then ShopWorks shall refuse it

    Examples:
      | name                        |
      | an empty name               |
      | a name of 51 characters     |
      | the name "Standard"         |

  @AC-233-3
  Scenario Outline: TS-233-3-1 Plan price not accepted
    When Pat defines a plan with the monthly price <price>
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be from £1.00 to £10,000.00 in whole pence

    Examples:
      | price      |
      | £0.99      |
      | £10,000.01 |
      | £49.005    |

  @AC-234-1
  Scenario: TS-234-1-1 Plan price raised mid-period
    Given the billing period of "Kwik Garage" runs from 31 December 2026 to 31 January 2027
    When Pat raises "Standard" to £59.00 on 10 January 2027
    Then ShopWorks shall charge "Kwik Garage" £59.00 plus VAT from the billing period starting 31 January 2027

  @AC-235-1
  Scenario: TS-235-1-1 Trial of 30 days
    When Pat creates the shop "Fast Fit" at 10:00 on 1 December 2026
    Then its trial shall end at 10:00 on 31 December 2026
    And ShopWorks shall charge "Fast Fit" nothing before then

  @AC-236-1
  Scenario: TS-236-1-1 Card added at the payment provider
    When Olivia adds a card for the subscription
    Then ShopWorks shall send Olivia to the payment page of ShopWorks's own payment provider
    And ShopWorks shall not receive or store the card number or security code

  @AC-236-2
  Scenario: TS-236-2-1 Card replaced
    Given "Kwik Garage" has a card for the subscription
    When Olivia replaces it with another card
    Then ShopWorks shall charge the new card from then on

  @AC-237-1
  Scenario: TS-237-1-1 First charge at the end of the trial
    Given the trial of "Kwik Garage" ends at 10:00 on 31 December 2026
    And "Kwik Garage" has a card
    Then ShopWorks shall charge £58.80 at 10:00 on 31 December 2026
    And the billing period shall run up to 10:00 on 31 January 2027

  @AC-237-2
  Scenario: TS-237-2-1 Next billing period
    Given the billing period of "Kwik Garage" ends at 10:00 on 31 January 2027
    When that time comes
    Then ShopWorks shall start the next billing period at once
    And ShopWorks shall charge £58.80 then

  @AC-238-1
  Scenario: TS-238-1-1 Failed charge starts a grace period
    When the charge of "Kwik Garage" fails at 10:00 on 31 December 2026
    Then ShopWorks shall start a grace period ending at 10:00 on 14 January 2027
    And ShopWorks shall tell Olivia

  @AC-238-2
  Scenario: TS-238-2-1 Retried charge succeeds
    Given "Kwik Garage" is in a grace period
    When a retried charge succeeds
    Then ShopWorks shall end the grace period
    And "Kwik Garage" shall keep running

  @AC-238-3
  Scenario: TS-238-3-1 Bookings go on during the grace period
    Given "Kwik Garage" is in a grace period
    When a client opens its booking page
    Then ShopWorks shall offer free visit times as usual

  @AC-239-1
  Scenario: TS-239-1-1 Reminders before the trial ends
    Given "Kwik Garage" has no card and its trial ends at 10:00 on 31 December 2026
    Then ShopWorks shall remind Olivia to add a card at 10:00 on 24 December 2026
    And ShopWorks shall remind Olivia again at 10:00 on 30 December 2026

  @AC-239-2
  Scenario: TS-239-2-1 Trial ends without a card
    Given "Kwik Garage" has no card
    When its trial ends
    Then ShopWorks shall start a grace period of 14 days

  @AC-239-3
  Scenario: TS-239-3-1 Card added during the grace period
    Given the trial of "Kwik Garage" ended without a card and it is in the grace period
    When Olivia adds a card
    Then ShopWorks shall charge the first billing period at once
    And ShopWorks shall end the grace period

  @AC-239-4
  Scenario: TS-239-4-1 No reminders with a card
    Given "Kwik Garage" has a card during its trial
    Then ShopWorks shall not send the reminders to add a card

  @AC-240-1
  Scenario: TS-240-1-1 Shop suspended after the grace period
    Given the grace period of "Kwik Garage" ends without payment
    Then "Kwik Garage" shall be suspended

  @AC-240-2
  Scenario: TS-240-2-1 Booking page of a suspended shop
    Given "Kwik Garage" is suspended
    When a client opens its booking page
    Then ShopWorks shall show that it is not taking bookings
    And ShopWorks shall offer no visit time

  @AC-240-3
  Scenario: TS-240-3-1 Manager cannot book for a suspended shop
    Given "Kwik Garage" is suspended
    When Mark tries to book for a client
    Then ShopWorks shall refuse

  @AC-240-4
  Scenario Outline: TS-240-4-1 Open bookings of a suspended shop go on
    Given "Kwik Garage" is suspended and has an open booking
    When <person> <action>
    Then ShopWorks shall accept it

    Examples:
      | person | action                                    |
      | Mark   | reschedules the booking                   |
      | Max    | records ready for pickup                  |
      | Mark   | records a counter payment and the pickup  |

  @AC-240-5
  Scenario: TS-240-5-1 No charges while suspended
    Given "Kwik Garage" is suspended
    When the date of its next billing period comes
    Then ShopWorks shall charge nothing

  @AC-241-1
  Scenario: TS-241-1-1 Overdue charge paid
    Given "Kwik Garage" is suspended with an overdue charge of £58.80
    When Olivia pays £58.80 on 20 January 2027
    Then ShopWorks shall end the suspension at once
    And ShopWorks shall start a billing period from 20 January 2027

  @AC-242-1
  Scenario: TS-242-1-1 Shop owner cancels
    Given the billing period of "Kwik Garage" ends at 10:00 on 31 January 2027
    When Olivia cancels the subscription on 10 January 2027
    Then "Kwik Garage" shall keep running until 10:00 on 31 January 2027
    And ShopWorks shall refund nothing
    And ShopWorks shall charge nothing on 31 January 2027

  @AC-242-2
  Scenario Outline: TS-242-2-1 Only shop owners manage the subscription
    When <person> tries to <action>
    Then ShopWorks shall refuse

    Examples:
      | person | action                     |
      | Mark   | cancel the subscription    |
      | Max    | add a card                 |

  @AC-243-1
  Scenario: TS-243-1-1 Cancellation withdrawn in time
    Given Olivia cancelled the subscription and its billing period ends on 31 January 2027
    When Olivia withdraws the cancellation on 29 January 2027
    Then ShopWorks shall charge the next billing period on 31 January 2027

  @AC-243-2
  Scenario: TS-243-2-1 Too late to withdraw a cancellation
    Given the paid billing period of the cancelled subscription has ended
    Then ShopWorks shall not let Olivia withdraw the cancellation

  @AC-244-1
  Scenario: TS-244-1-1 Cancelled shop without open bookings closes
    Given "Kwik Garage" cancelled its subscription and has no open booking
    When its paid billing period ends
    Then ShopWorks shall close "Kwik Garage"

  @AC-244-2
  Scenario: TS-244-2-1 Cancelled shop with open bookings
    Given "Kwik Garage" cancelled its subscription and has two open bookings
    When its paid billing period ends
    Then ShopWorks shall suspend "Kwik Garage" without charge
    And ShopWorks shall list the two bookings to Olivia

  @AC-244-3
  Scenario: TS-244-3-1 Last open booking ends
    Given "Kwik Garage" is suspended after cancelling and has one open booking
    When Mark records its pickup
    Then ShopWorks shall close "Kwik Garage"

  @AC-245-1
  Scenario: TS-245-1-1 Booking page of a closed shop
    Given "Kwik Garage" is closed
    When a client opens its booking page
    Then ShopWorks shall show that it no longer takes bookings

  @AC-245-2
  Scenario: TS-245-2-1 Staff of a closed shop cannot sign in
    Given "Kwik Garage" is closed
    When Mark tries to sign in
    Then ShopWorks shall refuse

  @AC-245-3
  Scenario: TS-245-3-1 Client keeps the history
    Given "Kwik Garage" is closed
    And the client "Anna" had a completed booking there
    When Anna opens that booking
    Then ShopWorks shall show its itemised bill and receipts

  @AC-246-1
  Scenario: TS-246-1-1 Operator reopens a closed shop
    Given "Kwik Garage" is closed
    When Pat reopens it on 1 March 2027
    Then ShopWorks shall charge £58.80 for the billing period from 1 March 2027
    And ShopWorks shall let Olivia, Mark and Max sign in again

  @AC-247-1
  Scenario: TS-247-1-1 VAT invoice for a charge
    When ShopWorks charges "Kwik Garage" £58.80 for "Standard"
    Then ShopWorks shall issue a VAT invoice with ShopWorks's VAT number, the next invoice number, the date and the billing period
    And the invoice shall show net £49.00, VAT £9.80 and gross £58.80

  @AC-247-2
  Scenario: TS-247-2-1 Shop owner downloads invoices
    When Olivia opens the subscription of "Kwik Garage"
    Then ShopWorks shall let Olivia download every VAT invoice of the shop as a PDF

  @AC-247-3
  Scenario Outline: TS-247-3-1 Staff cannot download subscription invoices
    When <person> tries to download a subscription invoice
    Then ShopWorks shall refuse

    Examples:
      | person |
      | Mark   |
      | Max    |

  @AC-248-1
  Scenario: TS-248-1-1 Operator sees plans and statuses
    When Pat opens the list of shops
    Then ShopWorks shall show for each shop its plan and its subscription status

  @AC-248-2
  Scenario: TS-248-2-1 Operator sees a shop's charges
    When Pat opens "Kwik Garage"
    Then ShopWorks shall show its subscription charges with their dates, amounts and whether they succeeded

  @AC-249-1
  Scenario: TS-249-1-1 Operator moves a shop to another plan
    Given "Kwik Garage" is in a billing period on "Standard"
    When Pat moves it to "Plus"
    Then ShopWorks shall charge "Plus" from the next billing period

  @AC-249-2
  Scenario: TS-249-2-1 Shop owner cannot change the plan
    When Olivia tries to move "Kwik Garage" to "Plus"
    Then ShopWorks shall refuse

  @AC-250-1
  Scenario: TS-250-1-1 Trial extended by 90 days
    Given "Kwik Garage" is in its trial
    When Pat extends the trial by 90 days
    Then ShopWorks shall save the extension

  @AC-250-2
  Scenario: TS-250-2-1 Trial extended beyond 90 days
    Given Pat has extended the trial of "Kwik Garage" by 60 days
    When Pat extends it by another 31 days
    Then ShopWorks shall refuse
    And ShopWorks shall say that the limit is 90 days in all

  @AC-250-3
  Scenario: TS-250-3-1 Ended trial cannot be extended
    Given the trial of "Kwik Garage" has ended
    When Pat tries to extend it
    Then ShopWorks shall refuse
