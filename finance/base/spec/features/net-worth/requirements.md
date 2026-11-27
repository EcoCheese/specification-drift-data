---
feature: net-worth
requirements: [REQ-211, REQ-212, REQ-213, REQ-214, REQ-215, REQ-216, REQ-217, REQ-218, REQ-219]
depends_on_features: [personal-space, household-membership, accounts, currency-conversion, transactions, shared-expenses]
---

# Net worth

Every person follows their own net worth in their personal base currency: what their accounts hold and owe, plus what other members owe them, less what they owe other members. The Finance Tracker shows today's net worth with its breakdown and its value at the end of every past month, only to the person themselves.

### REQ-211: Today's net worth

**Statement:** The Finance Tracker shall show a person their net worth today as the sum of the converted balances of their accounts that count on that day, plus the member balances other members owe them, less the member balances they owe other members, in their personal base currency.
**Rationale:** A person sees in one figure how much they have, including debts such as loans and what is owed between members.
**Depends on:** REQ-063, REQ-138, REQ-212, REQ-213, REQ-214

#### Acceptance criteria

- **AC-211-1:** WHEN Ana's personal base currency is "EUR" AND Ana's accounts have balances of 2000.00 EUR, 500.00 EUR and -10000.00 EUR AND Bo owes Ana 25.00 EUR AND Ana owes Cy 15.00 EUR THEN the Finance Tracker SHALL show Ana a net worth of -7490.00 EUR

### REQ-212: Accounts that count

**Statement:** The Finance Tracker shall count an account in net worth on a day only if the day is on or after the account's opening date and, for a closed account, before its closing date.
**Rationale:** An account has no balance before it was opened, and a closed account no longer holds the person's money.
**Depends on:** REQ-058, REQ-069, REQ-071

#### Acceptance criteria

- **AC-212-1:** WHEN Ana's account has the opening date 10 March 2026 THEN the Finance Tracker SHALL NOT count it in Ana's net worth on 9 March 2026 AND SHALL count it on 10 March 2026
- **AC-212-2:** WHEN Ana's account was closed with the closing date 31 May 2026 THEN the Finance Tracker SHALL count it in Ana's net worth on 30 May 2026 AND SHALL NOT count it on 31 May 2026
- **AC-212-3:** WHEN Ana reopens an account that was closed THEN the Finance Tracker SHALL count it in Ana's net worth on every day from its opening date

### REQ-213: Exchange rate of net worth

**Statement:** The Finance Tracker shall convert balances and member balances for a person's net worth on a day at the automatic rate of that day, and for today at the latest published rate.
**Rationale:** Past values reflect what the money was worth then and do not move with today's rates.
**Depends on:** REQ-102

#### Acceptance criteria

- **AC-213-1:** WHEN Ana's personal base currency is "EUR" AND Ana's "USD" account had a balance of 1000.00 USD on 31 March 2026 AND the automatic rate from "USD" to "EUR" for 31 March 2026 is 0.9 THEN the Finance Tracker SHALL count 900.00 EUR for that account in Ana's net worth at the end of March 2026
- **AC-213-2:** WHEN the latest published rate from "USD" to "EUR" is 0.95 THEN the Finance Tracker SHALL still count 900.00 EUR for that account in Ana's net worth at the end of March 2026

### REQ-214: Member balances of a former member

**Statement:** When a person's membership of a household ends, the Finance Tracker shall keep counting each of the person's member balances in that household in their net worth at its amount on the day the membership ended, until the other member records a settlement with the person.
**Rationale:** Money still owed when a person leaves is part of what they have, even though they can no longer see or settle it themselves; once the remaining member settles with them, the matter is closed for them.
**Depends on:** REQ-047, REQ-049, REQ-138, REQ-152, REQ-153

#### Acceptance criteria

