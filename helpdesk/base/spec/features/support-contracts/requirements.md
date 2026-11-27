---
feature: support-contracts
requirements: [REQ-039, REQ-040, REQ-041, REQ-042, REQ-043, REQ-044, REQ-045, REQ-046, REQ-047, REQ-048, REQ-049, REQ-050, REQ-051, REQ-052, REQ-053, REQ-054, REQ-055, REQ-056, REQ-057, REQ-058]
depends_on_features: [support-organization, customer-accounts]
---

# Support contracts

Support contracts hold the promises the company has made to its customers: for each covered product and each priority, how many business minutes may pass before the first response and before the resolution of a ticket. Business calendars say when business hours are. Every ticket with a product either has a covering contract, whose targets and business calendar it keeps, or is an uncovered ticket.

### REQ-039: Four priorities

**Statement:** The Helpdesk shall give every ticket one of the priorities Critical, High, Normal and Low.
**Rationale:** One fixed scale lets every contract promise targets for the same priorities.
**Depends on:** none

#### Acceptance criteria

- **AC-039-1:** WHEN the priority of a ticket is chosen THEN the Helpdesk SHALL offer exactly Critical, High, Normal and Low
- **AC-039-2:** WHEN a ticket is saved without a priority THEN the Helpdesk SHALL NOT save the ticket

### REQ-040: Priority descriptions

**Statement:** The Helpdesk shall show customer users the description that an administrator has given each priority wherever they choose a priority.
**Rationale:** Customer users choose a fitting priority when they know what each one means.
**Depends on:** REQ-039

#### Acceptance criteria

- **AC-040-1:** WHEN an administrator changes the description of Critical AND a customer user then chooses a priority THEN the Helpdesk SHALL show the new description next to Critical
- **AC-040-2:** WHEN a staff user who is not an administrator tries to change the description of a priority THEN the Helpdesk SHALL NOT change it

### REQ-041: Contract of one customer for its products

**Statement:** The Helpdesk shall keep every contract with exactly one customer and one or more covered products.
**Rationale:** A contract is what one customer bought, for named products.
**Depends on:** REQ-010, REQ-022

#### Acceptance criteria

- **AC-041-1:** WHEN an administrator saves a contract for one customer with two covered products THEN the Helpdesk SHALL save the contract
- **AC-041-2:** WHEN an administrator saves a contract without a customer THEN the Helpdesk SHALL NOT save the contract
- **AC-041-3:** WHEN an administrator saves a contract without a covered product THEN the Helpdesk SHALL NOT save the contract

### REQ-042: Contract dates

**Statement:** The Helpdesk shall keep for every contract a start date and an end date that is not earlier than the start date.
**Rationale:** Every contract runs for a known time.
**Depends on:** none

#### Acceptance criteria

- **AC-042-1:** WHEN an administrator saves a contract whose end date equals its start date THEN the Helpdesk SHALL save the contract
- **AC-042-2:** WHEN an administrator saves a contract whose end date is one day before its start date THEN the Helpdesk SHALL NOT save the contract
- **AC-042-3:** WHEN an administrator saves a contract without an end date THEN the Helpdesk SHALL NOT save the contract

### REQ-043: Active contract days

**Statement:** The Helpdesk shall treat a contract as an active contract from 00:00 of its start date to 24:00 of its end date in the time zone of its business calendar.
**Rationale:** Both dates belong to the contract, and the customer's own day decides which days they are.
**Depends on:** REQ-042, REQ-048

#### Acceptance criteria

- **AC-043-1:** WHEN a ticket's receipt time is 00:00 of a contract's start date in the time zone of its business calendar THEN the Helpdesk SHALL treat the contract as an active contract for the ticket
- **AC-043-2:** WHEN a ticket's receipt time is 23:59 of a contract's end date in the time zone of its business calendar THEN the Helpdesk SHALL treat the contract as an active contract for the ticket
- **AC-043-3:** WHEN a ticket's receipt time is 00:00 of the day after a contract's end date in the time zone of its business calendar THEN the Helpdesk SHALL NOT treat the contract as an active contract for the ticket
- **AC-043-4:** WHEN a ticket's receipt time is 23:59 of the day before a contract's start date in the time zone of its business calendar THEN the Helpdesk SHALL NOT treat the contract as an active contract for the ticket

