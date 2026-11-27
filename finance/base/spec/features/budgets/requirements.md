---
feature: budgets
requirements: [REQ-158, REQ-159, REQ-160, REQ-161, REQ-162, REQ-163, REQ-164, REQ-165, REQ-166, REQ-167, REQ-168, REQ-169, REQ-170, REQ-171, REQ-172, REQ-173, REQ-174, REQ-175, REQ-176, REQ-177, REQ-178, REQ-179, REQ-180]
depends_on_features: [personal-space, household-membership, accounts, categories, currency-conversion, transactions, shared-expenses]
---

# Budgets

Every person plans their spending with a personal budget, and every household with a household budget. A budget sets a monthly limit on expense categories, compares each month's spending with it, carries what is left over or overspent into the next month where chosen, and warns people when spending gets close to the limit or goes over it.

### REQ-158: Set a household limit

**Statement:** When an administrator sets a monthly limit on an expense category of their household, the Finance Tracker shall apply the monthly limit to the household budget from the current month onwards until it is changed or removed.
**Rationale:** The household plans its shared spending per category, and managing the household budget is the administrator's role.
**Depends on:** REQ-081

#### Acceptance criteria

- **AC-158-1:** WHEN an administrator sets a monthly limit of 400.00 EUR on the household category "Groceries" in March 2026 THEN the Finance Tracker SHALL apply a monthly limit of 400.00 EUR to "Groceries" in the household budget for March 2026 and every later month
- **AC-158-2:** WHEN a member who is not an administrator sets a monthly limit on a household category THEN the Finance Tracker SHALL NOT apply it

### REQ-159: Set a personal limit

**Statement:** When a person sets a monthly limit on one of their personal expense categories, or, while they are a member, on an expense category of their household, the Finance Tracker shall apply the monthly limit to the person's personal budget from the current month onwards until it is changed or removed.
**Rationale:** A person plans their own spending, including the spending they share with their household.
**Depends on:** REQ-080, REQ-092

#### Acceptance criteria

- **AC-159-1:** WHEN a person sets a monthly limit of 100.00 EUR on their personal category "Eating out" in March 2026 THEN the Finance Tracker SHALL apply a monthly limit of 100.00 EUR to "Eating out" in the person's personal budget for March 2026 and every later month
- **AC-159-2:** WHEN a member sets a monthly limit on the household category "Groceries" in their personal budget THEN the Finance Tracker SHALL apply it to the member's personal budget AND SHALL NOT change the household budget

### REQ-160: Monthly limits are positive amounts in the base currency

**Statement:** If a monthly limit is not greater than zero, then the Finance Tracker shall refuse the monthly limit.
**Rationale:** A limit of zero or less is not a plan; a category without a limit is simply tracked.
**Depends on:** REQ-158, REQ-159

#### Acceptance criteria

- **AC-160-1:** WHEN a person sets a monthly limit of 0.00 EUR THEN the Finance Tracker SHALL refuse the monthly limit
- **AC-160-2:** WHEN a person sets a monthly limit of 0.01 EUR THEN the Finance Tracker SHALL NOT refuse the monthly limit

### REQ-161: Limits only on expense categories

**Statement:** If a person sets a monthly limit on an income category, then the Finance Tracker shall refuse the monthly limit.
**Rationale:** Budgets plan spending, not earning.
**Depends on:** REQ-158, REQ-159

#### Acceptance criteria

- **AC-161-1:** WHEN a person sets a monthly limit on the income category "Salary" THEN the Finance Tracker SHALL refuse the monthly limit

### REQ-162: Change or remove a limit

**Statement:** When the monthly limit of a category is changed or removed, the Finance Tracker shall apply the change from the current month onwards and keep the monthly limits of past months as they were.
**Rationale:** Adjusting the plan must not rewrite how past months compared with the plan they had.
**Depends on:** REQ-158, REQ-159

#### Acceptance criteria

- **AC-162-1:** WHEN the monthly limit of "Groceries" was 400.00 EUR since January 2026 AND it is changed to 450.00 EUR in March 2026 THEN the Finance Tracker SHALL show a monthly limit of 400.00 EUR for February 2026 AND 450.00 EUR for March 2026
- **AC-162-2:** WHEN the monthly limit of "Groceries" is removed in March 2026 THEN the Finance Tracker SHALL show no monthly limit for March 2026 AND SHALL keep the monthly limit of February 2026

### REQ-163: Spending of a month

**Statement:** The Finance Tracker shall count in the spending of a month every transaction dated in that calendar month.
**Rationale:** Budgets are monthly, and a transaction belongs to the month of its date, whenever it was recorded.
**Depends on:** REQ-110

