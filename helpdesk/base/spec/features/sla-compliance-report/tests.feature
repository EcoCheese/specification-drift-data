# feature: sla-compliance-report
# requirements: REQ-176, REQ-177, REQ-178, REQ-179, REQ-180, REQ-181, REQ-182, REQ-183, REQ-184, REQ-185, REQ-186, REQ-187, REQ-188

Feature: SLA compliance report

  Background:
    Given "Mia Berg" is a manager
    And the contract "Acme Gold" keeps the business calendar "Berlin Office" in the time zone Europe/Berlin
    And the current month is November 2026

  @AC-176-1
  Scenario: TS-176-1-1 Manager opens the report
    Given "Mia Berg" is signed in
    When "Mia Berg" opens the compliance report
    Then the Helpdesk shall show it

  @AC-176-2
  Scenario: TS-176-2-1 Agent cannot open the report
    Given "Raj Patel" holds only the agent role
    When "Raj Patel" tries to open the compliance report
    Then the Helpdesk shall not show it

  @AC-176-2
  Scenario: TS-176-2-2 Administrator cannot open the report
    Given a staff user holds only the administrator role
    When the staff user tries to open the compliance report
    Then the Helpdesk shall not show it

  @AC-176-3
  Scenario: TS-176-3-1 Customer user cannot open the report
    Given "Eva Stone" is a support contact signed in to the portal
    When "Eva Stone" tries to open the compliance report
    Then the Helpdesk shall not show it

  @AC-177-1
  Scenario: TS-177-1-1 Figures of one priority
    Given "Acme Gold" has 9 met and 1 breached first-response targets of High in March 2026
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then the Helpdesk shall show 9 met, 1 breached and 90.0% for first response of High

  @AC-177-2
  Scenario: TS-177-2-1 Figures of all priorities
    Given "Acme Gold" has in March 2026 9 met and 1 breached first-response targets of High and 30 met and 0 breached of Normal
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then the Helpdesk shall show 39 met, 1 breached and 97.5% for first response of all priorities

  @AC-177-3
  Scenario: TS-177-3-1 Two targets of one ticket counted apart
    Given T-6001 of "Acme Gold" has a met first-response target and a breached resolution target in March 2026
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then T-6001 shall count as met only among first-response figures
    And T-6001 shall count as breached only among resolution figures

  @AC-178-1
  Scenario: TS-178-1-1 Two of three met
    Given "Acme Gold" has 2 met and 1 breached resolution targets of Normal in March 2026
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then the Helpdesk shall show 66.7% for resolution of Normal

  @AC-178-2
  Scenario: TS-178-2-1 Rounding near 100%
    Given "Acme Gold" has 199 met and 1 breached resolution targets of Low in March 2026
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then the Helpdesk shall show 99.5% for resolution of Low

  @AC-179-1
  Scenario: TS-179-1-1 Breach late on the last day
    Given the resolution target of T-6002 of "Acme Gold" became a breached target on 31 March 2026 at 23:30 Europe/Berlin
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then the breach of T-6002 shall be counted in March 2026

  @AC-179-2
  Scenario: TS-179-2-1 Met just after midnight
    Given the resolution target of T-6003 of "Acme Gold" became a met target on 1 April 2026 at 00:10 Europe/Berlin
    When "Mia Berg" opens the reports of "Acme Gold" for March and April 2026
    Then the met target of T-6003 shall be counted in April 2026
    And it shall not be counted in March 2026

  @AC-180-1
  Scenario: TS-180-1-1 Outcome kept under its priority
    Given the first-response target of T-6004 was met under High
    And the priority of T-6004 was later changed to Normal
    When "Mia Berg" opens the report for the month of that outcome
    Then the met first-response target of T-6004 shall be counted under High

  @AC-180-2
  Scenario: TS-180-2-1 Priority changed before the outcome
    Given the priority of T-6005 was changed from Normal to High
    And the resolution target of T-6005 then became a met target
    When "Mia Berg" opens the report for the month of that outcome
    Then the met resolution target of T-6005 shall be counted under High
    And it shall not be counted under Normal

  @AC-181-1
  Scenario: TS-181-1-1 Excluded target left out
    Given the first-response target of T-6006 of "Acme Gold" is an excluded target
    When "Mia Berg" opens the report of "Acme Gold" for the month T-6006 was closed
    Then the first-response target of T-6006 shall not be counted among met or breached targets

  @AC-181-2
  Scenario: TS-181-2-1 Uncovered ticket left out
    Given the accepted uncovered ticket T-6007 of "Acme Logistics" was closed in March 2026
    When "Mia Berg" opens the reports of all contracts for March 2026
    Then T-6007 shall not be counted in any of them

  @AC-182-1
  Scenario: TS-182-1-1 No tickets of a priority
    Given "Acme Gold" has no met and no breached resolution target of Critical in March 2026
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then the Helpdesk shall show "no tickets" for resolution of Critical

  @AC-182-2
  Scenario: TS-182-2-1 No misleading percentage
    Given "Acme Gold" has no met and no breached resolution target of Critical in March 2026
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then the Helpdesk shall not show 0% or 100% for resolution of Critical

  @AC-183-1
  Scenario: TS-183-1-1 Rating figures
    Given the rating windows of three tickets of "Acme Gold" ended in March 2026 with the scores 5, 4 and 2
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then the Helpdesk shall show 3 ratings, the average score 3.7 and 1 poor rating

  @AC-183-2
  Scenario: TS-183-2-1 Rating counted when its window ends
    Given T-6008 of "Acme Gold" was rated in March 2026 and its rating window ended in April 2026
    When "Mia Berg" opens the reports of "Acme Gold" for March and April 2026
    Then the rating of T-6008 shall be counted in April 2026
    And it shall not be counted in March 2026

  @AC-183-3
  Scenario: TS-183-3-1 No ratings in a month
    Given no rating window of a ticket of "Acme Gold" ended in March 2026
    When "Mia Berg" opens the report of "Acme Gold" for March 2026
    Then the Helpdesk shall show 0 ratings and no average score

  @AC-184-1
  Scenario: TS-184-1-1 Ticket behind a breach
    Given T-6009 is the only breached first-response target of High of "Acme Gold" in March 2026
    When "Mia Berg" selects that figure in the report
    Then the Helpdesk shall show T-6009

  @AC-184-2
  Scenario: TS-184-2-1 Only the tickets of the figure
    Given "Acme Gold" and "Borealis Silver" both have met resolution targets in March and April 2026
    When "Mia Berg" selects the met resolution targets of "Acme Gold" in March 2026
    Then the Helpdesk shall not list tickets of "Borealis Silver" or of April 2026

  @AC-185-1
  Scenario: TS-185-1-1 Month two years ago
    Given "Mia Berg" is signed in
    When "Mia Berg" chooses November 2024 for the compliance report
    Then the Helpdesk shall show the compliance report for November 2024

  @AC-185-2
  Scenario: TS-185-2-1 Current month so far
    Given "Mia Berg" is signed in
    When "Mia Berg" chooses November 2026 for the compliance report
    Then the Helpdesk shall show the compliance report for November 2026 so far

  @AC-186-1
  Scenario: TS-186-1-1 One line per contract
    Given "Acme Gold" and "Borealis Silver" have outcomes in March 2026
    When "Mia Berg" opens the report of all contracts for March 2026
    Then the Helpdesk shall show one line for each with its first-response, resolution and rating figures

  @AC-186-2
  Scenario: TS-186-2-1 Contract without figures left out
    Given "Cobalt Basic" has no outcome and no rating in March 2026
    When "Mia Berg" opens the report of all contracts for March 2026
    Then the Helpdesk shall not show a line for "Cobalt Basic"

  @AC-187-1
  Scenario: TS-187-1-1 CSV with the shown figures
    Given "Mia Berg" is viewing the report of "Acme Gold" for March 2026
    When "Mia Berg" downloads it
    Then the Helpdesk shall give a CSV file with the same figures as shown on screen

  @AC-187-2
  Scenario: TS-187-2-1 CSV of the current month
    Given "Mia Berg" is viewing the report of "Acme Gold" for November 2026
    When "Mia Berg" downloads it
    Then the CSV file shall be marked as a provisional month

  @AC-188-1
  Scenario: TS-188-1-1 Current month marked
    Given "Mia Berg" is signed in
    When "Mia Berg" chooses November 2026 for the compliance report
    Then the Helpdesk shall mark the report as a provisional month

  @AC-188-2
  Scenario: TS-188-2-1 Past month not marked
    Given "Mia Berg" is signed in
    When "Mia Berg" chooses October 2026 for the compliance report
    Then the Helpdesk shall not mark the report as a provisional month
