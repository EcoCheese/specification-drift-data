---
feature: recurring-payments
requirements: [REQ-181, REQ-182, REQ-183, REQ-184, REQ-185, REQ-186, REQ-187, REQ-188, REQ-189, REQ-190, REQ-191, REQ-192, REQ-193, REQ-194, REQ-195, REQ-196, REQ-197, REQ-198]
depends_on_features: [personal-space, household-membership, accounts, categories, currency-conversion, transactions, shared-expenses]
---

# Recurring payments

Regular payments such as rent, subscriptions, salary or a monthly transfer to savings are set up once as recurring payments, and the Finance Tracker records each occurrence on its due date as an ordinary transaction. A recurring expense can be shared, so that rent split between members is shared the same way every month.

### REQ-181: Create a recurring payment

**Statement:** When a person creates a recurring payment with a transaction kind, the details of the transaction and a schedule, the Finance Tracker shall create the recurring payment in the person's personal space.
**Rationale:** Regular payments need to be set up only once.
**Depends on:** REQ-110, REQ-117

#### Acceptance criteria

- **AC-181-1:** WHEN Ana creates a recurring payment for an expense of 900.00 EUR from "Bank" in "Housing" every 1 month from 1 March 2026 THEN the Finance Tracker SHALL create the recurring payment in Ana's personal space

### REQ-182: Transaction kinds that recur

**Statement:** If a person creates a recurring payment for a refund or a settlement, then the Finance Tracker shall refuse the recurring payment.
**Rationale:** Only income, expenses and transfers happen on a regular schedule.
**Depends on:** REQ-181

#### Acceptance criteria

- **AC-182-1:** WHEN Ana creates a recurring payment for a refund THEN the Finance Tracker SHALL refuse the recurring payment
- **AC-182-2:** WHEN Ana creates a recurring payment for a settlement THEN the Finance Tracker SHALL refuse the recurring payment
- **AC-182-3:** WHEN Ana creates a recurring payment for a transfer of 200.00 EUR from "Bank" to "Savings" every 1 month THEN the Finance Tracker SHALL create the recurring payment

### REQ-183: Interval

**Statement:** If the interval of a recurring payment is not a whole number of days, weeks, months or years from 1 to 99, then the Finance Tracker shall refuse the recurring payment.
**Rationale:** Payments recur at regular intervals, from daily to once in many years.
**Depends on:** REQ-181

#### Acceptance criteria

- **AC-183-1:** WHEN Ana creates a recurring payment every 0 months THEN the Finance Tracker SHALL refuse the recurring payment
- **AC-183-2:** WHEN Ana creates a recurring payment every 100 weeks THEN the Finance Tracker SHALL refuse the recurring payment
- **AC-183-3:** WHEN Ana creates a recurring payment every 99 days THEN the Finance Tracker SHALL NOT refuse the recurring payment

### REQ-184: End of a recurring payment

**Statement:** Where a recurring payment has an end date or a number of occurrences, the Finance Tracker shall not record an occurrence due after the end date or beyond that number of occurrences.
**Rationale:** Payments such as an instalment plan stop after a known date or number of payments.
**Depends on:** REQ-186

#### Acceptance criteria

- **AC-184-1:** WHEN a recurring payment every 1 month from 1 March 2026 has the end date 1 May 2026 THEN the Finance Tracker SHALL record occurrences on 1 March, 1 April and 1 May 2026 AND SHALL NOT record one on 1 June 2026
- **AC-184-2:** WHEN a recurring payment every 1 month from 1 March 2026 has 2 occurrences THEN the Finance Tracker SHALL record occurrences on 1 March and 1 April 2026 AND SHALL NOT record one on 1 May 2026
- **AC-184-3:** WHEN a recurring payment has neither an end date nor a number of occurrences THEN the Finance Tracker SHALL keep recording occurrences until the recurring payment is deleted

### REQ-185: Due dates

**Statement:** The Finance Tracker shall set the due dates of a recurring payment at its start date and then once every interval, with monthly and yearly due dates on the day of the month of the start date, or on the last day of the month when that month has no such day.
**Rationale:** A payment due on the 31st must fall in every month, and must return to the 31st whenever the month has one.
**Depends on:** REQ-181, REQ-183

#### Acceptance criteria

- **AC-185-1:** WHEN a recurring payment every 1 month starts on 31 January 2026 THEN the Finance Tracker SHALL set its due dates on 31 January, 28 February, 31 March and 30 April 2026
- **AC-185-2:** WHEN a recurring payment every 2 weeks starts on Monday 2 March 2026 THEN the Finance Tracker SHALL set its due dates on 2 March, 16 March and 30 March 2026
- **AC-185-3:** WHEN a recurring payment every 1 year starts on 29 February 2028 THEN the Finance Tracker SHALL set its next due date on 28 February 2029