- **AC-214-1:** WHEN Bo owes Ana 25.00 EUR AND Ana leaves the household on 10 April 2026 THEN the Finance Tracker SHALL count 25.00 EUR as owed by Bo in Ana's net worth on 10 April 2026 and every later day
- **AC-214-2:** WHEN Bo owed Ana 25.00 EUR when Ana left the household AND Bo then deletes a shared expense in which Ana had a share THEN the Finance Tracker SHALL still count 25.00 EUR as owed by Bo in Ana's net worth
- **AC-214-3:** WHEN Bo owed Ana 100.00 EUR when Ana left the household AND Bo records a settlement of 40.00 EUR to Ana on 20 April 2026 THEN the Finance Tracker SHALL NOT count anything owed by Bo in Ana's net worth from 20 April 2026
- **AC-214-4:** WHEN Bo owes Ana 25.00 EUR AND Ana leaves the household THEN the Finance Tracker SHALL still count the 25.00 EUR as owed by Bo in Bo's net worth while Bo is a member

### REQ-215: Pending settlements count as paid for the payer

**Statement:** While a settlement is waiting for confirmation, the Finance Tracker shall count it in the payer's net worth as already reducing what the payer owes the receiver.
**Rationale:** The payer's account has already gone down, so paying must not make the payer look poorer while waiting.
**Depends on:** REQ-147, REQ-211

#### Acceptance criteria

- **AC-215-1:** WHEN Bo owes Ana 25.00 EUR AND Bo records a settlement of 25.00 EUR to Ana from a "EUR" account that is waiting for confirmation THEN the Finance Tracker SHALL show Bo's net worth unchanged by the settlement
- **AC-215-2:** WHEN Bo's settlement of 25.00 EUR to Ana is waiting for confirmation THEN the Finance Tracker SHALL still count the 25.00 EUR as owed by Bo in Ana's net worth

### REQ-216: Net worth history

**Statement:** The Finance Tracker shall show a person their net worth at the end of every month that ended since their personal space was created.
**Rationale:** A person follows how their net worth develops over time.
**Depends on:** REQ-001, REQ-211, REQ-213

#### Acceptance criteria

- **AC-216-1:** WHEN Ana's personal space was created on 15 January 2026 AND today is 4 April 2026 THEN the Finance Tracker SHALL show Ana's net worth at the end of January, February and March 2026
- **AC-216-2:** WHEN Ana's personal space was created on 15 January 2026 THEN the Finance Tracker SHALL NOT show a net worth at the end of December 2025

### REQ-217: History follows changed transactions

**Statement:** When a transaction is recorded, changed or deleted, the Finance Tracker shall recalculate the person's net worth on every day it affects.
**Rationale:** Net worth always shows the transactions as they are now; unlike a report, it is not a record of the past.
**Depends on:** REQ-125, REQ-126, REQ-216

#### Acceptance criteria

- **AC-217-1:** WHEN Ana's net worth at the end of February 2026 was 3000.00 EUR AND Ana records an expense of 40.00 EUR dated 10 February 2026 in a "EUR" account THEN the Finance Tracker SHALL show Ana's net worth at the end of February 2026 as 2960.00 EUR

### REQ-218: Breakdown of today's net worth

**Statement:** The Finance Tracker shall show with today's net worth the converted balance of each account that counts and each member balance that counts.
**Rationale:** A person sees what their net worth is made of.
**Depends on:** REQ-211

#### Acceptance criteria

- **AC-218-1:** WHEN Ana's net worth today is made of the accounts "Bank" and "Mortgage" and the member balance with Bo THEN the Finance Tracker SHALL show the converted balance of "Bank", the converted balance of "Mortgage" and the member balance with Bo

### REQ-219: Net worth is private

**Statement:** The Finance Tracker shall show a person's net worth only to that person.
**Rationale:** A person's net worth is part of their own finances, private from everyone else, including the administrators of their household.
**Depends on:** REQ-211

#### Acceptance criteria

- **AC-219-1:** WHEN Cy, an administrator of Ana's household, tries to see Ana's net worth THEN the Finance Tracker SHALL NOT show it to Cy
