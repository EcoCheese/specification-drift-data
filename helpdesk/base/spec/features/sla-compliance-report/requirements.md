---
feature: sla-compliance-report
requirements: [REQ-176, REQ-177, REQ-178, REQ-179, REQ-180, REQ-181, REQ-182, REQ-183, REQ-184, REQ-185, REQ-186, REQ-187, REQ-188]
depends_on_features: [support-organization, support-contracts, sla-clocks, satisfaction-ratings]
---

# SLA compliance report

The compliance report shows managers, for each contract and month, how many first-response and resolution targets were met and breached, the met percentage, and how customers rated the support. Each outcome and rating counts in its report month; managers can open the tickets behind every figure and download the report.

### REQ-176: Report for managers only

**Statement:** The Helpdesk shall allow only managers to open the compliance report.
**Rationale:** SLA results are for the company's management.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-176-1:** WHEN a manager opens the compliance report THEN the Helpdesk SHALL show it
- **AC-176-2:** WHEN a staff user who holds only the agent or administrator role tries to open the compliance report THEN the Helpdesk SHALL NOT show it
- **AC-176-3:** WHEN a customer user tries to open the compliance report THEN the Helpdesk SHALL NOT show it

### REQ-177: Target figures of a contract

**Statement:** The Helpdesk shall show in the compliance report, for a chosen contract and report month, for each priority and for all priorities together, the number of met targets, the number of breached targets and the met percentage, separately for first-response targets and resolution targets.
**Rationale:** Managers see where the company kept its promises and where it did not.
**Depends on:** REQ-133, REQ-134, REQ-135

#### Acceptance criteria

- **AC-177-1:** WHEN a contract has in March 9 met and 1 breached first-response targets of High THEN the Helpdesk SHALL show 9 met, 1 breached and 90.0% for first response of High in March
- **AC-177-2:** WHEN a contract has in March 9 met and 1 breached first-response targets of High and 30 met and 0 breached of Normal THEN the Helpdesk SHALL show 39 met, 1 breached and 97.5% for first response of all priorities in March
- **AC-177-3:** WHEN a ticket's first-response target is met AND its resolution target is breached THEN the Helpdesk SHALL count the first one only among first-response figures AND the second only among resolution figures

### REQ-178: Met percentage

**Statement:** The Helpdesk shall compute the met percentage as the number of met targets divided by the number of met and breached targets, in percent rounded to one decimal place.
**Rationale:** One clear figure per target kind and priority, comparable across contracts.
**Depends on:** REQ-177

#### Acceptance criteria

- **AC-178-1:** WHEN there are 2 met and 1 breached targets THEN the Helpdesk SHALL show 66.7%
- **AC-178-2:** WHEN there are 199 met and 1 breached targets THEN the Helpdesk SHALL show 99.5%

### REQ-179: Report month of an outcome

**Statement:** The Helpdesk shall count an outcome in the report month in which the target became a met target or a breached target, in the time zone of the ticket's business calendar.
**Rationale:** The report shows what the company achieved in each month, in the customer's own calendar.
**Depends on:** REQ-054, REQ-133, REQ-134, REQ-135

#### Acceptance criteria

- **AC-179-1:** WHEN a ticket's resolution target becomes a breached target on 31 March at 23:30 in the time zone of its business calendar THEN the Helpdesk SHALL count the breach in March
- **AC-179-2:** WHEN a ticket's resolution target becomes a met target on 1 April at 00:10 in the time zone of its business calendar THEN the Helpdesk SHALL count it in April AND SHALL NOT count it in March

### REQ-180: Priority of an outcome

**Statement:** The Helpdesk shall count an outcome under the priority whose target the ticket was measured against when the outcome was set.
**Rationale:** A target met or breached under one priority is not reported under another.
**Depends on:** REQ-138

#### Acceptance criteria

- **AC-180-1:** WHEN a ticket's first-response target was met under High AND its priority was later changed to Normal THEN the Helpdesk SHALL count the met first-response target under High
- **AC-180-2:** WHEN a ticket's priority was changed from Normal to High before its resolution target was met THEN the Helpdesk SHALL count the met resolution target under High AND SHALL NOT count it under Normal

### REQ-181: Excluded targets and uncovered tickets left out

**Statement:** The Helpdesk shall leave excluded targets and uncovered tickets out of the compliance report.
**Rationale:** Only targets on which the company's work was judged count towards compliance.
**Depends on:** REQ-055, REQ-136

#### Acceptance criteria

