# feature: escalation
# requirements: REQ-145, REQ-146, REQ-147, REQ-148, REQ-149, REQ-150, REQ-151, REQ-152, REQ-153, REQ-154

Feature: Escalation

  Background:
    Given "Billing Team" has the team lead "Ann Lee" and the team member "Raj Patel"
    And "Mia Berg" and "Karl Wendt" are managers
    And the escalation threshold is 80%

  @AC-145-1
  Scenario: TS-145-1-1 Administrator sets the threshold
    Given an administrator is signed in
    When the administrator sets the escalation threshold to 70%
    Then the Helpdesk shall save the escalation threshold

  @AC-145-2
  Scenario: TS-145-2-1 Manager cannot set the threshold
    Given "Mia Berg" holds only the manager role
    When "Mia Berg" tries to change the escalation threshold
    Then the Helpdesk shall not change it

  @AC-146-1
  Scenario: TS-146-1-1 Lowest threshold
    Given an administrator is signed in
    When the administrator sets the escalation threshold to 50%
    Then the Helpdesk shall save it

  @AC-146-1
  Scenario: TS-146-1-2 Highest threshold
    Given an administrator is signed in
    When the administrator sets the escalation threshold to 99%
    Then the Helpdesk shall save it

  @AC-146-2
  Scenario: TS-146-2-1 Threshold too low
    Given an administrator is signed in
    When the administrator sets the escalation threshold to 49%
    Then the Helpdesk shall not save it

  @AC-146-2
  Scenario: TS-146-2-2 Threshold too high
    Given an administrator is signed in
    When the administrator sets the escalation threshold to 100%
    Then the Helpdesk shall not save it

  @AC-146-3
  Scenario: TS-146-3-1 Fractional threshold
    Given an administrator is signed in
    When the administrator sets the escalation threshold to 80.5%
    Then the Helpdesk shall not save it

  @AC-147-1
  Scenario: TS-147-1-1 Initial threshold
    Given no administrator has set the escalation threshold
    When the Helpdesk checks the clocks of a ticket
    Then the Helpdesk shall use an escalation threshold of 80%

  @AC-148-1
  Scenario: TS-148-1-1 Clock reaches the threshold
    Given T-4001 has a resolution target of 480 business minutes
    When its resolution clock reaches 6 business hours 24 minutes
    Then the resolution target of T-4001 shall be an escalated target

  @AC-148-2
  Scenario: TS-148-2-1 Clock just below the threshold
    Given T-4002 has a resolution target of 480 business minutes
    When its resolution clock stands at 6 business hours 23 minutes
    Then the resolution target of T-4002 shall not be an escalated target

  @AC-148-3
  Scenario: TS-148-3-1 Priority change jumps past the threshold
    Given T-4003 with the priority Normal has a resolution target of 960 business minutes and its resolution clock at 7 business hours 12 minutes
    When the assignee changes the priority of T-4003 to High, whose resolution target is 480 business minutes
    Then the resolution target of T-4003 shall be an escalated target at once

  @AC-148-4
  Scenario: TS-148-4-1 Met target not escalated
    Given the first-response target of T-4004 is a met target
    When the clocks of T-4004 keep running
    Then the first-response target of T-4004 shall not be an escalated target

  @AC-148-5
  Scenario: TS-148-5-1 Uncovered ticket not escalated
    Given T-4005 is an accepted uncovered ticket
    When any amount of business time passes
    Then T-4005 shall not be an escalated ticket

  @AC-148-6
  Scenario: TS-148-6-1 Threshold between two minutes reached
    Given T-4021 with the priority Critical has a first-response target of 17 business minutes and no first response
    When its first-response clock reaches 14 business minutes
    Then the first-response target of T-4021 shall be an escalated target

  @AC-148-7
  Scenario: TS-148-7-1 Threshold between two minutes not yet reached
    Given T-4022 with the priority Critical has a first-response target of 17 business minutes and no first response
    When its first-response clock stands at 13 business minutes
    Then the first-response target of T-4022 shall not be an escalated target

  @AC-149-1
  Scenario: TS-149-1-1 Assignee and team lead told
    Given "Raj Patel" is the assignee of T-4006 in the team queue of "Billing Team"
    When the resolution target of T-4006 becomes an escalated target
    Then the Helpdesk shall send "Raj Patel" and "Ann Lee" each a staff notice naming T-4006 and its resolution target

  @AC-149-2
  Scenario: TS-149-2-1 Unassigned ticket
    Given T-4007 is an unassigned ticket in the team queue of "Billing Team"
    When the first-response target of T-4007 becomes an escalated target
    Then the Helpdesk shall send the staff notice only to "Ann Lee"

  @AC-149-3
  Scenario: TS-149-3-1 Team lead who is the assignee
    Given "Ann Lee" is the assignee of T-4008 in the team queue of "Billing Team"
    When the resolution target of T-4008 becomes an escalated target
    Then the Helpdesk shall send "Ann Lee" exactly one staff notice about it

  @AC-150-1
  Scenario: TS-150-1-1 Escalated ticket marked
    Given the resolution target of T-4009 is an escalated target
    When "Ann Lee" opens the team queue of "Billing Team" and then T-4009
    Then the Helpdesk shall mark T-4009 as escalated, naming the resolution target, in both places

  @AC-150-2
  Scenario: TS-150-2-1 Ticket without escalation not marked
    Given T-4010 has no escalated target
    When "Ann Lee" opens the team queue of "Billing Team"
    Then the Helpdesk shall not mark T-4010 as escalated

  @AC-151-1
  Scenario: TS-151-1-1 Escalation ends with the first response
    Given the first-response target of T-4011 is an escalated target
    When the assignee adds the first agent reply in time
    Then the first-response target of T-4011 shall no longer be an escalated target

  @AC-151-2
  Scenario: TS-151-2-1 Lower priority ends the escalation
    Given T-4012 with the priority High has a resolution target of 480 business minutes, its resolution clock at 7 business hours, and the resolution target is an escalated target
    When the assignee changes the priority of T-4012 to Low, whose resolution target is 840 business minutes
    Then the resolution target of T-4012 shall no longer be an escalated target

  @AC-151-3
  Scenario: TS-151-3-1 Breached target stays marked
    Given the resolution target of T-4013 is an escalated target
    When the resolution target of T-4013 becomes a breached target
    Then the resolution target of T-4013 shall still be an escalated target

  @AC-152-1
  Scenario: TS-152-1-1 Lower threshold escalates at once
    Given the resolution clock of T-4014 has used 75% of its target
    When an administrator lowers the escalation threshold to 70%
    Then the resolution target of T-4014 shall be an escalated target

  @AC-152-2
  Scenario: TS-152-2-1 Higher threshold keeps the mark
    Given the resolution target of T-4015 is an escalated target at 85%
    When an administrator raises the escalation threshold to 90%
    Then the resolution target of T-4015 shall still be an escalated target

  @AC-153-1
  Scenario: TS-153-1-1 Everyone told of a breach
    Given "Raj Patel" is the assignee of T-4016 in the team queue of "Billing Team"
    When the resolution target of T-4016 becomes a breached target
    Then the Helpdesk shall send "Mia Berg", "Karl Wendt", "Raj Patel" and "Ann Lee" each a staff notice naming T-4016 and its resolution target

  @AC-153-2
  Scenario: TS-153-2-1 Managers not told of an escalation
    Given "Raj Patel" is the assignee of T-4017
    When the resolution target of T-4017 becomes an escalated target
    Then the Helpdesk shall not send "Mia Berg" or "Karl Wendt" a staff notice

  @AC-153-3
  Scenario: TS-153-3-1 Manager who is the team lead
    Given "Ann Lee" also holds the manager role
    And T-4018 is in the team queue of "Billing Team"
    When the first-response target of T-4018 becomes a breached target
    Then the Helpdesk shall send "Ann Lee" exactly one staff notice about it

  @AC-154-1
  Scenario: TS-154-1-1 Escalation recorded
    Given T-4019 is In progress
    When its resolution target becomes an escalated target on Tuesday 2 March 2027 at 14:24
    Then the ticket history of T-4019 shall record the escalation on Tuesday 2 March 2027 at 14:24

  @AC-154-2
  Scenario: TS-154-2-1 End of escalation recorded
    Given the first-response target of T-4020 is an escalated target
    When the first-response target of T-4020 becomes a met target
    Then the ticket history of T-4020 shall record the end of the escalation
