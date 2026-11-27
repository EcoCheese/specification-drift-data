---
feature: transactions
requirements: [REQ-110, REQ-111, REQ-112, REQ-113, REQ-114, REQ-115, REQ-116, REQ-117, REQ-118, REQ-119, REQ-120, REQ-121, REQ-122, REQ-123, REQ-124, REQ-125, REQ-126, REQ-127, REQ-128]
depends_on_features: [personal-space, household-membership, accounts, categories, currency-conversion]
---

# Transactions

A person records the money that moves through their accounts: income, expenses, refunds, and transfers between their own accounts. An income or an expense can be split across several categories. This feature covers recording, splitting, changing and deleting transactions, their effect on balances, and what a household keeps of a deleted person's transactions.

### REQ-110: Record an income, an expense or a refund

**Statement:** When a person records an income, an expense or a refund with an amount, a date, one of their accounts and a category, the Finance Tracker shall record the transaction in that account.
**Rationale:** Recording what comes in and goes out is the base of every budget, report and balance.
**Depends on:** REQ-058, REQ-080

#### Acceptance criteria

- **AC-110-1:** WHEN a person records an expense of 42.50 EUR dated 5 March 2026 in their account "Card" with the category "Groceries" THEN the Finance Tracker SHALL record the expense in "Card"
- **AC-110-2:** WHEN a person records an expense without a category THEN the Finance Tracker SHALL NOT record the expense

### REQ-111: Amounts greater than zero

**Statement:** If a person enters an amount of a transaction, of a part or of a transfer that is not greater than zero, then the Finance Tracker shall refuse the amount.
**Rationale:** Whether money comes in or goes out follows from the transaction kind, not from the sign of the amount.
**Depends on:** REQ-110, REQ-117, REQ-121

#### Acceptance criteria

- **AC-111-1:** WHEN a person records an expense of 0.00 EUR THEN the Finance Tracker SHALL refuse the amount
- **AC-111-2:** WHEN a person records an expense of -5.00 EUR THEN the Finance Tracker SHALL refuse the amount
- **AC-111-3:** WHEN a person records an expense of 0.01 EUR THEN the Finance Tracker SHALL NOT refuse the amount

### REQ-112: Note length

**Statement:** If a person enters a note longer than 200 characters for a transaction, then the Finance Tracker shall refuse the note.
**Rationale:** A note is a short reminder, such as the shop or the reason for the transaction.
**Depends on:** REQ-110

#### Acceptance criteria

- **AC-112-1:** WHEN a person enters a note of 201 characters THEN the Finance Tracker SHALL refuse the note
- **AC-112-2:** WHEN a person enters a note of 200 characters THEN the Finance Tracker SHALL NOT refuse the note
- **AC-112-3:** WHEN a person records a transaction without a note THEN the Finance Tracker SHALL record the transaction

### REQ-113: Original amount

**Statement:** When a person enters an original amount and its currency for an income, an expense or a refund, the Finance Tracker shall keep them with the transaction without using them for any balance or converted amount.
**Rationale:** A person paying abroad can see what they paid in the foreign currency, while the account moved by the amount in its own currency.
**Depends on:** REQ-110

#### Acceptance criteria

- **AC-113-1:** WHEN a person records an expense of 18.40 EUR in a "EUR" account with the original amount 20.00 USD THEN the Finance Tracker SHALL keep the original amount 20.00 USD with the expense AND SHALL subtract 18.40 EUR from the balance of the account

### REQ-114: Effect of income, expenses and refunds on the balance

**Statement:** The Finance Tracker shall add the amount of an income or a refund to the balance of its account and subtract the amount of an expense from it.
**Rationale:** The balance must follow the money that comes in and goes out.
**Depends on:** REQ-063, REQ-110

#### Acceptance criteria

- **AC-114-1:** WHEN an account with a balance of 100.00 EUR gets an income of 30.00 EUR, an expense of 50.00 EUR and a refund of 10.00 EUR on the same day THEN the Finance Tracker SHALL show its balance as 90.00 EUR

### REQ-115: Refunds use expense categories

**Statement:** If a person gives a refund a category of the category kind income, then the Finance Tracker shall refuse the category.
**Rationale:** A refund gives back part of an expense, so it belongs to the category of that expense.
**Depends on:** REQ-110

#### Acceptance criteria