#### Acceptance criteria

- **AC-163-1:** WHEN an expense is dated 31 March 2026 THEN the Finance Tracker SHALL count it in the spending of March 2026
- **AC-163-2:** WHEN an expense is dated 1 April 2026 THEN the Finance Tracker SHALL NOT count it in the spending of March 2026

### REQ-164: Household spending

**Statement:** The Finance Tracker shall count in a household category's spending of a month the converted amounts for the household of all expenses less all refunds that count for the household in that category, with shared expenses and shared refunds at their full amount, together with the totals kept for that category and month from deleted profiles.
**Rationale:** The household budget compares everything the household spent in a category with its limit.
**Depends on:** REQ-077, REQ-098, REQ-116, REQ-128, REQ-163

#### Acceptance criteria

- **AC-164-1:** WHEN in March 2026 Ana has expenses of 120.00 EUR and Bo has expenses of 80.00 EUR and a refund of 20.00 EUR in the household category "Groceries", all counting for the household THEN the Finance Tracker SHALL count 180.00 EUR of household spending in "Groceries" for March 2026
- **AC-164-2:** WHEN Ana pays a shared expense of 60.00 EUR in "Groceries" shared equally with Bo THEN the Finance Tracker SHALL count 60.00 EUR of household spending in "Groceries"
- **AC-164-3:** WHEN Bo has an expense in "Groceries" in an account that does not take part in the household THEN the Finance Tracker SHALL NOT count it in household spending

### REQ-165: Personal spending

**Statement:** The Finance Tracker shall count in a category's personal spending of a month the converted amounts in the person's personal base currency of the person's expenses less their refunds in that category, with shared expenses and shared refunds counted only as the person's own share.
**Rationale:** The personal budget compares what the person themselves spent in a category with their limit.
**Depends on:** REQ-097, REQ-116, REQ-141, REQ-142, REQ-163

#### Acceptance criteria

- **AC-165-1:** WHEN Ana has expenses of 50.00 EUR and a refund of 10.00 EUR in the personal category "Shopping" in March 2026 THEN the Finance Tracker SHALL count 40.00 EUR of personal spending in "Shopping" for March 2026
- **AC-165-2:** WHEN Ana has an expense of 30.00 EUR in the household category "Groceries" that is not shared AND has a share of 15.00 EUR in a shared expense paid by Bo in "Groceries" THEN the Finance Tracker SHALL count 45.00 EUR of Ana's personal spending in "Groceries"

### REQ-166: Uncategorised household spending

**Statement:** The Finance Tracker shall show the household's uncategorised spending of a month apart from its categories, with no monthly limit.
**Rationale:** The household sees all its spending while members still have to choose household categories.
**Depends on:** REQ-094, REQ-164

#### Acceptance criteria

- **AC-166-1:** WHEN an expense of 25.00 EUR counts for the household as uncategorised in March 2026 THEN the Finance Tracker SHALL show 25.00 EUR of uncategorised spending for March 2026 AND SHALL NOT count it in any household category

### REQ-167: Available and remaining amounts

**Statement:** The Finance Tracker shall show, for each category with a monthly limit in a month, the available amount as the monthly limit plus the carried amount, and the remaining amount as the available amount less the spending.
**Rationale:** People see at a glance how much they may still spend in the category this month.
**Depends on:** REQ-158, REQ-159, REQ-164, REQ-165, REQ-169

#### Acceptance criteria

- **AC-167-1:** WHEN "Groceries" has a monthly limit of 400.00 EUR, a carried amount of 50.00 EUR and spending of 300.00 EUR in March 2026 THEN the Finance Tracker SHALL show an available amount of 450.00 EUR AND a remaining amount of 150.00 EUR
- **AC-167-2:** WHEN "Groceries" has an available amount of 400.00 EUR and spending of 430.00 EUR THEN the Finance Tracker SHALL show a remaining amount of -30.00 EUR

### REQ-168: Switch carry-over on or off

**Statement:** When the person who may set a category's monthly limit switches carry-over on or off for that category, the Finance Tracker shall apply the switch from the current month onwards.
**Rationale:** The household, and each person, decides per category whether what is left over carries into the next month.
**Depends on:** REQ-158, REQ-159

#### Acceptance criteria

- **AC-168-1:** WHEN an administrator switches carry-over on for the household category "Groceries" in March 2026 THEN the Finance Tracker SHALL apply carry-over to "Groceries" in the household budget from March 2026 onwards
- **AC-168-2:** WHEN a member who is not an administrator switches carry-over on for a household category in the household budget THEN the Finance Tracker SHALL NOT apply it