- **AC-181-1:** WHEN a ticket's first-response target is an excluded target THEN the Helpdesk SHALL NOT count it among met or breached targets
- **AC-181-2:** WHEN an accepted uncovered ticket is closed THEN the Helpdesk SHALL NOT count it in the report of any contract

### REQ-182: No tickets

**Statement:** If a contract has no met and no breached target of a kind and priority in a report month, then the Helpdesk shall show "no tickets" for it instead of a met percentage.
**Rationale:** A percentage of nothing would mislead as either 0% or 100%.
**Depends on:** REQ-177

#### Acceptance criteria

- **AC-182-1:** WHEN a contract has no met and no breached resolution target of Critical in March THEN the Helpdesk SHALL show "no tickets" for resolution of Critical in March
- **AC-182-2:** WHEN a contract has no met and no breached resolution target of Critical in March THEN the Helpdesk SHALL NOT show 0% or 100% for it

### REQ-183: Ratings in the report

**Statement:** The Helpdesk shall show in the compliance report, for a chosen contract and report month, the number of ratings, their average score rounded to one decimal place and the number of poor ratings of tickets whose covering contract it is, counting each rating in the report month in which its rating window ended.
**Rationale:** Managers see customer satisfaction next to SLA compliance, from ratings that can no longer change.
**Depends on:** REQ-171, REQ-172

#### Acceptance criteria

- **AC-183-1:** WHEN the rating windows of three tickets of a contract end in March with the scores 5, 4 and 2 THEN the Helpdesk SHALL show for March 3 ratings, the average score 3.7 and 1 poor rating
- **AC-183-2:** WHEN a ticket was rated in March AND its rating window ends in April THEN the Helpdesk SHALL count the rating in April AND SHALL NOT count it in March
- **AC-183-3:** WHEN no rating window of a ticket of a contract ends in March THEN the Helpdesk SHALL show 0 ratings AND no average score for March

### REQ-184: Tickets behind a figure

**Statement:** When a manager selects a figure in the compliance report, the Helpdesk shall show the list of tickets counted in it.
**Rationale:** Managers look into the cases behind a breach or a poor rating.
**Depends on:** REQ-097, REQ-177, REQ-183

#### Acceptance criteria

- **AC-184-1:** WHEN a manager selects the 1 breached first-response target of High in March THEN the Helpdesk SHALL show the ticket counted in it
- **AC-184-2:** WHEN a manager selects the met resolution targets of a contract in March THEN the Helpdesk SHALL NOT list tickets of other contracts or months

### REQ-185: Months available

**Statement:** The Helpdesk shall let managers choose any past month and the current month for the compliance report.
**Rationale:** Managers look back at any month and follow the current one.
**Depends on:** REQ-176

#### Acceptance criteria

- **AC-185-1:** WHEN a manager chooses a month two years ago THEN the Helpdesk SHALL show the compliance report for that month
- **AC-185-2:** WHEN a manager chooses the current month THEN the Helpdesk SHALL show the compliance report for the month so far

### REQ-186: All contracts at once

**Statement:** The Helpdesk shall show managers, for a chosen report month, the figures for all priorities together of every contract with a met target, a breached target or a rating in that month.
**Rationale:** Managers find the contracts that need attention without opening each one.
**Depends on:** REQ-177, REQ-183

#### Acceptance criteria

- **AC-186-1:** WHEN two contracts have outcomes in March THEN the Helpdesk SHALL show one line per contract with its first-response and resolution figures and its rating figures for March
- **AC-186-2:** WHEN a contract has no outcome and no rating in March THEN the Helpdesk SHALL NOT show a line for it in March

### REQ-187: Download as CSV

**Statement:** The Helpdesk shall let managers download the compliance report they are viewing as a CSV file.
**Rationale:** Managers share the figures and work with them in other tools.
**Depends on:** REQ-176, REQ-188

#### Acceptance criteria

- **AC-187-1:** WHEN a manager downloads the report of a contract for March THEN the Helpdesk SHALL give a CSV file with the same figures as shown on screen
- **AC-187-2:** WHEN a manager downloads the report of the current month THEN the Helpdesk SHALL mark the CSV file as a provisional month

### REQ-188: Current month marked provisional

**Statement:** The Helpdesk shall mark the current month in the compliance report as a provisional month.
**Rationale:** Managers know that the current month's figures are not complete.
**Depends on:** REQ-185

#### Acceptance criteria

- **AC-188-1:** WHEN a manager chooses the current month THEN the Helpdesk SHALL mark the report as a provisional month
- **AC-188-2:** WHEN a manager chooses a past month THEN the Helpdesk SHALL NOT mark it as a provisional month
