---
feature: monthly-report
requirements: [REQ-199, REQ-200, REQ-201, REQ-202, REQ-203, REQ-204, REQ-205, REQ-206, REQ-207, REQ-208, REQ-209, REQ-210]
depends_on_features: [personal-space, household-membership, transactions, shared-expenses, budgets]
---

# Monthly report

At the start of each month the Finance Tracker produces a report of the month before: a household report of the household budget for every member, and a personal report of the personal budget for every person. A report shows spending against the budget per category with the month's totals, is kept unchanged once produced, and is sent by email unless the person has switched report emails off.

### REQ-199: Produce the household report

**Statement:** When the 1st day of a month begins, the Finance Tracker shall produce a household report of the previous month for every household that has members on that day.
**Rationale:** At the end of each month the household sees how its spending compared with its budget.
**Depends on:** REQ-164, REQ-167

#### Acceptance criteria

- **AC-199-1:** WHEN 1 April 2026 begins AND the household "Home" has 2 members THEN the Finance Tracker SHALL produce the household report of March 2026 for "Home"
- **AC-199-2:** WHEN 1 April 2026 begins AND the household "Old flat" is an archived household THEN the Finance Tracker SHALL NOT produce a household report for "Old flat"

### REQ-200: Produce the personal report

**Statement:** When the 1st day of a month begins, the Finance Tracker shall produce a personal report of the previous month for every personal space created on or before the last day of that month.
**Rationale:** Every person, with or without a household, sees how their own spending compared with their personal budget.
**Depends on:** REQ-165, REQ-167

#### Acceptance criteria

- **AC-200-1:** WHEN 1 April 2026 begins AND Ana's personal space was created on 31 March 2026 THEN the Finance Tracker SHALL produce Ana's personal report of March 2026
- **AC-200-2:** WHEN 1 April 2026 begins AND Bo's personal space was created on 1 April 2026 THEN the Finance Tracker SHALL NOT produce a personal report of March 2026 for Bo

### REQ-201: Budget figures per category

**Statement:** The Finance Tracker shall show in a report, for every expense category of the budget, the month's spending and, for a category with a monthly limit, its monthly limit, carried amount, available amount, remaining amount and the amount carried into the next month.
**Rationale:** The report compares the month's spending with the plan, category by category.
**Depends on:** REQ-167, REQ-169, REQ-179, REQ-199, REQ-200

#### Acceptance criteria

- **AC-201-1:** WHEN "Groceries" had a monthly limit of 400.00 EUR, a carried amount of 50.00 EUR, spending of 300.00 EUR and carry-over on in March 2026 THEN the Finance Tracker SHALL show in the report of March 2026 for "Groceries" a monthly limit of 400.00 EUR, a carried amount of 50.00 EUR, an available amount of 450.00 EUR, spending of 300.00 EUR, a remaining amount of 150.00 EUR and 150.00 EUR carried into April 2026
- **AC-201-2:** WHEN "Health" had no monthly limit and spending of 45.00 EUR in March 2026 THEN the Finance Tracker SHALL show in the report of March 2026 spending of 45.00 EUR for "Health" without a monthly limit

### REQ-202: Overspent categories

**Statement:** The Finance Tracker shall mark as overspent in a report every category whose spending exceeded its available amount in that month.
**Rationale:** The categories that went over the plan stand out.
**Depends on:** REQ-201

#### Acceptance criteria

- **AC-202-1:** WHEN "Groceries" had an available amount of 400.00 EUR and spending of 400.01 EUR in March 2026 THEN the Finance Tracker SHALL mark "Groceries" as overspent in the report of March 2026
- **AC-202-2:** WHEN "Groceries" had an available amount of 400.00 EUR and spending of 400.00 EUR in March 2026 THEN the Finance Tracker SHALL NOT mark "Groceries" as overspent in the report of March 2026

### REQ-203: Uncategorised spending in the household report

**Statement:** The Finance Tracker shall show in a household report the household's uncategorised spending of the month apart from its categories.
**Rationale:** The report accounts for all household spending, including what members have not yet categorised.
**Depends on:** REQ-166, REQ-199

#### Acceptance criteria

- **AC-203-1:** WHEN the household had 25.00 EUR of uncategorised spending in March 2026 THEN the Finance Tracker SHALL show 25.00 EUR of uncategorised spending in the household report of March 2026

### REQ-204: Month totals