### REQ-169: Carried amount

**Statement:** While carry-over is on for a category in a month, the Finance Tracker shall carry the remaining amount of that month, whether positive or negative, into the next month as its carried amount.
**Rationale:** Unspent money stays available later, and overspending is made up for later.
**Depends on:** REQ-167, REQ-168

#### Acceptance criteria

- **AC-169-1:** WHEN carry-over is on for "Groceries" AND its remaining amount for March 2026 is 50.00 EUR AND its monthly limit for April 2026 is 400.00 EUR THEN the Finance Tracker SHALL show an available amount of 450.00 EUR for April 2026
- **AC-169-2:** WHEN carry-over is on for "Groceries" AND its remaining amount for March 2026 is -30.00 EUR AND its monthly limit for April 2026 is 400.00 EUR THEN the Finance Tracker SHALL show an available amount of 370.00 EUR for April 2026
- **AC-169-3:** WHEN carry-over is on for "Groceries" with a monthly limit of 400.00 EUR AND its spending is 380.00 EUR in March 2026 and 390.00 EUR in April 2026 THEN the Finance Tracker SHALL show an available amount of 430.00 EUR for May 2026
- **AC-169-4:** WHEN carry-over is off for "Groceries" in March 2026 AND its remaining amount for March 2026 is 50.00 EUR THEN the Finance Tracker SHALL show a carried amount of 0.00 EUR for April 2026

### REQ-170: Warning near the limit

**Statement:** When a category's spending in the current month reaches 80% of its available amount for the first time in that month, the Finance Tracker shall send a budget warning saying so.
**Rationale:** People can still change course before the limit is reached.
**Depends on:** REQ-167

#### Acceptance criteria

- **AC-170-1:** WHEN the available amount of "Groceries" in the current month is 400.00 EUR AND its spending rises from 310.00 EUR to 320.00 EUR THEN the Finance Tracker SHALL send a budget warning that 80% of the available amount has been reached
- **AC-170-2:** WHEN the available amount of "Groceries" in the current month is 400.00 EUR AND its spending rises from 300.00 EUR to 319.99 EUR THEN the Finance Tracker SHALL NOT send a budget warning
- **AC-170-3:** WHEN a budget warning for 80% of "Groceries" was sent in the current month AND the spending falls below 80% and reaches it again in the same month THEN the Finance Tracker SHALL NOT send another budget warning for 80%

### REQ-171: Warning over the limit

**Statement:** When a category's spending in the current month exceeds its available amount for the first time in that month, the Finance Tracker shall send a budget warning saying so.
**Rationale:** People learn at once that they have overspent.
**Depends on:** REQ-167

#### Acceptance criteria

- **AC-171-1:** WHEN the available amount of "Groceries" in the current month is 400.00 EUR AND its spending rises from 395.00 EUR to 400.01 EUR THEN the Finance Tracker SHALL send a budget warning that the available amount has been exceeded
- **AC-171-2:** WHEN the available amount of "Groceries" in the current month is 400.00 EUR AND its spending rises from 395.00 EUR to 400.00 EUR THEN the Finance Tracker SHALL NOT send a budget warning that the available amount has been exceeded

### REQ-172: Warnings only for the current month

**Statement:** The Finance Tracker shall not send a budget warning for a month other than the current month.
**Rationale:** A warning helps only while there is still time to act; a change to a past month is visible in its budget.
**Depends on:** REQ-170, REQ-171

#### Acceptance criteria

- **AC-172-1:** WHEN in April 2026 a person records an expense dated 20 March 2026 that takes the spending of "Groceries" for March 2026 over its available amount THEN the Finance Tracker SHALL NOT send a budget warning

### REQ-173: Who gets a budget warning

**Statement:** The Finance Tracker shall send a budget warning of the household budget by email to every member of the household, and a budget warning of a personal budget by email only to its person.
**Rationale:** The whole household shares its budget, while a personal budget is private.
**Depends on:** REQ-170, REQ-171

#### Acceptance criteria

- **AC-173-1:** WHEN a budget warning of the household budget of a household with 3 members is sent THEN the Finance Tracker SHALL send it by email to all 3 members
- **AC-173-2:** WHEN a budget warning of Ana's personal budget is sent THEN the Finance Tracker SHALL send it by email to Ana only

### REQ-174: Who sees a budget

