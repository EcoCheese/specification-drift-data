# feature: payment-provider
# requirements: REQ-185, REQ-186, REQ-187, REQ-188, REQ-189, REQ-190, REQ-191, REQ-192, REQ-193, REQ-194, REQ-195, REQ-196, REQ-197

Feature: Payment provider

  Background:
    Given a shop "Kwik Garage" with the shop owner "Olivia", the manager "Mark" and the mechanic "Max"
    And the supported payment providers "Provider A" and "Provider B"
    And the client "Anna"

  @AC-185-1
  Scenario: TS-185-1-1 Platform operator adds a payment provider
    When the platform operator adds the payment provider "Provider C"
    Then ShopWorks shall let Olivia connect a payment account with "Provider C"

  @AC-186-1
  Scenario: TS-186-1-1 Withdrawn payment provider not offered
    Given the platform operator has withdrawn "Provider B"
    When Olivia connects a payment account
    Then ShopWorks shall not offer "Provider B"

  @AC-186-2
  Scenario: TS-186-2-1 Connected account with a withdrawn payment provider keeps working
    Given "Kwik Garage" has a payment account with "Provider B"
    When the platform operator withdraws "Provider B"
    Then ShopWorks shall keep taking online payments and making refunds through that payment account

  @AC-187-1
  Scenario: TS-187-1-1 Shop owner connects a payment account
    When Olivia signs in at "Provider A" and allows ShopWorks to use the account
    Then the account shall be the payment account of "Kwik Garage"

  @AC-187-2
  Scenario: TS-187-2-1 No provider password in ShopWorks
    When Olivia connects a payment account with "Provider A"
    Then ShopWorks shall not ask for or store Olivia's password at "Provider A"

  @AC-187-3
  Scenario: TS-187-3-1 Shop owner stops at the payment provider
    When Olivia signs in at "Provider A" but does not allow ShopWorks to use the account
    Then "Kwik Garage" shall have no payment account

  @AC-188-1
  Scenario: TS-188-1-1 Shop switches payment provider
    Given "Kwik Garage" has a payment account with "Provider A"
    When Olivia connects a payment account with "Provider B"
    Then every later online payment for "Kwik Garage" shall go to the "Provider B" payment account only

  @AC-189-1
  Scenario: TS-189-1-1 Warning before disconnecting
    Given two open bookings of "Kwik Garage" have paid online deposits
    When Olivia disconnects the payment account
    Then ShopWorks shall warn Olivia
    And ShopWorks shall list those two bookings

  @AC-189-2
  Scenario: TS-189-2-1 Disconnect after the warning
    Given ShopWorks has warned Olivia about disconnecting the payment account
    When Olivia goes on
    Then "Kwik Garage" shall have no payment account

  @AC-190-1
  Scenario Outline: TS-190-1-1 Staff cannot manage the payment account
    When <person> tries to <action> the payment account of "Kwik Garage"
    Then ShopWorks shall refuse

    Examples:
      | person | action     |
      | Mark   | connect    |
      | Mark   | disconnect |
      | Max    | switch     |

  @AC-191-1
  Scenario: TS-191-1-1 Deposit paid into the shop's account
    Given "Kwik Garage" has a payment account with "Provider A"
    When Anna pays a deposit of £20.00 online for a booking at "Kwik Garage"
    Then the payment account of "Kwik Garage" shall receive £20.00
    And ShopWorks shall take no part of it

  @AC-192-1
  Scenario: TS-192-1-1 Client pays on the payment provider's page
    Given "Kwik Garage" has a payment account with "Provider A"
    When Anna pays online
    Then ShopWorks shall send Anna to the payment page of "Provider A"

  @AC-192-2
  Scenario: TS-192-2-1 No card details in ShopWorks
    When Anna pays online
    Then ShopWorks shall not receive or store Anna's card number or security code

  @AC-193-1
  Scenario: TS-193-1-1 Payment not yet confirmed
    Given Anna has returned from the payment page
    And "Provider A" has not yet confirmed the payment
    Then ShopWorks shall not record the payment as successful

  @AC-193-2
  Scenario: TS-193-2-1 Payment confirmed
    When "Provider A" confirms Anna's payment
    Then ShopWorks shall record the payment as successful

  @AC-194-1
  Scenario: TS-194-1-1 Service with an online deposit hidden
    Given "Kwik Garage" has no payment account
    And "Diagnostics" needs a deposit that must be paid online
    When Anna opens the booking page of "Kwik Garage"
    Then ShopWorks shall not show "Diagnostics"

  @AC-194-2
  Scenario: TS-194-2-1 Cash deposit only
    Given "Kwik Garage" has no payment account
    And "Brake check" needs a deposit that allows a cash deposit
    When Anna books "Brake check"
    Then ShopWorks shall make the deposit a cash deposit
    And ShopWorks shall not offer online payment

  @AC-194-3
  Scenario: TS-194-3-1 No online balance payment
    Given "Kwik Garage" has no payment account
    And Anna's booking is ready for pickup with a balance of £245.00
    Then ShopWorks shall not offer Anna to pay the balance online

  @AC-194-4
  Scenario: TS-194-4-1 Services without a deposit still bookable
    Given "Kwik Garage" has no payment account
    And "Tyre fitting" needs no deposit
    When Anna opens the booking page of "Kwik Garage"
    Then ShopWorks shall show "Tyre fitting"

  @AC-195-1
  Scenario: TS-195-1-1 Shop told that online payments are off
    Given "Kwik Garage" has no payment account
    And "Diagnostics" needs a deposit that must be paid online
    When Olivia or Mark opens ShopWorks
    Then ShopWorks shall say that online payments are off
    And ShopWorks shall say that "Diagnostics" cannot be booked

  @AC-196-1
  Scenario: TS-196-1-1 Refund through the receiving account
    Given Anna paid a deposit of £20.00 into the "Provider A" payment account of "Kwik Garage"
    When ShopWorks refunds the deposit
    Then ShopWorks shall refund £20.00 through that payment account

  @AC-196-2
  Scenario: TS-196-2-1 Refund through an earlier payment account
    Given Anna paid a deposit of £20.00 into the "Provider A" payment account of "Kwik Garage"
    And Olivia has since switched to "Provider B"
    And the "Provider A" payment account can still make refunds
    When ShopWorks refunds the deposit
    Then ShopWorks shall refund £20.00 through the "Provider A" payment account

  @AC-197-1
  Scenario: TS-197-1-1 Refund after the payment account was disconnected
    Given Anna paid a deposit of £20.00 into the payment account of "Kwik Garage"
    And Olivia has since disconnected that payment account
    When the deposit must be refunded
    Then ShopWorks shall show the managers a refund to settle of £20.00

  @AC-197-2
  Scenario: TS-197-2-1 Payment provider refuses a refund
    When "Provider A" refuses a refund of £20.00
    Then ShopWorks shall show the managers a refund to settle of £20.00

  @AC-197-3
  Scenario: TS-197-3-1 Manager settles a refund by bank transfer
    Given a refund to settle of £20.00 to Anna
    When Mark records it as paid back by bank transfer
    Then ShopWorks shall record the refund
    And Anna's client account shall have a receipt for the refund of £20.00

  @AC-197-4
  Scenario: TS-197-4-1 Successful refund needs no settling
    When ShopWorks refunds £20.00 through "Provider A" successfully
    Then ShopWorks shall not show a refund to settle