### REQ-186: Record an occurrence on its due date

**Statement:** When a due date of a recurring payment comes, the Finance Tracker shall record a transaction with the recurring payment's transaction kind, amount, accounts, category and note, dated on the due date.
**Rationale:** Regular payments appear without the person having to enter them.
**Depends on:** REQ-110, REQ-117, REQ-185

#### Acceptance criteria

- **AC-186-1:** WHEN the due date 1 April 2026 comes for Ana's recurring expense of 900.00 EUR from "Bank" in "Housing" THEN the Finance Tracker SHALL record an expense of 900.00 EUR in "Bank" in "Housing" dated 1 April 2026

### REQ-187: Catch up missed due dates

**Statement:** If a due date of a recurring payment passed without its occurrence being recorded, then the Finance Tracker shall record the occurrence as soon as it can, dated on the due date.
**Rationale:** No regular payment is lost when the Finance Tracker was unavailable on its due date.
**Depends on:** REQ-186

#### Acceptance criteria

- **AC-187-1:** WHEN the Finance Tracker was unavailable on 1 April 2026, a due date of Ana's recurring expense, AND becomes available on 2 April 2026 THEN the Finance Tracker SHALL record the occurrence dated 1 April 2026

### REQ-188: Occurrences are ordinary transactions

**Statement:** The Finance Tracker shall let the person change or delete a recorded occurrence like any other transaction without changing the recurring payment.
**Rationale:** A bill that varies, such as electricity, can be corrected when it arrives.
**Depends on:** REQ-125, REQ-126, REQ-186

#### Acceptance criteria

- **AC-188-1:** WHEN Ana changes the amount of the occurrence of 1 April 2026 of the recurring expense from 60.00 EUR to 72.30 EUR THEN the Finance Tracker SHALL change that occurrence AND SHALL record the occurrence of 1 May 2026 with 60.00 EUR

### REQ-189: Upcoming occurrences

**Statement:** The Finance Tracker shall show a person the occurrences of their recurring payments that are due in the next 30 days.
**Rationale:** People can see which regular payments are coming and plan for them.
**Depends on:** REQ-185

#### Acceptance criteria

- **AC-189-1:** WHEN today is 1 March 2026 AND Ana has recurring payments due on 15 March and 31 March 2026 THEN the Finance Tracker SHALL show Ana both occurrences as upcoming
- **AC-189-2:** WHEN today is 1 March 2026 AND Ana has a recurring payment due on 1 April 2026 THEN the Finance Tracker SHALL NOT show that occurrence as upcoming

### REQ-190: Change a recurring payment

**Statement:** When a person changes a recurring payment, the Finance Tracker shall apply the change to the occurrences recorded after the change and leave the occurrences already recorded unchanged.
**Rationale:** A new rent from next month must not rewrite the rent already paid.
**Depends on:** REQ-186

#### Acceptance criteria

- **AC-190-1:** WHEN Ana changes the amount of the recurring rent from 900.00 EUR to 950.00 EUR on 15 April 2026 THEN the Finance Tracker SHALL keep the occurrence of 1 April 2026 at 900.00 EUR AND SHALL record the occurrence of 1 May 2026 with 950.00 EUR

### REQ-191: Delete a recurring payment

**Statement:** When a person deletes a recurring payment, the Finance Tracker shall record no further occurrences of it and keep the occurrences already recorded.
**Rationale:** A cancelled subscription stops, but what was paid stays paid.
**Depends on:** REQ-186

#### Acceptance criteria

- **AC-191-1:** WHEN Ana deletes the recurring subscription on 15 April 2026 THEN the Finance Tracker SHALL keep the occurrence of 1 April 2026 AND SHALL NOT record an occurrence on 1 May 2026

### REQ-192: Share recurring expenses

**Statement:** When the Finance Tracker records an occurrence of a recurring expense that has sharing settings and counts for the household, the Finance Tracker shall share the occurrence with the sharing members and in the way the settings set.
**Rationale:** Shared rent or a shared subscription is shared the same way every time.
**Depends on:** REQ-129, REQ-133, REQ-134, REQ-135, REQ-186

#### Acceptance criteria

- **AC-192-1:** WHEN the occurrence of Ana's recurring rent of 900.00 EUR, set to be shared equally between Ana and Bo, is recorded in an account that takes part in the household THEN the Finance Tracker SHALL make it a shared expense with a share of 450.00 EUR for Ana and for Bo

### REQ-193: Skip occurrences in closed accounts

