# feature: extra-work
# requirements: REQ-138, REQ-139, REQ-140, REQ-141, REQ-142, REQ-143, REQ-144, REQ-145, REQ-146, REQ-147, REQ-148, REQ-149, REQ-150, REQ-151, REQ-152, REQ-153, REQ-154

Feature: Extra work

  Background:
    Given a shop "Kwik Garage" with the manager "Mark" and the mechanics "Max" and "Mia"
    And the client "Anna" with a confirmed booking at "Kwik Garage" whose mechanic is Max

  @AC-138-1
  Scenario: TS-138-1-1 Mechanic reports extra work
    Given Anna's booking has the job status in progress
    When Max reports extra work with the description "Rear brake pads at 2 mm"
    Then ShopWorks shall record it as reported extra work

  @AC-138-2
  Scenario: TS-138-2-1 Manager reports extra work while waiting for parts
    Given Anna's booking has the job status waiting for parts
    When Mark reports extra work with the description "Wiper blades split"
    Then ShopWorks shall record it as reported extra work

  @AC-138-3
  Scenario Outline: TS-138-3-1 Extra work outside the work
    Given Anna's booking <state>
    When Max tries to report extra work
    Then ShopWorks shall refuse

    Examples:
      | state                                  |
      | has the job status arrived             |
      | has the job status ready for pickup    |
      | has no job status                      |

  @AC-138-4
  Scenario: TS-138-4-1 Description at the limit
    Given Anna's booking has the job status in progress
    When Max reports extra work with a description of 500 characters
    Then ShopWorks shall record the extra work

  @AC-138-5
  Scenario Outline: TS-138-5-1 Description outside the limits
    Given Anna's booking has the job status in progress
    When Max reports extra work with <description>
    Then ShopWorks shall refuse it
    And ShopWorks shall say that the description must be from 1 to 500 characters

    Examples:
      | description                    |
      | an empty description           |
      | a description of 501 characters |

  @AC-138-6
  Scenario: TS-138-6-1 Another mechanic cannot report extra work
    Given Anna's booking has the job status in progress
    When Mia tries to report extra work on it
    Then ShopWorks shall refuse

  @AC-139-1
  Scenario: TS-139-1-1 Third photo at the size limit
    Given a report of extra work with 2 photos
    When Max adds a JPEG photo of 5,242,880 bytes
    Then ShopWorks shall add the photo

  @AC-139-2
  Scenario: TS-139-2-1 Fourth photo
    Given a report of extra work with 3 photos
    When Max adds a photo
    Then ShopWorks shall refuse it
    And ShopWorks shall say that the limit is 3 photos

  @AC-139-3
  Scenario Outline: TS-139-3-1 Photo of the wrong format or size
    Given a report of extra work with 1 photo
    When Max adds <file>
    Then ShopWorks shall refuse it

    Examples:
      | file                          |
      | the file "pads.heic"          |
      | a PNG photo of 5,242,881 bytes |

  @AC-140-1
  Scenario: TS-140-1-1 Manager prices and sends extra work
    Given reported extra work "Rear brake pads at 2 mm" with 1 photo
    When Mark gives it the price £85.00 and sends it
    Then it shall be pending extra work
    And ShopWorks shall show Anna the description, the photo and the price £85.00 including VAT

  @AC-140-2
  Scenario: TS-140-2-1 Manager edits the description before sending
    Given reported extra work "Rear brake pads at 2 mm"
    When Mark changes the description to "Replace rear brake pads (2 mm left)" and sends it at £85.00
    Then ShopWorks shall show Anna the description "Replace rear brake pads (2 mm left)"

  @AC-140-3
  Scenario: TS-140-3-1 Reported extra work not yet shown
    Given reported extra work that has not been sent
    When Anna opens the booking
    Then ShopWorks shall not show the extra work

  @AC-140-4
  Scenario: TS-140-4-1 Mechanic cannot price or send
    Given reported extra work
    When Max tries to give it a price and send it
    Then ShopWorks shall refuse

  @AC-141-1
  Scenario Outline: TS-141-1-1 Extra-work price at the limits
    When Mark gives reported extra work the price <price>
    Then ShopWorks shall accept the price

    Examples:
      | price      |
      | £0.01      |
      | £50,000.00 |

  @AC-141-2
  Scenario Outline: TS-141-2-1 Extra-work price outside the limits
    When Mark gives reported extra work the price <price>
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be from £0.01 to £50,000.00

    Examples:
      | price      |
      | £0.00      |
      | £50,000.01 |

  @AC-141-3
  Scenario: TS-141-3-1 Extra-work price not in whole pence
    When Mark gives reported extra work the price £85.005
    Then ShopWorks shall refuse it
    And ShopWorks shall say that it must be in whole pence

  @AC-142-1
  Scenario: TS-142-1-1 Sent price cannot be changed
    Given pending extra work at £85.00
    When Mark tries to change its price to £75.00
    Then ShopWorks shall refuse
    And ShopWorks shall say that it can be withdrawn and sent again as new extra work

  @AC-143-1
  Scenario: TS-143-1-1 Job status unchanged by extra work
    Given Anna's booking has the job status in progress
    When Mark sends extra work at £85.00
    Then the booking shall keep the job status in progress

  @AC-143-2
  Scenario: TS-143-2-1 Two pieces of extra work answered separately
    Given Anna's booking has the pending extra work "Rear brake pads" and "Wiper blades"
    When Anna approves "Rear brake pads" and declines "Wiper blades"
    Then "Rear brake pads" shall be approved extra work
    And "Wiper blades" shall be declined extra work

  @AC-144-1
  Scenario: TS-144-1-1 Client approves extra work
    Given the pending extra work "Rear brake pads" at £85.00
    When Anna approves it at 11:00
    Then it shall be approved extra work
    And ShopWorks shall record the approval at 11:00

  @AC-144-2
  Scenario: TS-144-2-1 Client declines extra work
    Given the pending extra work "Wiper blades" at £20.00
    When Anna declines it at 11:05
    Then it shall be declined extra work
    And ShopWorks shall record the decline at 11:05

  @AC-145-1
  Scenario: TS-145-1-1 Manager records an approval given by phone
    Given the pending extra work "Rear brake pads"
    When Mark records at 11:20 that Anna approved it by phone
    Then it shall be approved extra work
    And ShopWorks shall record the answer as given by phone, recorded by Mark at 11:20

  @AC-145-2
  Scenario: TS-145-2-1 Mechanic cannot record a phone answer
    Given the pending extra work "Rear brake pads"
    When Max tries to record that Anna approved it by phone
    Then ShopWorks shall refuse

  @AC-146-1
  Scenario: TS-146-1-1 Manager withdraws pending extra work
    Given the pending extra work "Wiper blades"
    When Mark withdraws it
    Then it shall be withdrawn extra work
    And ShopWorks shall show Anna that it was withdrawn

  @AC-146-2
  Scenario: TS-146-2-1 Manager withdraws approved extra work not started
    Given the approved extra work "Rear brake pads" has not been started
    When Mark withdraws it
    Then it shall be withdrawn extra work

  @AC-146-3
  Scenario: TS-146-3-1 Started extra work cannot be withdrawn
    Given the approved extra work "Rear brake pads" has been started
    When Mark tries to withdraw it
    Then ShopWorks shall refuse

  @AC-147-1
  Scenario: TS-147-1-1 Mechanic records the start of extra work
    Given the approved extra work "Rear brake pads"
    When Max records at 13:10 that it has been started
    Then ShopWorks shall record "Rear brake pads" as started at 13:10

  @AC-147-2
  Scenario Outline: TS-147-2-1 Start of extra work that is not approved
    Given the <state> extra work "Wiper blades"
    When Max tries to record that it has been started
    Then ShopWorks shall refuse

    Examples:
      | state     |
      | pending   |
      | declined  |
      | withdrawn |

  @AC-148-1
  Scenario: TS-148-1-1 Client withdraws an approval before the start
    Given the approved extra work "Rear brake pads" has not been started
    When Anna changes it to declined at 12:00
    Then it shall be declined extra work
    And ShopWorks shall record the change at 12:00

  @AC-148-2
  Scenario: TS-148-2-1 Client cannot withdraw an approval after the start
    Given the approved extra work "Rear brake pads" has been started
    Then ShopWorks shall not let Anna change it to declined

  @AC-149-1
  Scenario: TS-149-1-1 Client approves after a decline
    Given Anna's booking is waiting for parts
    And the declined extra work "Wiper blades"
    When Anna changes it to approved at 14:00
    Then it shall be approved extra work
    And ShopWorks shall record the change at 14:00

  @AC-149-2
  Scenario: TS-149-2-1 Too late to approve after a decline
    Given Anna's booking has the job status ready for pickup
    And the declined extra work "Wiper blades"
    Then ShopWorks shall not let Anna change it to approved

  @AC-149-3
  Scenario: TS-149-3-1 Withdrawn extra work cannot be approved
    Given the withdrawn extra work "Wiper blades"
    Then ShopWorks shall not let Anna approve it

  @AC-150-1
  Scenario: TS-150-1-1 Only approved extra work is charged
    Given Anna's booking has the approved extra work "Rear brake pads" at £85.00
    And the declined extra work "Wiper blades" at £40.00
    Then what Anna pays for the booking shall include £85.00
    And it shall not include £40.00

  @AC-150-2
  Scenario: TS-150-2-1 Withdrawn extra work is not charged
    Given Anna's booking has the withdrawn extra work "Wiper blades" at £20.00
    Then what Anna pays for the booking shall not include £20.00

  @AC-151-1
  Scenario: TS-151-1-1 Client sees all extra work
    Given Anna's booking has the approved extra work "Rear brake pads" and the declined extra work "Wiper blades"
    When Anna opens the booking
    Then ShopWorks shall show both with their descriptions, photos, prices, states and answer times

  @AC-152-1
  Scenario: TS-152-1-1 Managers see every answer and channel
    Given Anna approved the extra work "Rear brake pads" in ShopWorks at 11:00
    And Mark recorded at 11:30 that Anna changed it to declined by phone
    When Mark opens the booking
    Then ShopWorks shall show the approval at 11:00 in ShopWorks
    And ShopWorks shall show the decline at 11:30 by phone, recorded by Mark

  @AC-153-1
  Scenario: TS-153-1-1 Mechanic sees states but not prices
    Given Anna's booking has the approved extra work "Rear brake pads" at £85.00 and the declined extra work "Wiper blades" at £20.00
    When Max opens the booking
    Then ShopWorks shall show both pieces of extra work with their states
    And ShopWorks shall not show £85.00 or £20.00

  @AC-154-1
  Scenario: TS-154-1-1 Another client cannot answer
    Given the pending extra work "Rear brake pads" on Anna's booking
    When Ben, signed in to the client account of Ben, tries to approve it
    Then ShopWorks shall refuse