- **AC-115-1:** WHEN a person gives a refund the category "Salary" of the category kind income THEN the Finance Tracker SHALL refuse the category
- **AC-115-2:** WHEN a person gives a refund the category "Shopping" of the category kind expense THEN the Finance Tracker SHALL NOT refuse the category

### REQ-116: Refunds reduce spending

**Statement:** The Finance Tracker shall count the converted amount of a refund as reducing the spending in its category, and shall not count it as income.
**Rationale:** Money returned for a purchase means less was spent, not that more was earned.
**Depends on:** REQ-097, REQ-115

#### Acceptance criteria

- **AC-116-1:** WHEN a person has an expense of 50.00 EUR and a refund of 20.00 EUR in the category "Shopping" in March 2026 THEN the Finance Tracker SHALL count 30.00 EUR of spending in "Shopping" for March 2026 AND SHALL NOT count the refund as income

### REQ-117: Record a transfer

**Statement:** When a person records a transfer with a date, a source account, a destination account, the amount leaving the source account and the amount arriving in the destination account, the Finance Tracker shall subtract the amount leaving from the balance of the source account and add the amount arriving to the balance of the destination account.
**Rationale:** Moving money between one's own accounts changes where the money is, not how much there is; the two amounts may differ when the accounts' currencies differ.
**Depends on:** REQ-058, REQ-063

#### Acceptance criteria

- **AC-117-1:** WHEN a person records a transfer of 100.00 EUR leaving their "EUR" account "Bank" and 108.00 USD arriving in their "USD" account "Travel card" THEN the Finance Tracker SHALL subtract 100.00 EUR from the balance of "Bank" AND SHALL add 108.00 USD to the balance of "Travel card"

### REQ-118: Transfers between two of the person's own accounts

**Statement:** If the source account and the destination account of a transfer are the same account, or either is not an account of the person, then the Finance Tracker shall refuse the transfer.
**Rationale:** A transfer moves money between two of the person's own accounts; money paid to other members is settled in shared expenses.
**Depends on:** REQ-117

#### Acceptance criteria

- **AC-118-1:** WHEN a person records a transfer whose source account and destination account are both "Bank" THEN the Finance Tracker SHALL refuse the transfer
- **AC-118-2:** WHEN a person records a transfer to an account of another person THEN the Finance Tracker SHALL refuse the transfer

### REQ-119: Equal amounts within a currency

**Statement:** If the source account and the destination account of a transfer have the same currency and the amount leaving differs from the amount arriving, then the Finance Tracker shall refuse the transfer.
**Rationale:** Within one currency, the money that leaves is the money that arrives.
**Depends on:** REQ-117

#### Acceptance criteria

- **AC-119-1:** WHEN a person records a transfer between two "EUR" accounts with 100.00 EUR leaving and 99.00 EUR arriving THEN the Finance Tracker SHALL refuse the transfer
- **AC-119-2:** WHEN a person records a transfer between two "EUR" accounts with 100.00 EUR leaving and 100.00 EUR arriving THEN the Finance Tracker SHALL record the transfer

### REQ-120: Transfers are not income or expenses

**Statement:** The Finance Tracker shall not count a transfer as income or as an expense in any budget or report.
**Rationale:** Moving money between one's own accounts is neither earning nor spending.
**Depends on:** REQ-117

#### Acceptance criteria

- **AC-120-1:** WHEN a person records a transfer of 500.00 EUR from "Bank" to "Savings" in March 2026 THEN the Finance Tracker SHALL NOT count the transfer in the person's income or spending for March 2026

### REQ-121: Split an income, an expense or a refund

**Statement:** When a person splits an income, an expense or a refund into parts, each with a category and an amount, the Finance Tracker shall record the parts with the transaction.
**Rationale:** One purchase, such as a supermarket receipt, can cover several categories, and so can the money returned for it.
**Depends on:** REQ-110

#### Acceptance criteria

- **AC-121-1:** WHEN a person splits an expense of 80.00 EUR into a part of 60.00 EUR in "Groceries" and a part of 20.00 EUR in "Shopping" THEN the Finance Tracker SHALL record the expense with those 2 parts
- **AC-121-2:** WHEN a person splits a refund of 30.00 EUR into a part of 20.00 EUR in "Shopping" and a part of 10.00 EUR in "Groceries" THEN the Finance Tracker SHALL record the refund with those 2 parts AND SHALL reduce the spending in "Shopping" by 20.00 EUR and in "Groceries" by 10.00 EUR

