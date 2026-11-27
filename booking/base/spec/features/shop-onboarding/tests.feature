# feature: shop-onboarding
# requirements: REQ-214, REQ-215, REQ-216, REQ-217, REQ-218, REQ-219, REQ-220, REQ-221, REQ-222, REQ-223, REQ-224, REQ-225, REQ-226, REQ-227, REQ-228, REQ-229, REQ-230, REQ-231

Feature: Shop onboarding

  Background:
    Given the operator account "Pat"

  @AC-214-1
  Scenario: TS-214-1-1 Platform operator creates a shop
    When Pat creates the shop "Kwik Garage" at "1 High Street, Leeds" with the phone number "0113 496 0000", the booking page address "kwik-garage", the subscription plan "Standard" and the first shop owner "Olivia" with the email address olivia@kwik.co.uk
    Then ShopWorks shall create the shop "Kwik Garage"
    And ShopWorks shall send a staff invitation as shop owner to olivia@kwik.co.uk

  @AC-214-2
  Scenario Outline: TS-214-2-1 Shop without a required detail
    When Pat creates a shop without <detail>
    Then ShopWorks shall refuse
    And ShopWorks shall say that <detail> is missing

    Examples:
      | detail                                   |
      | a name                                   |
      | an address                               |
      | a phone number                           |
      | a booking page address                   |
      | a subscription plan                      |
      | the first shop owner's full name         |
      | the first shop owner's email address     |

  @AC-214-3
  Scenario: TS-214-3-1 Only the platform operator creates shops
    Given the shop owner "Olivia" of "Kwik Garage"
    When Olivia tries to create a shop
    Then ShopWorks shall refuse

  @AC-215-1
  Scenario Outline: TS-215-1-1 Booking page address at the limits
    When Pat creates a shop with the booking page address "<address>"
    Then ShopWorks shall accept the booking page address

    Examples:
      | address                                  |
      | kwk                                      |
      | kwik-garage-and-tyre-centre-leeds-north1 |

  @AC-215-2
  Scenario Outline: TS-215-2-1 Booking page address of the wrong length
    When Pat creates a shop with the booking page address "<address>"
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be from 3 to 40 characters

    Examples:
      | address                                   |
      | kw                                        |
      | kwik-garage-and-tyre-centre-leeds-north12 |

  @AC-215-3
  Scenario Outline: TS-215-3-1 Booking page address with other characters
    When Pat creates a shop with the booking page address "<address>"
    Then ShopWorks shall refuse it

    Examples:
      | address      |
      | Kwik-Garage  |
      | kwik garage  |
      | kwik_garage  |

  @AC-215-4
  Scenario: TS-215-4-1 Booking page address already taken
    Given the shop "Kwik Garage" has the booking page address "kwik-garage"
    When Pat creates another shop with the booking page address "kwik-garage"
    Then ShopWorks shall refuse it

  @AC-215-5
  Scenario: TS-215-5-1 Booking page address cannot be changed
    Given the shop "Kwik Garage" has been created
    Then ShopWorks shall not offer anyone a way to change its booking page address

  @AC-216-1
  Scenario: TS-216-1-1 New shop not taking bookings yet
    Given the shop "Kwik Garage" has no bookable service
    When a client opens its booking page
    Then ShopWorks shall show its shop profile
    And ShopWorks shall say that it is not taking bookings yet

  @AC-216-2
  Scenario: TS-216-2-1 First bookable service
    Given the shop "Kwik Garage" had no bookable service
    When "Tyre fitting" becomes a bookable service
    And a client opens the booking page
    Then ShopWorks shall show "Tyre fitting"
    And ShopWorks shall not say that the shop is not taking bookings

  @AC-217-1
  Scenario: TS-217-1-1 New staff account has one role in one shop
    When Mark accepts a staff invitation to "Kwik Garage" as a manager
    Then Mark's staff account shall have the role manager in "Kwik Garage" only

  @AC-217-2
  Scenario: TS-217-2-1 No second role or shop
    Given Mark's staff account is a manager of "Kwik Garage"
    When Olivia tries to make Mark's staff account also a mechanic, or a manager of another shop
    Then ShopWorks shall refuse

  @AC-218-1
  Scenario: TS-218-1-1 Email address of an existing staff account
    Given a staff account of the shop "Fast Fit" has the email address mark@kwik.co.uk
    When Olivia invites mark@kwik.co.uk to "Kwik Garage"
    Then ShopWorks shall refuse the staff invitation

  @AC-218-2
  Scenario: TS-218-2-1 Email address of an open staff invitation
    Given an open staff invitation has the email address mark@kwik.co.uk
    When Olivia invites mark@kwik.co.uk
    Then ShopWorks shall refuse the staff invitation

  @AC-218-3
  Scenario: TS-218-3-1 Email address that is a client contact
    Given mark@kwik.co.uk is a contact of a client account and of no staff account or open staff invitation
    When Olivia invites mark@kwik.co.uk as a manager
    Then ShopWorks shall send the staff invitation

  @AC-219-1
  Scenario: TS-219-1-1 Shop owner invites a manager
    Given the shop owner "Olivia" of "Kwik Garage"
    When Olivia invites "Mark" with the email address mark@kwik.co.uk as a manager
    Then ShopWorks shall send a staff invitation to mark@kwik.co.uk

  @AC-219-2
  Scenario Outline: TS-219-2-1 Only shop owners invite
    Given the <role> "Sam" of "Kwik Garage"
    When Sam tries to invite someone
    Then ShopWorks shall refuse

    Examples:
      | role     |
      | manager  |
      | mechanic |

  @AC-220-1
  Scenario: TS-220-1-1 Invitation accepted in time
    Given a staff invitation as manager of "Kwik Garage" was sent to mark@kwik.co.uk 6 days 23 hours ago
    When Mark opens the link and confirms the one-time code sent to mark@kwik.co.uk
    Then ShopWorks shall create Mark's staff account as a manager of "Kwik Garage"

  @AC-220-2
  Scenario: TS-220-2-1 Invitation expired
    Given a staff invitation was sent to mark@kwik.co.uk 7 days ago
    When Mark opens the link
    Then ShopWorks shall refuse it
    And ShopWorks shall say that the shop owner can send a new one

  @AC-220-3
  Scenario: TS-220-3-1 Invitation used twice
    Given Mark has accepted the staff invitation
    When someone opens its link again
    Then ShopWorks shall refuse it

  @AC-220-4
  Scenario: TS-220-4-1 Invitation without the one-time code
    When Mark opens the staff invitation link but does not confirm the one-time code
    Then ShopWorks shall not create the staff account

  @AC-221-1
  Scenario: TS-221-1-1 Invitation cancelled
    Given an open staff invitation to mark@kwik.co.uk
    When Olivia cancels it
    Then ShopWorks shall refuse its link

  @AC-221-2
  Scenario: TS-221-2-1 Invitation sent again
    Given an open staff invitation to mark@kwik.co.uk
    When Olivia sends it again
    Then ShopWorks shall send a new link valid for 7 days
    And ShopWorks shall refuse the earlier link

  @AC-221-3
  Scenario: TS-221-3-1 First owner's invitation sent again
    Given the staff invitation of the first shop owner of "Kwik Garage" is open
    When Pat sends it again
    Then ShopWorks shall send a new link valid for 7 days

  @AC-222-1
  Scenario: TS-222-1-1 Manager signs in
    Given Mark's staff account has the email address mark@kwik.co.uk
    When Mark signs in with mark@kwik.co.uk and the correct one-time code
    Then ShopWorks shall sign Mark in to the staff account

  @AC-222-2
  Scenario: TS-222-2-1 Staff code entered too late
    Given a one-time code was sent to the mechanic Max
    When Max enters it 10 minutes 1 second later
    Then ShopWorks shall refuse it

  @AC-222-3
  Scenario: TS-222-3-1 Email address without a staff account
    When someone asks to sign in as staff with unknown@example.co.uk
    Then ShopWorks shall not sign them in

  @AC-223-1
  Scenario: TS-223-1-1 Session ends after 12 hours
    Given Mark signed in at 07:00 and has kept working
    Then ShopWorks shall keep Mark's session at 18:59
    And ShopWorks shall end it at 19:00

  @AC-223-2
  Scenario: TS-223-2-1 Session ends after 60 minutes without activity
    Given Max's last action was at 10:00
    When it is 11:00
    Then ShopWorks shall end Max's session

  @AC-223-3
  Scenario: TS-223-3-1 Session kept just before the inactivity limit
    Given Max's last action was at 10:00
    When Max acts at 10:59
    Then ShopWorks shall keep Max's session

  @AC-223-4
  Scenario: TS-223-4-1 Session ends with the browser
    When Mark closes the browser
    Then ShopWorks shall end Mark's session

  @AC-224-1
  Scenario: TS-224-1-1 Shop owner removes a signed-in manager
    Given Mark is signed in
    When Olivia removes Mark's staff account
    Then ShopWorks shall remove it
    And ShopWorks shall end Mark's session at once

  @AC-224-2
  Scenario Outline: TS-224-2-1 Only shop owners remove staff
    Given the <role> "Sam" of "Kwik Garage"
    When Sam tries to remove a staff account
    Then ShopWorks shall refuse

    Examples:
      | role     |
      | manager  |
      | mechanic |

  @AC-225-1
  Scenario: TS-225-1-1 One of two shop owners removed
    Given "Kwik Garage" has the shop owners Olivia and Oscar
    When Olivia removes Oscar
    Then ShopWorks shall remove Oscar's staff account

  @AC-225-2
  Scenario: TS-225-2-1 Last shop owner not removed
    Given Olivia is the only shop owner of "Kwik Garage"
    When someone tries to remove Olivia's staff account
    Then ShopWorks shall refuse

  @AC-226-1
  Scenario: TS-226-1-1 Mechanic with open bookings
    Given the mechanic Max is the mechanic of two open bookings
    When Olivia removes Max
    Then ShopWorks shall refuse
    And ShopWorks shall list both bookings

  @AC-226-2
  Scenario: TS-226-2-1 Mechanic without open bookings
    Given the mechanic Max is the mechanic of no open booking
    When Olivia removes Max
    Then ShopWorks shall remove Max's staff account

  @AC-227-1
  Scenario: TS-227-1-1 Removed manager still named on records
    Given Mark recorded ready for pickup on a booking
    When Olivia removes Mark's staff account
    Then ShopWorks shall still show that change as made by Mark

  @AC-228-1
  Scenario: TS-228-1-1 Shop owner sees a booking like a manager
    When Olivia opens a booking of "Kwik Garage"
    Then ShopWorks shall show the same details, client contacts and amounts as it shows Mark

  @AC-228-2
  Scenario Outline: TS-228-2-1 Shop owner acts as a manager
    When Olivia <action>
    Then ShopWorks shall accept it as it would from a manager

    Examples:
      | action                          |
      | confirms a requested booking    |
      | records a counter payment       |

  @AC-229-1
  Scenario: TS-229-1-1 Operator sees a shop's setup
    When Pat opens the shop "Kwik Garage"
    Then ShopWorks shall show its shop setup, its staff accounts and whether it has a payment account

  @AC-229-2
  Scenario: TS-229-2-1 Operator sees no bookings or clients
    When Pat opens the shop "Kwik Garage"
    Then ShopWorks shall not show its bookings or its clients' details

  @AC-229-3
  Scenario: TS-229-3-1 Operator sees only what moving a car needs
    When Pat moves the car "AB12CDE" from Anna's client account to Ben's
    Then ShopWorks shall show Pat only "AB12CDE", whether it has an open booking, and the full names "Anna" and "Ben"

  @AC-230-1
  Scenario: TS-230-1-1 Operator adds an operator account
    When Pat adds an operator account with the email address lee@shopworks.co.uk
    Then ShopWorks shall let lee@shopworks.co.uk sign in as the platform operator

  @AC-230-2
  Scenario: TS-230-2-1 Operator removes another operator account
    Given the operator accounts Pat and Lee
    When Pat removes Lee
    Then ShopWorks shall remove Lee's operator account
    And ShopWorks shall end Lee's sessions

  @AC-230-3
  Scenario: TS-230-3-1 Last operator account not removed
    Given Pat's is the only operator account
    When someone tries to remove it
    Then ShopWorks shall refuse

  @AC-231-1
  Scenario: TS-231-1-1 Staff sign-in shows the staff account
    Given mark@kwik.co.uk is a contact of a client account and the email address of Mark's staff account
    When Mark signs in as staff with mark@kwik.co.uk
    Then ShopWorks shall show the staff account only

  @AC-231-2
  Scenario: TS-231-2-1 Client sign-in shows the client account
    Given mark@kwik.co.uk is a contact of a client account and the email address of Mark's staff account
    When Mark signs in as a client with mark@kwik.co.uk
    Then ShopWorks shall show the client account only