### REQ-044: No overlapping cover

**Statement:** If an administrator saves a contract that covers a product that another contract of the same customer covers on any of the same days, then the Helpdesk shall refuse to save the contract.
**Rationale:** A ticket must never have two possible covering contracts.
**Depends on:** REQ-041, REQ-042

#### Acceptance criteria

- **AC-044-1:** WHEN a contract of a customer covers a product until 31 December AND an administrator saves a new contract of that customer covering the product from 1 January THEN the Helpdesk SHALL save the new contract
- **AC-044-2:** WHEN a contract of a customer covers a product until 31 December AND an administrator saves a new contract of that customer covering the product from 31 December THEN the Helpdesk SHALL NOT save the new contract
- **AC-044-3:** WHEN two contracts of the same customer run on the same days AND cover different products THEN the Helpdesk SHALL save both
- **AC-044-4:** WHEN two contracts of different customers cover the same product on the same days THEN the Helpdesk SHALL save both

### REQ-045: Both targets for every priority

**Statement:** The Helpdesk shall keep in every contract a first-response target and a resolution target for each of the four priorities.
**Rationale:** Every ticket with a covering contract must have targets, whatever its priority.
**Depends on:** REQ-039, REQ-041

#### Acceptance criteria

- **AC-045-1:** WHEN an administrator saves a contract with both targets for all four priorities THEN the Helpdesk SHALL save the contract
- **AC-045-2:** WHEN an administrator saves a contract without a resolution target for Low THEN the Helpdesk SHALL NOT save the contract

### REQ-046: Targets in whole business minutes

**Statement:** The Helpdesk shall accept as a target only a whole number of business minutes that is at least 15.
**Rationale:** Contracts can promise less than an hour, such as a first response to a Critical ticket within 30 minutes, while a target under 15 business minutes could not be met in practice.
**Depends on:** REQ-045

#### Acceptance criteria

- **AC-046-1:** WHEN an administrator sets a target of 15 business minutes THEN the Helpdesk SHALL accept the target
- **AC-046-2:** WHEN an administrator sets a target of 14 business minutes THEN the Helpdesk SHALL NOT accept the target
- **AC-046-3:** WHEN an administrator sets a target of 15.5 business minutes THEN the Helpdesk SHALL NOT accept the target
- **AC-046-4:** WHEN an administrator sets the first-response target of Critical to 30 business minutes THEN the Helpdesk SHALL accept the target

### REQ-047: Resolution target not shorter than first-response target

**Statement:** If the resolution target of a priority in a contract is shorter than its first-response target, then the Helpdesk shall refuse to save the contract.
**Rationale:** A ticket cannot be resolved before it has been answered.
**Depends on:** REQ-045

#### Acceptance criteria

- **AC-047-1:** WHEN an administrator sets the first-response target and the resolution target of High both to 240 business minutes THEN the Helpdesk SHALL save the contract
- **AC-047-2:** WHEN an administrator sets the first-response target of High to 240 business minutes AND its resolution target to 239 business minutes THEN the Helpdesk SHALL NOT save the contract

### REQ-048: Contract names a business calendar

**Statement:** The Helpdesk shall keep every contract with exactly one business calendar.
**Rationale:** The business calendar says which hours count towards the contract's targets.
**Depends on:** REQ-049

#### Acceptance criteria

- **AC-048-1:** WHEN an administrator saves a contract with a business calendar THEN the Helpdesk SHALL save the contract
- **AC-048-2:** WHEN an administrator saves a contract without a business calendar THEN the Helpdesk SHALL NOT save the contract
- **AC-048-3:** WHEN two contracts name the same business calendar THEN the Helpdesk SHALL save both

### REQ-049: Working periods of a business calendar

**Statement:** The Helpdesk shall keep for every business calendar a time zone and, for each weekday, either one working period or none.
**Rationale:** Contracts promise support within set hours, from office hours to round the clock.
**Depends on:** none

