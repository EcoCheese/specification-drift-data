---
feature: accounts
requirements: [REQ-058, REQ-059, REQ-060, REQ-061, REQ-062, REQ-063, REQ-064, REQ-065, REQ-066, REQ-067, REQ-068, REQ-069, REQ-070, REQ-071, REQ-072, REQ-073, REQ-074, REQ-075, REQ-076, REQ-077, REQ-078, REQ-079]
depends_on_features: [personal-space, household-membership]
---

# Accounts

A person keeps their money in accounts in their personal space: cash, bank accounts, cards, savings, and debts such as credit cards and loans. This feature covers creating, changing, closing and deleting accounts, their balances, keeping them private, and the participation of a member's accounts in their household.

### REQ-058: Create an account

**Statement:** When a person creates an account with a name, an account kind, a currency, an opening balance and an opening date, the Finance Tracker shall create the account in the person's personal space.
**Rationale:** Every amount a person records belongs to one of their accounts.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-058-1:** WHEN a person creates an account named "Wallet" of the account kind cash in "EUR" with an opening balance of 50.00 EUR on 1 March 2026 THEN the Finance Tracker SHALL create that account in the person's personal space
- **AC-058-2:** WHEN a person creates an account without a currency THEN the Finance Tracker SHALL NOT create the account

### REQ-059: Account name length

**Statement:** If an account name is shorter than 1 character or longer than 50 characters, then the Finance Tracker shall refuse the name.
**Rationale:** A person must always see a name, and a name must fit wherever it is shown.
**Depends on:** none

#### Acceptance criteria

- **AC-059-1:** WHEN a person sets an empty account name THEN the Finance Tracker SHALL refuse the name
- **AC-059-2:** WHEN a person sets an account name of 51 characters THEN the Finance Tracker SHALL refuse the name
- **AC-059-3:** WHEN a person sets an account name of 50 characters THEN the Finance Tracker SHALL NOT refuse the name

### REQ-060: Unique account names

**Statement:** If a person sets an account name that another of their own accounts already has, then the Finance Tracker shall refuse the name.
**Rationale:** A person tells their accounts apart by name.
**Depends on:** REQ-058

#### Acceptance criteria

- **AC-060-1:** WHEN a person sets the account name "Wallet" AND another of the person's accounts is named "Wallet" THEN the Finance Tracker SHALL refuse the name
- **AC-060-2:** WHEN a person sets the account name "Wallet" AND only an account of another person is named "Wallet" THEN the Finance Tracker SHALL NOT refuse the name

### REQ-061: Account kinds

**Statement:** The Finance Tracker shall offer exactly these account kinds: cash, bank account, card, credit card, savings and loan.
**Rationale:** The account kind helps a person find and group their accounts.
**Depends on:** none

#### Acceptance criteria

- **AC-061-1:** WHEN a person chooses the account kind of an account THEN the Finance Tracker SHALL offer cash, bank account, card, credit card, savings and loan AND SHALL NOT offer any other account kind

### REQ-062: Negative balances

**Statement:** The Finance Tracker shall allow the balance of an account of any account kind to be negative.
**Rationale:** Debts are accounts with negative balances, and an overdrawn bank account or a wrongly entered cash account must still be recordable; the account kind is a label only.
**Depends on:** REQ-063

#### Acceptance criteria

- **AC-062-1:** WHEN a person records a transaction that makes the balance of an account of the account kind cash negative THEN the Finance Tracker SHALL record the transaction
- **AC-062-2:** WHEN a person creates an account of the account kind loan with an opening balance of -10000.00 EUR THEN the Finance Tracker SHALL create the account

### REQ-063: Balance

**Statement:** The Finance Tracker shall show as the balance of an account on a day its opening balance plus the effect of all its transactions dated on or before that day.
**Rationale:** The balance tells a person how much they have, or owe, in the account at any time.
**Depends on:** REQ-058

#### Acceptance criteria

- **AC-063-1:** WHEN an account has an opening balance of 100.00 EUR on 1 March 2026, a transaction adding 50.00 EUR on 2 March 2026 and a transaction subtracting 30.00 EUR on 3 March 2026 THEN the Finance Tracker SHALL show its balance on 3 March 2026 as 120.00 EUR
- **AC-063-2:** WHEN an account has an opening balance of 100.00 EUR on 1 March 2026 and a transaction adding 50.00 EUR on 4 March 2026 THEN the Finance Tracker SHALL show its balance on 3 March 2026 as 100.00 EUR

