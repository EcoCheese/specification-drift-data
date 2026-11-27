# feature: support-contracts
# requirements: REQ-039, REQ-040, REQ-041, REQ-042, REQ-043, REQ-044, REQ-045, REQ-046, REQ-047, REQ-048, REQ-049, REQ-050, REQ-051, REQ-052, REQ-053, REQ-054, REQ-055, REQ-056, REQ-057, REQ-058

Feature: Support contracts

  Background:
    Given the business calendar "Berlin Office" has the time zone Europe/Berlin and a working period from 09:00 to 18:00 on Monday to Friday
    And the customer "Acme Logistics" has the contract "Acme Gold" covering the products "Ledger" and "Payroll" from 1 January 2027 to 31 December 2027 with the business calendar "Berlin Office"

  @AC-039-1
  Scenario: TS-039-1-1 The four priorities are offered
    Given a customer user of "Acme Logistics" is raising a ticket in the portal
    When the customer user chooses the priority
    Then the Helpdesk shall offer exactly Critical, High, Normal and Low

  @AC-039-2
  Scenario: TS-039-2-1 Ticket without a priority
    Given a ticket is being saved
    When the ticket has no priority
    Then the Helpdesk shall not save the ticket

  @AC-040-1
  Scenario: TS-040-1-1 Changed description is shown
    Given an administrator has changed the description of Critical to "Production is down and there is no workaround"
    When a customer user chooses the priority of a ticket
    Then the Helpdesk shall show "Production is down and there is no workaround" next to Critical

  @AC-040-2
  Scenario: TS-040-2-1 Agent cannot change a description
    Given a staff user who holds only the agent role is signed in
    When the staff user tries to change the description of Low
    Then the Helpdesk shall not change the description

  @AC-041-1
  Scenario: TS-041-1-1 Contract with two covered products
    Given an administrator is creating a contract for "Acme Logistics"
    When the administrator saves the contract with the covered products "Ledger" and "Payroll"
    Then the Helpdesk shall save the contract

  @AC-041-2
  Scenario: TS-041-2-1 Contract without a customer
    Given an administrator is creating a contract
    When the administrator saves the contract without a customer
    Then the Helpdesk shall not save the contract

  @AC-041-3
  Scenario: TS-041-3-1 Contract without a covered product
    Given an administrator is creating a contract for "Acme Logistics"
    When the administrator saves the contract without a covered product
    Then the Helpdesk shall not save the contract

  @AC-042-1
  Scenario: TS-042-1-1 One-day contract
    Given an administrator is creating a contract
    When the administrator saves the contract with the start date and end date 1 March 2027
    Then the Helpdesk shall save the contract

  @AC-042-2
  Scenario: TS-042-2-1 End date before start date
    Given an administrator is creating a contract
    When the administrator saves the contract with the start date 1 March 2027 and the end date 28 February 2027
    Then the Helpdesk shall not save the contract

  @AC-042-3
  Scenario: TS-042-3-1 Contract without an end date
    Given an administrator is creating a contract
    When the administrator saves the contract with the start date 1 March 2027 and no end date
    Then the Helpdesk shall not save the contract

  @AC-043-1
  Scenario: TS-043-1-1 First minute of the start date
    Given a ticket of "Acme Logistics" for "Ledger" has the receipt time 1 January 2027 00:00 Europe/Berlin
    When the product of the ticket is set
    Then the Helpdesk shall treat "Acme Gold" as an active contract for the ticket

  @AC-043-2
  Scenario: TS-043-2-1 Last minute of the end date
    Given a ticket of "Acme Logistics" for "Ledger" has the receipt time 31 December 2027 23:59 Europe/Berlin
    When the product of the ticket is set
    Then the Helpdesk shall treat "Acme Gold" as an active contract for the ticket

  @AC-043-3
  Scenario: TS-043-3-1 Day after the end date
    Given a ticket of "Acme Logistics" for "Ledger" has the receipt time 1 January 2028 00:00 Europe/Berlin
    When the product of the ticket is set
    Then the Helpdesk shall not treat "Acme Gold" as an active contract for the ticket

  @AC-043-4
  Scenario: TS-043-4-1 Day before the start date
    Given a ticket of "Acme Logistics" for "Ledger" has the receipt time 31 December 2026 23:59 Europe/Berlin
    When the product of the ticket is set
    Then the Helpdesk shall not treat "Acme Gold" as an active contract for the ticket

  @AC-044-1
  Scenario: TS-044-1-1 Renewal starts the next day
    Given "Acme Gold" covers "Ledger" until 31 December 2027
    When an administrator saves a new contract of "Acme Logistics" covering "Ledger" from 1 January 2028
    Then the Helpdesk shall save the new contract

  @AC-044-2
  Scenario: TS-044-2-1 Renewal overlaps by one day
    Given "Acme Gold" covers "Ledger" until 31 December 2027
    When an administrator saves a new contract of "Acme Logistics" covering "Ledger" from 31 December 2027
    Then the Helpdesk shall not save the new contract

  @AC-044-3
  Scenario: TS-044-3-1 Same days, different products
    Given "Acme Gold" covers "Ledger" and "Payroll" in 2027
    When an administrator saves a contract of "Acme Logistics" covering "Reports" in 2027
    Then the Helpdesk shall save the contract

  @AC-044-4
  Scenario: TS-044-4-1 Same product, different customers
    Given "Acme Gold" covers "Ledger" in 2027
    When an administrator saves a contract of "Borealis Bank" covering "Ledger" in 2027
    Then the Helpdesk shall save the contract

  @AC-045-1
  Scenario: TS-045-1-1 All eight targets
    Given an administrator is creating a contract
    When the administrator saves the contract with a first-response target and a resolution target for Critical, High, Normal and Low
    Then the Helpdesk shall save the contract

  @AC-045-2
  Scenario: TS-045-2-1 Missing resolution target
    Given an administrator is creating a contract
    When the administrator saves the contract with all targets except the resolution target for Low
    Then the Helpdesk shall not save the contract

  @AC-046-1
  Scenario: TS-046-1-1 Target of 15 business minutes
    Given an administrator is editing "Acme Gold"
    When the administrator sets the first-response target of Critical to 15 business minutes
    Then the Helpdesk shall accept the target

  @AC-046-2
  Scenario: TS-046-2-1 Target of 14 business minutes
    Given an administrator is editing "Acme Gold"
    When the administrator sets the first-response target of Critical to 14 business minutes
    Then the Helpdesk shall not accept the target

  @AC-046-3
  Scenario: TS-046-3-1 Target of 15.5 business minutes
    Given an administrator is editing "Acme Gold"
    When the administrator sets the first-response target of Critical to 15.5 business minutes
    Then the Helpdesk shall not accept the target

  @AC-046-4
  Scenario: TS-046-4-1 Critical first response within half an hour
    Given an administrator is editing "Acme Gold"
    When the administrator sets the first-response target of Critical to 30 business minutes
    Then the Helpdesk shall accept the target

  @AC-047-1
  Scenario: TS-047-1-1 Equal targets
    Given an administrator is editing "Acme Gold"
    When the administrator sets the first-response target and the resolution target of High both to 240 business minutes
    Then the Helpdesk shall save the contract

  @AC-047-2
  Scenario: TS-047-2-1 Resolution target shorter
    Given an administrator is editing "Acme Gold"
    When the administrator sets the first-response target of High to 240 business minutes and its resolution target to 239 business minutes
    Then the Helpdesk shall not save the contract

  @AC-048-1
  Scenario: TS-048-1-1 Contract with a business calendar
    Given an administrator is creating a contract
    When the administrator saves the contract with the business calendar "Berlin Office"
    Then the Helpdesk shall save the contract

  @AC-048-2
  Scenario: TS-048-2-1 Contract without a business calendar
    Given an administrator is creating a contract
    When the administrator saves the contract without a business calendar
    Then the Helpdesk shall not save the contract

  @AC-048-3
  Scenario: TS-048-3-1 Two contracts share a business calendar
    Given "Acme Gold" names the business calendar "Berlin Office"
    When an administrator saves a contract of "Borealis Bank" with the business calendar "Berlin Office"
    Then the Helpdesk shall save the contract

  @AC-049-1
  Scenario: TS-049-1-1 Office-hours calendar
    Given an administrator is creating the business calendar "Berlin Weekdays"
    When the administrator saves it with the time zone Europe/Berlin, a working period from 09:00 to 18:00 on Monday to Friday and none on Saturday and Sunday
    Then the Helpdesk shall save the business calendar

  @AC-049-2
  Scenario: TS-049-2-1 Round-the-clock calendar
    Given an administrator is creating the business calendar "Always On"
    When the administrator saves it with a working period from 00:00 to 24:00 on every weekday
    Then the Helpdesk shall save the business calendar

  @AC-049-3
  Scenario: TS-049-3-1 Calendar without a time zone
    Given an administrator is creating a business calendar
    When the administrator saves it without a time zone
    Then the Helpdesk shall not save the business calendar

  @AC-049-4
  Scenario: TS-049-4-1 Working period ending before it starts
    Given an administrator is creating a business calendar
    When the administrator saves a working period from 18:00 to 09:00 on Monday
    Then the Helpdesk shall not save the business calendar

  @AC-049-4
  Scenario: TS-049-4-2 Working period of no length
    Given an administrator is creating a business calendar
    When the administrator saves a working period from 09:00 to 09:00 on Monday
    Then the Helpdesk shall not save the business calendar

  @AC-049-5
  Scenario: TS-049-5-1 Second working period on a weekday
    Given "Berlin Office" has a working period from 09:00 to 18:00 on Monday
    When an administrator tries to add a working period from 19:00 to 21:00 on Monday
    Then the Helpdesk shall not save the business calendar

  @AC-050-1
  Scenario: TS-050-1-1 Holiday added
    Given "Berlin Office" has no holidays
    When an administrator adds 25 December 2027 to "Berlin Office"
    Then "Berlin Office" shall list 25 December 2027 as a holiday

  @AC-050-2
  Scenario: TS-050-2-1 Holiday stays in its calendar
    Given the business calendar "London Office" exists
    When an administrator adds 25 December 2027 to "Berlin Office"
    Then "London Office" shall not list 25 December 2027 as a holiday

  @AC-051-1
  Scenario: TS-051-1-1 Business hours on a working day
    Given 1 March 2027 is a Monday and not a holiday of "Berlin Office"
    When the Helpdesk counts the business hours of "Berlin Office" on 1 March 2027
    Then the Helpdesk shall count 9 business hours, from 09:00 to 18:00 Europe/Berlin

  @AC-051-2
  Scenario: TS-051-2-1 No business hours on Saturday
    Given "Berlin Office" has no working period on Saturday
    When the Helpdesk counts the business hours of "Berlin Office" on Saturday 6 March 2027
    Then the Helpdesk shall count no business hours

  @AC-051-3
  Scenario: TS-051-3-1 No business hours on a holiday
    Given 29 March 2027 is a Monday and a holiday of "Berlin Office"
    When the Helpdesk counts the business hours of "Berlin Office" on 29 March 2027
    Then the Helpdesk shall count no business hours

  @AC-051-4
  Scenario: TS-051-4-1 Time before the working period
    Given 1 March 2027 is a Monday and not a holiday of "Berlin Office"
    When the Helpdesk checks whether 08:30 Europe/Berlin on 1 March 2027 is business hours of "Berlin Office"
    Then the Helpdesk shall not count it as business hours

  @AC-052-1
  Scenario: TS-052-1-1 Covering contract found
    Given a ticket of "Acme Logistics" has the receipt time 10 March 2027 10:00 Europe/Berlin
    When the product of the ticket is set to "Ledger"
    Then "Acme Gold" shall be the covering contract of the ticket

  @AC-052-2
  Scenario: TS-052-2-1 Contract starting after the receipt time
    Given "Borealis Bank" has only the contract "Borealis Silver" covering "Ledger" from 11 March 2027
    And a ticket of "Borealis Bank" has the receipt time 10 March 2027 10:00 in the time zone of that contract's business calendar
    When the product of the ticket is set to "Ledger"
    Then "Borealis Silver" shall not be the covering contract of the ticket

  @AC-052-3
  Scenario: TS-052-3-1 Product changed to another contract's product
    Given "Acme Logistics" also has the contract "Acme Reports" covering "Reports" in 2027
    And the open ticket "T-701" of "Acme Logistics" for "Ledger" has the covering contract "Acme Gold"
    When the product of "T-701" is changed to "Reports"
    Then "Acme Reports" shall be the covering contract of "T-701"

  @AC-053-1
  Scenario: TS-053-1-1 New ticket uses the changed target
    Given an administrator has changed the resolution target of High in "Acme Gold" from 960 to 720 business minutes
    When the product of a new ticket of "Acme Logistics" with the priority High is set to "Ledger"
    Then the resolution target of the new ticket shall be 720 business minutes

  @AC-053-2
  Scenario: TS-053-2-1 Open ticket keeps its target
    Given the open ticket "T-702" with the priority High has the covering contract "Acme Gold"
    And the resolution target of High in "Acme Gold" is 960 business minutes
    When an administrator changes that target to 720 business minutes
    Then the resolution target of "T-702" shall still be 960 business minutes

  @AC-053-3
  Scenario: TS-053-3-1 Open ticket keeps its targets after the contract ends
    Given the open ticket "T-703" has the covering contract "Acme Gold" and a resolution target of 960 business minutes
    When 31 December 2027 passes
    Then the resolution target of "T-703" shall still be 960 business minutes

  @AC-054-1
  Scenario: TS-054-1-1 Open ticket keeps the earlier calendar
    Given the open ticket "T-704" has the covering contract "Acme Gold" and keeps the business calendar "Berlin Office"
    When an administrator switches "Acme Gold" to the business calendar "Always On"
    Then "T-704" shall keep the business calendar "Berlin Office"

  @AC-054-2
  Scenario: TS-054-2-1 New ticket uses the new calendar
    Given an administrator has switched "Acme Gold" to the business calendar "Always On"
    When the product of a new ticket of "Acme Logistics" is set to "Ledger"
    Then the new ticket shall keep the business calendar "Always On"

  @AC-055-1
  Scenario: TS-055-1-1 Product not covered at all
    Given no contract of "Acme Logistics" covers "Reports"
    When the product of a ticket of "Acme Logistics" is set to "Reports"
    Then the ticket shall be an uncovered ticket

  @AC-055-2
  Scenario: TS-055-2-1 Contract ended the day before
    Given a ticket of "Acme Logistics" has the receipt time 1 January 2028 09:00 Europe/Berlin
    And "Acme Gold" is the only contract of "Acme Logistics" covering "Ledger"
    When the product of the ticket is set to "Ledger"
    Then the ticket shall be an uncovered ticket

  @AC-055-3
  Scenario: TS-055-3-1 Product changed to a covered product
    Given the ticket "T-705" of "Acme Logistics" with the receipt time 10 March 2027 is an uncovered ticket for "Reports"
    When the product of "T-705" is changed to "Ledger"
    Then "T-705" shall not be an uncovered ticket

  @AC-056-1
  Scenario: TS-056-1-1 Administrator creates a business calendar
    Given an administrator is signed in
    When the administrator creates the business calendar "London Office"
    Then the Helpdesk shall save "London Office"

  @AC-056-2
  Scenario: TS-056-2-1 Manager cannot change a target
    Given a staff user who holds only the manager role is signed in
    When the staff user tries to change the resolution target of High in "Acme Gold"
    Then the Helpdesk shall not change the target

  @AC-057-1
  Scenario: TS-057-1-1 Unused contract deleted
    Given the contract "Acme Trial" has never been the covering contract of a ticket
    When an administrator deletes "Acme Trial"
    Then the Helpdesk shall delete "Acme Trial"

  @AC-057-2
  Scenario: TS-057-2-1 Used contract kept
    Given "Acme Gold" was the covering contract of the closed ticket "T-706"
    When an administrator tries to delete "Acme Gold"
    Then the Helpdesk shall not delete "Acme Gold"

  @AC-057-3
  Scenario: TS-057-3-1 Used contract ended early
    Given "Acme Gold" is the covering contract of the open ticket "T-707"
    When an administrator moves the end date of "Acme Gold" to 30 June 2027
    Then the Helpdesk shall save "Acme Gold"

  @AC-058-1
  Scenario: TS-058-1-1 Unused calendar deleted
    Given no contract names the business calendar "Old Office" and no open ticket keeps it
    When an administrator deletes "Old Office"
    Then the Helpdesk shall delete "Old Office"

  @AC-058-2
  Scenario: TS-058-2-1 Calendar named by a contract
    Given "Acme Gold" names the business calendar "Berlin Office"
    When an administrator tries to delete "Berlin Office"
    Then the Helpdesk shall not delete "Berlin Office"

  @AC-058-3
  Scenario: TS-058-3-1 Calendar kept by an open ticket
    Given no contract names the business calendar "Old Office"
    And the open ticket "T-708" keeps "Old Office"
    When an administrator tries to delete "Old Office"
    Then the Helpdesk shall not delete "Old Office"