#### Acceptance criteria

- **AC-049-1:** WHEN an administrator saves a business calendar with the time zone Europe/Berlin, a working period from 09:00 to 18:00 on Monday to Friday and none on Saturday and Sunday THEN the Helpdesk SHALL save the business calendar
- **AC-049-2:** WHEN an administrator saves a business calendar with a working period from 00:00 to 24:00 on every weekday THEN the Helpdesk SHALL save the business calendar
- **AC-049-3:** WHEN an administrator saves a business calendar without a time zone THEN the Helpdesk SHALL NOT save the business calendar
- **AC-049-4:** WHEN an administrator saves a working period whose end time is not later than its start time THEN the Helpdesk SHALL NOT save the business calendar
- **AC-049-5:** WHEN an administrator tries to give a weekday a second working period THEN the Helpdesk SHALL NOT save the business calendar

### REQ-050: Holidays of a business calendar

**Statement:** The Helpdesk shall keep for every business calendar a list of holidays.
**Rationale:** Public holidays differ between countries and change every year.
**Depends on:** REQ-049

#### Acceptance criteria

- **AC-050-1:** WHEN an administrator adds the date 25 December to a business calendar THEN the Helpdesk SHALL list 25 December as a holiday of that business calendar
- **AC-050-2:** WHEN an administrator adds a holiday to one business calendar THEN the Helpdesk SHALL NOT add it to any other business calendar

### REQ-051: Business hours of a business calendar

**Statement:** The Helpdesk shall count as business hours of a business calendar only the time inside the working periods of its weekdays that does not fall on one of its holidays, in its time zone.
**Rationale:** Targets are promised in business minutes, so only business hours may count.
**Depends on:** REQ-049, REQ-050

#### Acceptance criteria

- **AC-051-1:** WHEN a business calendar has a working period from 09:00 to 18:00 on Monday THEN the Helpdesk SHALL count Monday from 09:00 to 18:00 in its time zone as 9 business hours
- **AC-051-2:** WHEN a business calendar has no working period on Saturday THEN the Helpdesk SHALL NOT count any time on Saturday as business hours
- **AC-051-3:** WHEN a Monday with a working period is a holiday of a business calendar THEN the Helpdesk SHALL NOT count any time on that Monday as business hours
- **AC-051-4:** WHEN a business calendar in the time zone Europe/Berlin has a working period from 09:00 to 18:00 on Monday THEN the Helpdesk SHALL NOT count 08:30 on Monday in Europe/Berlin as business hours

### REQ-052: Covering contract of a ticket

**Statement:** When the product of a ticket is set or changed, the Helpdesk shall take as the ticket's covering contract the contract of the ticket's customer that covers that product and was an active contract on the day of the ticket's receipt time.
**Rationale:** The contract in force when the customer asked for help is the one whose promises apply.
**Depends on:** REQ-041, REQ-043, REQ-044

#### Acceptance criteria

- **AC-052-1:** WHEN the product of a ticket is set AND an active contract of the ticket's customer on the day of its receipt time covers that product THEN the Helpdesk SHALL make that contract the ticket's covering contract
- **AC-052-2:** WHEN the product of a ticket is set AND the only contract of the ticket's customer covering that product started the day after the ticket's receipt time THEN the Helpdesk SHALL NOT make that contract the ticket's covering contract
- **AC-052-3:** WHEN the product of a ticket is changed to a product covered by another contract of the ticket's customer THEN the Helpdesk SHALL make that other contract the ticket's covering contract

### REQ-053: Ticket keeps its targets

**Statement:** The Helpdesk shall keep for a ticket the targets that its covering contract had when it became the ticket's covering contract.
**Rationale:** A ticket is judged by the promises that applied when its contract was determined, even if the contract changes or ends later.
**Depends on:** REQ-052

#### Acceptance criteria

- **AC-053-1:** WHEN an administrator changes a target of a contract AND the product of a new ticket is then set so that the contract becomes its covering contract THEN the Helpdesk SHALL use the changed target for the new ticket
- **AC-053-2:** WHEN an administrator changes a target of a contract that is the covering contract of an open ticket THEN the Helpdesk SHALL NOT change the targets of that ticket
- **AC-053-3:** WHEN the end date of the covering contract of an open ticket passes THEN the Helpdesk SHALL keep the targets of that ticket