### REQ-064: Change an account

**Statement:** When a person changes the name, the account kind or the opening balance of their account, the Finance Tracker shall change it.
**Rationale:** A person can correct an account or rename it as their arrangements change.
**Depends on:** REQ-058

#### Acceptance criteria

- **AC-064-1:** WHEN a person changes the opening balance of their account from 100.00 EUR to 80.00 EUR THEN the Finance Tracker SHALL change the opening balance AND SHALL show every balance of the account 20.00 EUR lower

### REQ-065: Account currency is fixed

**Statement:** The Finance Tracker shall not change the currency of an account after the account is created.
**Rationale:** Every transaction of the account is in its currency.
**Depends on:** REQ-058

#### Acceptance criteria

- **AC-065-1:** WHEN a person tries to change the currency of their account THEN the Finance Tracker SHALL NOT change the currency

### REQ-066: Change the opening date

**Statement:** When a person changes the opening date of their account to a date on or before the date of its earliest transaction, the Finance Tracker shall change the opening date.
**Rationale:** A person can move the start of an account as long as no transaction falls before it.
**Depends on:** REQ-058

#### Acceptance criteria

- **AC-066-1:** WHEN the earliest transaction of an account is dated 10 March 2026 AND the person changes its opening date to 10 March 2026 THEN the Finance Tracker SHALL change the opening date

### REQ-067: Opening date not after the earliest transaction

**Statement:** If a person changes the opening date of their account to a date after the date of its earliest transaction, then the Finance Tracker shall refuse the change.
**Rationale:** No transaction of an account may be dated before its opening date.
**Depends on:** REQ-066

#### Acceptance criteria

- **AC-067-1:** WHEN the earliest transaction of an account is dated 10 March 2026 AND the person changes its opening date to 11 March 2026 THEN the Finance Tracker SHALL refuse the change

### REQ-068: No transaction before the opening date

**Statement:** If a person records a transaction dated before the opening date of its account, then the Finance Tracker shall refuse the transaction.
**Rationale:** The opening balance already contains everything before the opening date.
**Depends on:** REQ-058

#### Acceptance criteria

- **AC-068-1:** WHEN an account has the opening date 1 March 2026 AND a person records a transaction in it dated 28 February 2026 THEN the Finance Tracker SHALL refuse the transaction
- **AC-068-2:** WHEN an account has the opening date 1 March 2026 AND a person records a transaction in it dated 1 March 2026 THEN the Finance Tracker SHALL record the transaction

### REQ-069: Close an account

**Statement:** When a person closes their account, the Finance Tracker shall make it a closed account with the day of closing as its closing date.
**Rationale:** An account the person no longer uses keeps its history without getting in the way.
**Depends on:** REQ-058

#### Acceptance criteria

- **AC-069-1:** WHEN a person closes their account on 31 May 2026 THEN the Finance Tracker SHALL make it a closed account with the closing date 31 May 2026 AND SHALL keep all its transactions

### REQ-070: No new transactions in a closed account

**Statement:** While an account is a closed account, the Finance Tracker shall refuse to record a transaction in it.
**Rationale:** A closed account is no longer in use.
**Depends on:** REQ-069

#### Acceptance criteria

- **AC-070-1:** WHEN a person records a transaction in a closed account THEN the Finance Tracker SHALL refuse the transaction
- **AC-070-2:** WHEN a person records a transaction in an account that was closed and has been reopened THEN the Finance Tracker SHALL record the transaction

### REQ-071: Reopen an account

**Statement:** When a person reopens their closed account, the Finance Tracker shall make it an account that is not closed and has no closing date.
**Rationale:** A person may start using an account again.
**Depends on:** REQ-069

#### Acceptance criteria

- **AC-071-1:** WHEN a person reopens their closed account THEN the Finance Tracker SHALL make it an account that is not closed AND SHALL remove its closing date

### REQ-072: Delete an account without transactions

**Statement:** When a person deletes their account that has no transactions, the Finance Tracker shall permanently delete the account.
**Rationale:** An account created by mistake can be removed completely.
**Depends on:** REQ-058

#### Acceptance criteria

- **AC-072-1:** WHEN a person deletes their account that has no transactions THEN the Finance Tracker SHALL permanently delete the account