**Statement:** The Finance Tracker shall show the household budget, with each category's monthly limit, carried amount, available amount, spending and remaining amount, to every member of the household, and a personal budget only to its person.
**Rationale:** Members see the household's totals per category but never another member's transactions or personal budget.
**Depends on:** REQ-074, REQ-164, REQ-165, REQ-167

#### Acceptance criteria

- **AC-174-1:** WHEN Bo, a member who is not an administrator, looks at the household budget THEN the Finance Tracker SHALL show Bo the monthly limit, carried amount, available amount, spending and remaining amount of every household category AND SHALL NOT show Bo the transactions of other members
- **AC-174-2:** WHEN Bo looks for Ana's personal budget THEN the Finance Tracker SHALL NOT show it to Bo

### REQ-175: Budget of a deleted category

**Statement:** When a category with a monthly limit is deleted, the Finance Tracker shall remove its monthly limits, carry-over and carried amounts, including those of past months.
**Rationale:** The category's transactions now count in the replacement category, which keeps its own budget.
**Depends on:** REQ-089, REQ-158, REQ-159

#### Acceptance criteria

- **AC-175-1:** WHEN the category "Shopping" with a monthly limit of 100.00 EUR is deleted with "Other expenses" as the replacement category, which has a monthly limit of 200.00 EUR THEN the Finance Tracker SHALL remove the monthly limit of "Shopping" AND SHALL keep the monthly limit of 200.00 EUR on "Other expenses" AND SHALL count the moved transactions in the spending of "Other expenses"

### REQ-176: Personal limits on household categories move when leaving

**Statement:** When a person's membership of a household ends, the Finance Tracker shall move every monthly limit of the person's personal budget on a household category, with its carry-over and carried amount, to the personal category of the same name and category kind.
**Rationale:** The person's personal budget continues without a gap after they leave.
**Depends on:** REQ-047, REQ-049, REQ-095, REQ-159

#### Acceptance criteria

- **AC-176-1:** WHEN Bo's personal budget has a monthly limit of 300.00 EUR with carry-over on the household category "Groceries" AND Bo has no personal category "Groceries" AND Bo leaves the household THEN the Finance Tracker SHALL apply a monthly limit of 300.00 EUR with carry-over and the same carried amount to Bo's personal category "Groceries"

### REQ-177: An existing personal limit wins

**Statement:** If the personal category to which a limit on a household category would move already has a monthly limit of its own, then the Finance Tracker shall keep the personal category's own monthly limit and carry-over and drop the moved one.
**Rationale:** The person's own plan for their category stays as they set it.
**Depends on:** REQ-176

#### Acceptance criteria

- **AC-177-1:** WHEN Bo's personal budget has a monthly limit of 300.00 EUR on the household category "Groceries" AND Bo's personal category "Groceries" has a monthly limit of 250.00 EUR AND Bo leaves the household THEN the Finance Tracker SHALL keep the monthly limit of 250.00 EUR on Bo's personal category "Groceries"

### REQ-178: Personal limits on household categories need membership

**Statement:** While a person is not a member of a household, the Finance Tracker shall not let the person set a monthly limit on that household's categories.
**Rationale:** Household categories are available only to the household's members.
**Depends on:** REQ-159

#### Acceptance criteria

- **AC-178-1:** WHEN Bo has left the household "Home" AND Bo sets a monthly limit on a household category of "Home" THEN the Finance Tracker SHALL NOT apply it

### REQ-179: Categories without a limit are still tracked

**Statement:** The Finance Tracker shall show the spending of a month for every expense category of a budget, including categories without a monthly limit.
**Rationale:** People see where all their money goes, not only where they planned it.
**Depends on:** REQ-164, REQ-165

#### Acceptance criteria

- **AC-179-1:** WHEN the household category "Health" has no monthly limit AND its spending in March 2026 is 45.00 EUR THEN the Finance Tracker SHALL show 45.00 EUR of spending in "Health" for March 2026 without an available or remaining amount

### REQ-180: Budget follows changed transactions

**Statement:** When a transaction counting in a budget is recorded, changed or deleted, the Finance Tracker shall recalculate the spending, remaining amounts and carried amounts of every month it affects.
**Rationale:** Budgets always show the transactions as they are now.
**Depends on:** REQ-125, REQ-126, REQ-167, REQ-169

#### Acceptance criteria

- **AC-180-1:** WHEN carry-over is on for "Groceries" AND an expense of 20.00 EUR dated in March 2026 is deleted in April 2026 THEN the Finance Tracker SHALL show the spending of March 2026 20.00 EUR lower AND the carried amount into April 2026 20.00 EUR higher