**Statement:** If an account of a recurring payment is a closed account on a due date, then the Finance Tracker shall not record the occurrence and shall send the person an email saying that it was skipped.
**Rationale:** A closed account takes no transactions, and the person learns that the recurring payment needs fixing.
**Depends on:** REQ-070, REQ-186

#### Acceptance criteria

- **AC-193-1:** WHEN the due date of Ana's recurring expense from the closed account "Old card" comes THEN the Finance Tracker SHALL NOT record the occurrence AND SHALL send Ana an email saying that it was skipped

### REQ-194: Drop sharing members who left

**Statement:** If a sharing member of a recurring expense is not a member of the household on a due date, then the Finance Tracker shall share the occurrence without that member, recalculating equal shares among the remaining sharing members and adding the member's exact or percentage share to the payer's share, and shall send the payer an email saying so.
**Rationale:** Nobody owes for an occurrence after they left, and nobody else owes more without agreeing to it.
**Depends on:** REQ-047, REQ-049, REQ-192

#### Acceptance criteria

- **AC-194-1:** WHEN Ana's recurring expense of 900.00 EUR is set to be shared equally between Ana, Bo and Cy AND Cy has left the household THEN the Finance Tracker SHALL share the occurrence with a share of 450.00 EUR for Ana and for Bo AND SHALL send Ana an email saying so
- **AC-194-2:** WHEN Ana's recurring expense of 900.00 EUR is set to be shared with Ana at 50%, Bo at 30% and Cy at 20% AND Cy has left the household THEN the Finance Tracker SHALL share the occurrence with a share of 630.00 EUR for Ana and 270.00 EUR for Bo

### REQ-195: Record unshared when sharing no longer fits

**Statement:** If an occurrence of a recurring expense with sharing settings does not count for the household on its due date, or no sharing member other than the payer remains in the household, then the Finance Tracker shall record the occurrence unshared and send the payer an email saying so.
**Rationale:** The payment still happened, but it can only be shared within the household.
**Depends on:** REQ-130, REQ-131, REQ-192

#### Acceptance criteria

- **AC-195-1:** WHEN Ana's recurring expense is set to be shared with Bo AND its account no longer takes part in the household THEN the Finance Tracker SHALL record the occurrence unshared AND SHALL send Ana an email saying so
- **AC-195-2:** WHEN Ana's recurring expense is set to be shared between Ana and Bo AND Bo has left the household THEN the Finance Tracker SHALL record the occurrence unshared

### REQ-196: Exact shares and a changing converted amount

**Statement:** If the exact shares set for a recurring expense do not add up to the converted amount for the household of an occurrence, then the Finance Tracker shall add the difference to the payer's share of that occurrence.
**Rationale:** An expense in another currency than the household's has a different converted amount every time, and the other members owe only what was agreed.
**Depends on:** REQ-135, REQ-192

#### Acceptance criteria

- **AC-196-1:** WHEN Ana's recurring expense of 100.00 USD is set to be shared with Ana at 45.00 EUR and Bo at 45.00 EUR AND an occurrence has the converted amount 92.00 EUR for the household THEN the Finance Tracker SHALL give Ana a share of 47.00 EUR AND Bo a share of 45.00 EUR

### REQ-197: Category of an occurrence

**Statement:** When the Finance Tracker records an occurrence, the Finance Tracker shall give it the category of the recurring payment if that category may be used for the occurrence, and otherwise the category of the same name and category kind that may be used, as for a transaction that starts or stops counting for the household.
**Rationale:** A recurring payment keeps working when its account starts or stops taking part in a household.
**Depends on:** REQ-091, REQ-092, REQ-093, REQ-094, REQ-096, REQ-186

#### Acceptance criteria

- **AC-197-1:** WHEN Ana's recurring expense has the personal category "Housing" AND its account now takes part in the household AND the household has the expense category "Housing" THEN the Finance Tracker SHALL record the occurrence in the household category "Housing"
- **AC-197-2:** WHEN Ana's recurring expense has the household category "Housing" AND its account no longer takes part in the household THEN the Finance Tracker SHALL record the occurrence in Ana's personal category "Housing", creating it if Ana has none

### REQ-198: Recurring payments are private

**Statement:** The Finance Tracker shall not show a person's recurring payments to any other person.
**Rationale:** Recurring payments are part of a person's own accounts; others see only the shared occurrences they take part in.
**Depends on:** REQ-074, REQ-181

#### Acceptance criteria

- **AC-198-1:** WHEN Ana has a recurring rent shared with Bo AND Bo looks at the household THEN the Finance Tracker SHALL NOT show Bo the recurring payment AND SHALL show Bo the shared expenses recorded from it
