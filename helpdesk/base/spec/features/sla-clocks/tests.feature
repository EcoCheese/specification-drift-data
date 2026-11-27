# feature: sla-clocks
# requirements: REQ-129, REQ-130, REQ-131, REQ-132, REQ-133, REQ-134, REQ-135, REQ-136, REQ-137, REQ-138, REQ-139, REQ-140, REQ-141, REQ-142, REQ-143, REQ-144

Feature: SLA clocks

  Background:
    Given the business calendar "Berlin Office" has the time zone Europe/Berlin and a working period from 09:00 to 18:00 on Monday to Friday
    And the contract "Acme Gold" of "Acme Logistics" covers "Ledger" and "Payroll" with "Berlin Office"
    And "Acme Gold" sets for Critical a first-response target of 30 and a resolution target of 240 business minutes
    And "Acme Gold" sets for High a first-response target of 120 and a resolution target of 480 business minutes
    And "Acme Gold" sets for Normal a first-response target of 240 and a resolution target of 960 business minutes
    And all times below are Europe/Berlin and 1 March 2027 is a Monday

  @AC-129-1
  Scenario: TS-129-1-1 Hours within one working day
    Given T-3001 for "Ledger" has the receipt time Monday 1 March 2027 at 10:00
    When it is Monday 1 March 2027 at 13:00
    Then the running clocks of T-3001 shall stand at 3 business hours

  @AC-129-2
  Scenario: TS-129-2-1 Hours over a weekend
    Given T-3002 for "Ledger" has the receipt time Friday 5 March 2027 at 17:00
    When it is Monday 8 March 2027 at 09:00
    Then the running clocks of T-3002 shall stand at 1 business hour
    And no time on Saturday or Sunday shall have been counted

  @AC-129-3
  Scenario: TS-129-3-1 Receipt outside business hours
    Given T-3003 for "Ledger" has the receipt time Saturday 6 March 2027 at 11:00
    When it is Monday 8 March 2027 at 09:30
    Then the running clocks of T-3003 shall stand at 30 minutes

  @AC-130-1
  Scenario: TS-130-1-1 First-response clock runs while waiting
    Given T-3004 has no first response and its first-response clock is at 1 business hour
    When T-3004 becomes Waiting for customer and 30 business minutes pass
    Then the first-response clock of T-3004 shall stand at 1 business hour 30 minutes

  @AC-130-2
  Scenario: TS-130-2-1 First response stops the clock
    Given T-3005 has no first response
    When the assignee adds the first agent reply to T-3005
    Then the first-response clock of T-3005 shall stop for good

  @AC-130-3
  Scenario: TS-130-3-1 Resolution pauses the first-response clock
    Given T-3006 has no first response and its first-response clock is at 1 business hour
    When the requester marks T-3006 as resolved
    Then the first-response clock of T-3006 shall be a paused clock at 1 business hour

  @AC-130-4
  Scenario: TS-130-4-1 Reopening resumes the first-response clock
    Given T-3006 is Resolved without a first response and its first-response clock is paused at 1 business hour
    When the requester reopens T-3006 and 30 business minutes pass
    Then the first-response clock of T-3006 shall stand at 1 business hour 30 minutes

  @AC-131-1
  Scenario: TS-131-1-1 Waiting pauses the resolution clock
    Given the resolution clock of T-3007 is at 5 business hours
    When T-3007 becomes Waiting for customer and 3 business hours pass
    Then the resolution clock of T-3007 shall be a paused clock at 5 business hours

  @AC-131-2
  Scenario: TS-131-2-1 Customer reply resumes the resolution clock
    Given T-3007 is Waiting for customer with its resolution clock paused at 5 business hours
    When a customer reply is added to T-3007 and 1 business hour passes
    Then the resolution clock of T-3007 shall stand at 6 business hours

  @AC-131-3
  Scenario: TS-131-3-1 Reopening resumes the resolution clock
    Given T-3008 became Resolved with its resolution clock at 6 business hours
    When the requester reopens T-3008
    Then the resolution clock of T-3008 shall run again from 6 business hours

  @AC-131-4
  Scenario: TS-131-4-1 No resolution time while resolved
    Given T-3008 became Resolved with its resolution clock at 6 business hours
    When 4 business hours pass
    Then the resolution clock of T-3008 shall still stand at 6 business hours

  @AC-132-1
  Scenario: TS-132-1-1 Deadline of a running clock
    Given T-3009 with the priority High has used 6 business hours of its resolution target
    When a team member opens T-3009 on Tuesday 2 March 2027 at 15:00
    Then the Helpdesk shall show the resolution deadline Tuesday 2 March 2027 at 17:00

  @AC-132-2
  Scenario: TS-132-2-1 Business hours left on a paused clock
    Given T-3010 with the priority High is Waiting for customer with its resolution clock paused at 6 business hours
    When a team member opens T-3010
    Then the Helpdesk shall show 2 business hours left to the resolution target
    And the Helpdesk shall not show a resolution deadline

  @AC-132-3
  Scenario: TS-132-3-1 No first-response deadline after the first response
    Given T-3011 has a first response
    When a team member opens T-3011
    Then the Helpdesk shall not show a first-response deadline

  @AC-133-1
  Scenario: TS-133-1-1 First response exactly at the target
    Given T-3012 with the priority Critical has its first-response clock at exactly 30 business minutes
    When the assignee adds the first agent reply to T-3012
    Then the first-response target of T-3012 shall be a met target

  @AC-133-2
  Scenario: TS-133-2-1 First response after a breach
    Given the first-response target of T-3013 is a breached target
    When the assignee adds the first agent reply to T-3013
    Then the first-response target of T-3013 shall not be a met target

  @AC-134-1
  Scenario: TS-134-1-1 First-response target breached
    Given T-3014 with the priority Critical has no first response
    When its first-response clock reaches 31 business minutes
    Then the first-response target of T-3014 shall be a breached target

  @AC-134-2
  Scenario: TS-134-2-1 Resolution target breached
    Given T-3015 with the priority High is In progress with its resolution clock at 8 business hours
    When 1 more business minute passes
    Then the resolution target of T-3015 shall be a breached target

  @AC-134-3
  Scenario: TS-134-3-1 Clock exactly at the target
    Given T-3016 with the priority High is In progress
    When its resolution clock stands at exactly 8 business hours
    Then the resolution target of T-3016 shall not be a breached target

  @AC-135-1
  Scenario: TS-135-1-1 Staff resolution in time
    Given T-3017 was resolved by its assignee with its resolution clock at 7 of 8 business hours
    When T-3017 is closed at the end of its reopen period
    Then the resolution target of T-3017 shall be a met target

  @AC-135-2
  Scenario: TS-135-2-1 Customer resolution in time
    Given the requester marked T-3018 as resolved with its resolution clock at 3 of 8 business hours
    When T-3018 is closed
    Then the resolution target of T-3018 shall be a met target

  @AC-135-3
  Scenario: TS-135-3-1 Closed after the waiting period
    Given T-3019 is Waiting for customer and its resolution target is not a breached target
    When T-3019 is closed at the end of its waiting period
    Then the resolution target of T-3019 shall be a met target

  @AC-135-4
  Scenario: TS-135-4-1 Reopened and late
    Given T-3020 was resolved with its resolution clock at 7 of 8 business hours
    And the requester reopened T-3020
    When the resolution clock of T-3020 passes 8 business hours before it is resolved again
    Then the resolution target of T-3020 shall not be a met target

  @AC-136-1
  Scenario: TS-136-1-1 Ticket of a deactivated customer
    Given T-3021 of "Acme Logistics" is In progress and neither of its targets has an outcome
    When an administrator deactivates "Acme Logistics" and T-3021 is closed
    Then both targets of T-3021 shall be excluded targets

  @AC-136-2
  Scenario: TS-136-2-1 Resolved by the customer before any first response
    Given the requester marked T-3022 as resolved before any first response
    And the first-response target of T-3022 is not a breached target
    When T-3022 is closed
    Then the first-response target of T-3022 shall be an excluded target

  @AC-136-3
  Scenario: TS-136-3-1 Breach is not excluded
    Given the first-response target of T-3023 is a breached target
    When T-3023 is closed
    Then the first-response target of T-3023 shall not be an excluded target

  @AC-137-1
  Scenario: TS-137-1-1 Breach survives a lower priority
    Given the resolution target of T-3024 with the priority High is a breached target
    When the assignee changes the priority of T-3024 to Low with a reason
    Then the resolution target of T-3024 shall still be a breached target

  @AC-137-2
  Scenario: TS-137-2-1 Met target survives a product change
    Given the first-response target of T-3025 is a met target
    When the product of T-3025 is changed so that T-3025 becomes an uncovered ticket
    Then the first-response target of T-3025 shall still be a met target

  @AC-138-1
  Scenario: TS-138-1-1 Higher priority shortens the time left
    Given T-3026 with the priority Normal has its resolution clock at 5 business hours
    When the assignee changes the priority of T-3026 to High with a reason
    Then the Helpdesk shall show 3 business hours left to the resolution target of T-3026

  @AC-138-2
  Scenario: TS-138-2-1 Higher priority breaches at once
    Given T-3027 with the priority Normal has its resolution clock at 10 business hours
    When the assignee changes the priority of T-3027 to High with a reason
    Then the resolution target of T-3027 shall be a breached target at once

  @AC-138-3
  Scenario: TS-138-3-1 Clocks not reset
    Given T-3026 with the priority Normal has its resolution clock at 5 business hours
    When the assignee changes the priority of T-3026 to High with a reason
    Then the resolution clock of T-3026 shall still stand at 5 business hours

  @AC-139-1
  Scenario: TS-139-1-1 Time in the triage queue counts
    Given T-3028 of "Acme Logistics" has the receipt time Monday 1 March 2027 at 09:00 and is in the triage queue
    When a team lead sets the product of T-3028 to "Ledger" on Monday 1 March 2027 at 12:00
    Then the clocks of T-3028 shall stand at 3 business hours

  @AC-139-2
  Scenario: TS-139-2-1 Product under a round-the-clock contract
    Given the contract "Acme Ops" of "Acme Logistics" covers "Scheduler" with the round-the-clock business calendar "Always On"
    And T-3029 for "Ledger" has the receipt time Friday 5 March 2027 at 17:00
    When the assignee changes the product of T-3029 to "Scheduler" with a reason on Saturday 6 March 2027 at 01:00
    Then the clocks of T-3029 shall stand at 8 business hours

  @AC-139-3
  Scenario: TS-139-3-1 Breach survives a product change
    Given the first-response target of T-3030 is a breached target
    When the assignee changes the product of T-3030 to "Payroll" with a reason
    Then the first-response target of T-3030 shall still be a breached target

  @AC-140-1
  Scenario: TS-140-1-1 No deadline in the triage queue
    Given T-3031 is in the triage queue
    When a team lead opens T-3031
    Then the Helpdesk shall not show a deadline for T-3031

  @AC-140-2
  Scenario: TS-140-2-1 Accepted uncovered ticket has no clocks
    Given T-3032 is an uncovered ticket
    When its team lead accepts T-3032
    Then T-3032 shall have no clocks and no deadlines

  @AC-140-3
  Scenario: TS-140-3-1 Ticket becomes uncovered
    Given T-3033 has a covering contract and shows a resolution deadline
    When the product of T-3033 is changed so that T-3033 becomes an uncovered ticket
    Then the Helpdesk shall no longer show deadlines for T-3033

  @AC-141-1
  Scenario: TS-141-1-1 Future holiday applies
    Given T-3034 keeps "Berlin Office" and is In progress on Monday 1 March 2027
    When an administrator adds Friday 5 March 2027 as a holiday of "Berlin Office"
    Then the clocks of T-3034 shall not count Friday 5 March 2027

  @AC-141-2
  Scenario: TS-141-2-1 Past hours stay counted
    Given the clocks of T-3035 counted 9 business hours on Monday 1 March 2027
    When an administrator adds Monday 1 March 2027 as a holiday of "Berlin Office" on Wednesday 3 March 2027
    Then the clocks of T-3035 shall keep the 9 business hours counted on Monday 1 March 2027

  @AC-142-1
  Scenario: TS-142-1-1 Product line moved
    Given the open ticket T-3036 for "Ledger" shows a resolution deadline of Tuesday 2 March 2027 at 12:00
    When an administrator moves the product line of "Ledger" to another team
    Then T-3036 shall still show the resolution deadline Tuesday 2 March 2027 at 12:00

  @AC-142-2
  Scenario: TS-142-2-1 Reassignment
    Given the resolution clock of T-3037 is at 4 business hours
    When the team lead reassigns T-3037
    Then the resolution clock of T-3037 shall still stand at 4 business hours

  @AC-143-1
  Scenario: TS-143-1-1 Breach shown on the ticket
    Given T-3038 has no first response
    When its first-response target becomes a breached target
    Then the Helpdesk shall show the first-response target of T-3038 as breached

  @AC-143-2
  Scenario: TS-143-2-1 No outcome shown too early
    Given T-3039 is In progress and its resolution target has no outcome
    When a team member opens T-3039
    Then the Helpdesk shall not show its resolution target as met, breached or excluded

  @AC-144-1
  Scenario: TS-144-1-1 Breach recorded
    Given T-3040 is In progress
    When its resolution target becomes a breached target on Tuesday 2 March 2027 at 14:01
    Then the ticket history of T-3040 shall record the breach on Tuesday 2 March 2027 at 14:01

  @AC-144-2
  Scenario: TS-144-2-1 Target change recorded
    Given T-3041 has the priority Normal
    When the assignee changes the priority of T-3041 to High with a reason
    Then the ticket history of T-3041 shall record the earlier targets of 240 and 960 and the new targets of 120 and 480 business minutes