### REQ-054: Ticket keeps its business calendar

**Statement:** The Helpdesk shall keep for a ticket the business calendar that its covering contract named when it became the ticket's covering contract.
**Rationale:** Switching a contract to another business calendar must not change the terms of tickets already under way.
**Depends on:** REQ-048, REQ-052

#### Acceptance criteria

- **AC-054-1:** WHEN an administrator switches a contract to another business calendar AND the contract is the covering contract of an open ticket THEN the Helpdesk SHALL keep the earlier business calendar for that ticket
- **AC-054-2:** WHEN an administrator switches a contract to another business calendar AND the product of a new ticket is then set so that the contract becomes its covering contract THEN the Helpdesk SHALL use the new business calendar for the new ticket

### REQ-055: Uncovered ticket

**Statement:** If no contract of a ticket's customer covers the ticket's product and was an active contract on the day of the ticket's receipt time, then the Helpdesk shall make the ticket an uncovered ticket.
**Rationale:** The company still accepts the ticket, without targets, and a team lead decides whether to work on it.
**Depends on:** REQ-052

#### Acceptance criteria

- **AC-055-1:** WHEN the product of a ticket is set AND no contract of the ticket's customer covers that product THEN the Helpdesk SHALL make the ticket an uncovered ticket
- **AC-055-2:** WHEN the product of a ticket is set AND the only contract of the ticket's customer covering that product ended the day before the ticket's receipt time THEN the Helpdesk SHALL make the ticket an uncovered ticket
- **AC-055-3:** WHEN the product of an uncovered ticket is changed to a product that an active contract of the ticket's customer on the day of its receipt time covers THEN the Helpdesk SHALL NOT keep the ticket an uncovered ticket

### REQ-056: Contracts changed by administrators

**Statement:** If a staff user who is not an administrator tries to create, change or delete a contract, a business calendar or a priority description, then the Helpdesk shall refuse the change.
**Rationale:** Contracts and business calendars decide the promises the company is held to.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-056-1:** WHEN an administrator creates a business calendar THEN the Helpdesk SHALL save the business calendar
- **AC-056-2:** WHEN a staff user who holds only the manager role tries to change a target of a contract THEN the Helpdesk SHALL NOT change the target

### REQ-057: Deletion of an unused contract

**Statement:** If an administrator tries to delete a contract that is or was the covering contract of a ticket, then the Helpdesk shall refuse the deletion.
**Rationale:** A contract entered by mistake can be removed, but the terms that tickets were judged by must stay; a used contract is ended early by moving its end date.
**Depends on:** REQ-052

#### Acceptance criteria

- **AC-057-1:** WHEN an administrator deletes a contract that has never been the covering contract of a ticket THEN the Helpdesk SHALL delete the contract
- **AC-057-2:** WHEN an administrator tries to delete a contract that was the covering contract of a closed ticket THEN the Helpdesk SHALL NOT delete the contract
- **AC-057-3:** WHEN an administrator moves the end date of a contract that is the covering contract of a ticket to an earlier date not before its start date THEN the Helpdesk SHALL save the contract

### REQ-058: Business calendar in use cannot be deleted

**Statement:** If an administrator tries to delete a business calendar that a contract names or that an open ticket keeps, then the Helpdesk shall refuse the deletion.
**Rationale:** Contracts and tickets must always be able to count their business hours.
**Depends on:** REQ-048, REQ-054

#### Acceptance criteria

- **AC-058-1:** WHEN an administrator deletes a business calendar that no contract names and no open ticket keeps THEN the Helpdesk SHALL delete the business calendar
- **AC-058-2:** WHEN an administrator tries to delete a business calendar that a contract names THEN the Helpdesk SHALL NOT delete the business calendar
- **AC-058-3:** WHEN an administrator tries to delete a business calendar that no contract names any more but an open ticket keeps THEN the Helpdesk SHALL NOT delete the business calendar