### REQ-122: Number of parts

**Statement:** If a person splits a transaction into fewer than 2 or more than 10 parts, then the Finance Tracker shall refuse the split.
**Rationale:** A split needs at least two parts to mean anything, and more than ten is no longer readable.
**Depends on:** REQ-121

#### Acceptance criteria

- **AC-122-1:** WHEN a person splits an expense into 1 part THEN the Finance Tracker SHALL refuse the split
- **AC-122-2:** WHEN a person splits an expense into 11 parts THEN the Finance Tracker SHALL refuse the split
- **AC-122-3:** WHEN a person splits an expense into 10 parts THEN the Finance Tracker SHALL NOT refuse the split

### REQ-123: Parts add up to the amount

**Statement:** If the amounts of the parts of a split transaction do not add up to the transaction's amount, then the Finance Tracker shall refuse the split.
**Rationale:** The parts share out the transaction; nothing may be lost or added.
**Depends on:** REQ-121

#### Acceptance criteria

- **AC-123-1:** WHEN a person splits an expense of 80.00 EUR into parts of 60.00 EUR and 19.99 EUR THEN the Finance Tracker SHALL refuse the split
- **AC-123-2:** WHEN a person splits an expense of 80.00 EUR into parts of 60.00 EUR and 20.00 EUR THEN the Finance Tracker SHALL NOT refuse the split

### REQ-124: Parts are converted and counted on their own

**Statement:** The Finance Tracker shall give each part of a split transaction its own converted amount and count each part in its own category.
**Rationale:** Budgets and reports count each category's share of the transaction.
**Depends on:** REQ-097, REQ-121

#### Acceptance criteria

- **AC-124-1:** WHEN an expense of 30.00 USD is split into 20.00 USD in "Groceries" and 10.00 USD in "Eating out" AND the exchange rate to "EUR" is 0.9 THEN the Finance Tracker SHALL count 18.00 EUR in "Groceries" AND 9.00 EUR in "Eating out"

### REQ-125: Change a transaction

**Statement:** When a person changes any detail of one of their transactions, the Finance Tracker shall change the transaction and every figure it counts in.
**Rationale:** A person can correct mistakes at any time, whatever the transaction's date.
**Depends on:** REQ-110, REQ-117

#### Acceptance criteria

- **AC-125-1:** WHEN a person changes the amount of their expense dated 5 January 2026 from 40.00 EUR to 45.00 EUR THEN the Finance Tracker SHALL change the amount AND SHALL show the balance of its account from 5 January 2026 onwards 5.00 EUR lower

### REQ-126: Delete a transaction

**Statement:** When a person deletes one of their transactions, the Finance Tracker shall permanently delete the transaction and remove it from every figure it counted in.
**Rationale:** A transaction recorded by mistake can be removed at any time.
**Depends on:** REQ-110, REQ-117

#### Acceptance criteria

- **AC-126-1:** WHEN a person deletes their expense of 40.00 EUR from the account "Card" THEN the Finance Tracker SHALL permanently delete the expense AND SHALL show the balance of "Card" 40.00 EUR higher

### REQ-127: Only the person's own transactions

**Statement:** The Finance Tracker shall let only the person whose account a transaction is in record, change or delete that transaction.
**Rationale:** A person's own transactions stay private and under their control, including from the administrators of their household.
**Depends on:** REQ-074, REQ-110

#### Acceptance criteria

- **AC-127-1:** WHEN an administrator of a household tries to change a transaction in another member's account THEN the Finance Tracker SHALL NOT change the transaction

### REQ-128: Household totals of a deleted person

**Statement:** When the Finance Tracker deletes a profile, the Finance Tracker shall keep, for every household the person's transactions counted for, the totals of those transactions' converted amounts per household category, uncategorised, and month, without any link to the person.
**Rationale:** The household's past budgets and reports do not change when a former member erases their data.
**Depends on:** REQ-014, REQ-077, REQ-094, REQ-098

#### Acceptance criteria

- **AC-128-1:** WHEN the profile of a person is deleted AND the person's expenses that counted for the household "Home" add up to 120.00 EUR in "Groceries" for March 2026 THEN the Finance Tracker SHALL keep 120.00 EUR in "Groceries" for March 2026 in the figures of "Home" AND SHALL NOT link that amount to the person