**Statement:** The Finance Tracker shall show in a report the month's total spending and total income.
**Rationale:** The report shows how much came in and went out in the month as a whole.
**Depends on:** REQ-120, REQ-150, REQ-164, REQ-165

#### Acceptance criteria

- **AC-204-1:** WHEN in March 2026 Ana's personal spending was 1200.00 EUR across all categories AND Ana's income was 2500.00 EUR AND Ana made a transfer of 500.00 EUR to savings THEN the Finance Tracker SHALL show total spending of 1200.00 EUR and total income of 2500.00 EUR in Ana's personal report of March 2026
- **AC-204-2:** WHEN the household had 25.00 EUR of uncategorised spending and 1800.00 EUR of spending in its categories in March 2026 THEN the Finance Tracker SHALL show total spending of 1825.00 EUR in the household report of March 2026

### REQ-205: Change against the previous month

**Statement:** The Finance Tracker shall show in a report the difference between its total spending and the total spending in the report of the previous month, where there is such a report.
**Rationale:** People see whether they spent more or less than the month before.
**Depends on:** REQ-204

#### Acceptance criteria

- **AC-205-1:** WHEN the report of February 2026 shows total spending of 1100.00 EUR AND the report of March 2026 shows total spending of 1200.00 EUR THEN the Finance Tracker SHALL show a change of 100.00 EUR more than the previous month in the report of March 2026
- **AC-205-2:** WHEN there is no report of February 2026 THEN the Finance Tracker SHALL NOT show a change against the previous month in the report of March 2026

### REQ-206: Reports do not change

**Statement:** The Finance Tracker shall not change a report after producing it.
**Rationale:** A report records how the month looked when it closed, even if transactions of that month are changed later.
**Depends on:** REQ-199, REQ-200

#### Acceptance criteria

- **AC-206-1:** WHEN the report of March 2026 shows spending of 300.00 EUR in "Groceries" AND on 5 April 2026 a person records an expense of 20.00 EUR in "Groceries" dated 30 March 2026 THEN the Finance Tracker SHALL still show spending of 300.00 EUR in "Groceries" in the report of March 2026

### REQ-207: Send reports by email

**Statement:** When the Finance Tracker produces a report, the Finance Tracker shall send it by email to every person who may open it on that day and has not switched report emails off.
**Rationale:** People get their report without having to look for it.
**Depends on:** REQ-199, REQ-200, REQ-209, REQ-210

#### Acceptance criteria

- **AC-207-1:** WHEN the household report of March 2026 of a household with the members Ana and Bo is produced THEN the Finance Tracker SHALL send it by email to Ana and Bo
- **AC-207-2:** WHEN Ana's personal report of March 2026 is produced THEN the Finance Tracker SHALL send it by email to Ana only

### REQ-208: Switch report emails off

**Statement:** While a person has switched report emails off, the Finance Tracker shall not send them a report by email and shall keep their reports available to open.
**Rationale:** A person who prefers to look in the app does not get emails they do not want.
**Depends on:** REQ-207

#### Acceptance criteria

- **AC-208-1:** WHEN Bo has switched report emails off AND the household report of March 2026 is produced THEN the Finance Tracker SHALL NOT send it to Bo by email AND SHALL let Bo open it
- **AC-208-2:** WHEN Bo switches report emails on again AND the next report is produced THEN the Finance Tracker SHALL send it to Bo by email

### REQ-209: Who may open household reports

**Statement:** The Finance Tracker shall let every current member of a household open every household report the household has produced, and shall not let anyone else open them.
**Rationale:** Household reports hold only totals per category, so new members can see the household's history, while former members no longer see the household.
**Depends on:** REQ-153, REQ-199

#### Acceptance criteria

- **AC-209-1:** WHEN Cy joined the household in May 2026 AND opens its household report of March 2026 THEN the Finance Tracker SHALL show Cy the report
- **AC-209-2:** WHEN Bo has left the household AND tries to open its household report of a month in which Bo was a member THEN the Finance Tracker SHALL NOT show Bo the report

### REQ-210: Personal reports are private

**Statement:** The Finance Tracker shall let only the person a personal report belongs to open it.
**Rationale:** A personal report shows a person's own spending, which stays private.
**Depends on:** REQ-200

#### Acceptance criteria

- **AC-210-1:** WHEN Bo, a member of Ana's household, tries to open Ana's personal report THEN the Finance Tracker SHALL NOT show it to Bo