### REQ-073: Keep an account that has transactions

**Statement:** If a person deletes their account that has a transaction, then the Finance Tracker shall refuse to delete the account.
**Rationale:** Deleting it would rewrite every past figure the account counts in; closing it keeps its history.
**Depends on:** REQ-072

#### Acceptance criteria

- **AC-073-1:** WHEN a person deletes their account that has 1 transaction THEN the Finance Tracker SHALL refuse to delete the account

### REQ-074: Accounts are private

**Statement:** The Finance Tracker shall not show a person's accounts or their transactions to any other person.
**Rationale:** A person's own accounts and transactions stay private from everyone else, including the administrators of their household.
**Depends on:** REQ-058

#### Acceptance criteria

- **AC-074-1:** WHEN an administrator of a household looks at the household AND a member's account takes part in it THEN the Finance Tracker SHALL NOT show the administrator that account or its transactions
- **AC-074-2:** WHEN a person looks at their own accounts THEN the Finance Tracker SHALL show the person all their accounts and their transactions

### REQ-075: Add an account to the household

**Statement:** When a member adds one of their accounts to their household, the Finance Tracker shall start the participation of that account in the household on that day.
**Rationale:** A member chooses which part of their money they share with the household.
**Depends on:** REQ-040, REQ-058

#### Acceptance criteria

- **AC-075-1:** WHEN a member adds their account to their household on 10 March 2026 THEN the Finance Tracker SHALL start the participation of that account in the household on 10 March 2026

### REQ-076: Withdraw an account from the household

**Statement:** When a member withdraws one of their accounts from their household, the Finance Tracker shall end the participation of that account in the household on that day.
**Rationale:** A member can stop sharing an account at any time without rewriting the past.
**Depends on:** REQ-075

#### Acceptance criteria

- **AC-076-1:** WHEN a member withdraws their account from their household on 20 March 2026 THEN the Finance Tracker SHALL end the participation of that account in the household on 20 March 2026

### REQ-077: Count transactions by participation

**Statement:** The Finance Tracker shall count a transaction for a household only if it is dated on a day of a participation of its account in that household.
**Rationale:** Adding or withdrawing an account never changes the household's past figures.
**Depends on:** REQ-075, REQ-076

#### Acceptance criteria

- **AC-077-1:** WHEN an account's participation started on 10 March 2026 AND a transaction of it is dated 10 March 2026 THEN the Finance Tracker SHALL count the transaction for the household
- **AC-077-2:** WHEN an account's participation started on 10 March 2026 AND a transaction of it is dated 9 March 2026 THEN the Finance Tracker SHALL NOT count the transaction for the household
- **AC-077-3:** WHEN an account's participation ended on 20 March 2026 AND a transaction of it is dated 19 March 2026 THEN the Finance Tracker SHALL count the transaction for the household
- **AC-077-4:** WHEN an account's participation ended on 20 March 2026 AND a transaction of it is dated 20 March 2026 THEN the Finance Tracker SHALL NOT count the transaction for the household

### REQ-078: Leaving the household ends participation

**Statement:** When a person's membership of a household ends, the Finance Tracker shall end the participation of all the person's accounts in that household on that day.
**Rationale:** Only members' accounts take part in a household.
**Depends on:** REQ-047, REQ-049, REQ-076

#### Acceptance criteria

- **AC-078-1:** WHEN a member with 2 accounts taking part in their household leaves it on 20 March 2026 THEN the Finance Tracker SHALL end the participation of both accounts in the household on 20 March 2026
- **AC-078-2:** WHEN an administrator removes a member with 1 account taking part in the household on 20 March 2026 THEN the Finance Tracker SHALL end the participation of that account on 20 March 2026

### REQ-079: No participation on joining

**Statement:** When a person becomes a member of a household, the Finance Tracker shall not start the participation of any of the person's accounts in it.
**Rationale:** The member decides which accounts to share; nothing is shared without their choice.
**Depends on:** REQ-040, REQ-054, REQ-075

#### Acceptance criteria

- **AC-079-1:** WHEN a person with 3 accounts accepts an invitation to a household THEN the Finance Tracker SHALL NOT start the participation of any of the 3 accounts in the household
- **AC-079-2:** WHEN the last member of an archived household restores it THEN the Finance Tracker SHALL NOT start the participation of any of the person's accounts in the household
