# feature: transactions
# requirements: REQ-110, REQ-111, REQ-112, REQ-113, REQ-114, REQ-115, REQ-116, REQ-117, REQ-118, REQ-119, REQ-120, REQ-121, REQ-122, REQ-123, REQ-124, REQ-125, REQ-126, REQ-127, REQ-128

Feature: Transactions

  @AC-110-1
  Scenario: TS-110-1-1 Record an expense
    Given Ana has the account "Card" in "EUR"
    When Ana records an expense of 42.50 EUR dated 5 March 2026 in "Card" with the category "Groceries"
    Then "Card" shall have that expense

  @AC-110-2
  Scenario: TS-110-2-1 Record an expense without a category
    Given Ana has the account "Card" in "EUR"
    When Ana records an expense of 42.50 EUR in "Card" without a category
    Then the Finance Tracker shall not record the expense

  @AC-111-1
  Scenario: TS-111-1-1 Zero amount
    When Ana records an expense of 0.00 EUR
    Then the Finance Tracker shall refuse the amount

  @AC-111-2
  Scenario: TS-111-2-1 Negative amount
    When Ana records an expense of -5.00 EUR
    Then the Finance Tracker shall refuse the amount

  @AC-111-3
  Scenario: TS-111-3-1 Smallest positive amount
    When Ana records an expense of 0.01 EUR
    Then the Finance Tracker shall not refuse the amount

  @AC-112-1
  Scenario: TS-112-1-1 Note one character too long
    When Ana enters a note of 201 characters for a transaction
    Then the Finance Tracker shall refuse the note

  @AC-112-2
  Scenario: TS-112-2-1 Note of the maximum length
    When Ana enters a note of 200 characters for a transaction
    Then the Finance Tracker shall not refuse the note

  @AC-112-3
  Scenario: TS-112-3-1 Transaction without a note
    When Ana records an expense of 10.00 EUR in "Card" with the category "Groceries" and no note
    Then the Finance Tracker shall record the expense

  @AC-113-1
  Scenario: TS-113-1-1 Original amount kept for information
    Given Ana's account "Card" in "EUR" has a balance of 100.00 EUR
    When Ana records an expense of 18.40 EUR in "Card" with the original amount 20.00 USD
    Then the expense shall show the original amount 20.00 USD
    And the balance of "Card" shall be 81.60 EUR

  @AC-114-1
  Scenario: TS-114-1-1 Income, expense and refund on the balance
    Given Ana's account "Bank" has a balance of 100.00 EUR
    When Ana records an income of 30.00 EUR, an expense of 50.00 EUR and a refund of 10.00 EUR in "Bank" on the same day
    Then the balance of "Bank" shall be 90.00 EUR

  @AC-115-1
  Scenario: TS-115-1-1 Refund with an income category
    When Ana gives a refund the category "Salary" of the category kind income
    Then the Finance Tracker shall refuse the category

  @AC-115-2
  Scenario: TS-115-2-1 Refund with an expense category
    When Ana gives a refund the category "Shopping" of the category kind expense
    Then the Finance Tracker shall not refuse the category

  @AC-116-1
  Scenario: TS-116-1-1 Refund reduces spending
    Given Ana has an expense of 50.00 EUR in "Shopping" dated 3 March 2026
    When Ana records a refund of 20.00 EUR in "Shopping" dated 12 March 2026
    Then Ana's spending in "Shopping" for March 2026 shall be 30.00 EUR
    And Ana's income for March 2026 shall not include the refund

  @AC-117-1
  Scenario: TS-117-1-1 Transfer between currencies
    Given Ana has the account "Bank" in "EUR" and the account "Travel card" in "USD"
    When Ana records a transfer of 100.00 EUR leaving "Bank" and 108.00 USD arriving in "Travel card"
    Then the balance of "Bank" shall be 100.00 EUR lower
    And the balance of "Travel card" shall be 108.00 USD higher

  @AC-118-1
  Scenario: TS-118-1-1 Transfer to the same account
    When Ana records a transfer from "Bank" to "Bank"
    Then the Finance Tracker shall refuse the transfer

  @AC-118-2
  Scenario: TS-118-2-1 Transfer to another person's account
    Given Bo has the account "Bo's card"
    When Ana records a transfer from "Bank" to "Bo's card"
    Then the Finance Tracker shall refuse the transfer

  @AC-119-1
  Scenario: TS-119-1-1 Unequal amounts within one currency
    Given Ana's accounts "Bank" and "Savings" are both in "EUR"
    When Ana records a transfer of 100.00 EUR leaving "Bank" and 99.00 EUR arriving in "Savings"
    Then the Finance Tracker shall refuse the transfer

  @AC-119-2
  Scenario: TS-119-2-1 Equal amounts within one currency
    Given Ana's accounts "Bank" and "Savings" are both in "EUR"
    When Ana records a transfer of 100.00 EUR leaving "Bank" and 100.00 EUR arriving in "Savings"
    Then the Finance Tracker shall record the transfer

  @AC-120-1
  Scenario: TS-120-1-1 Transfer is neither income nor spending
    When Ana records a transfer of 500.00 EUR from "Bank" to "Savings" dated 10 March 2026
    Then Ana's income for March 2026 shall not include the transfer
    And Ana's spending for March 2026 shall not include the transfer

  @AC-121-1
  Scenario: TS-121-1-1 Split an expense
    When Ana splits an expense of 80.00 EUR into 60.00 EUR in "Groceries" and 20.00 EUR in "Shopping"
    Then the expense shall have those 2 parts

  @AC-121-2
  Scenario: TS-121-2-1 Split a refund
    When Ana splits a refund of 30.00 EUR into 20.00 EUR in "Shopping" and 10.00 EUR in "Groceries"
    Then the refund shall have those 2 parts
    And Ana's spending in "Shopping" shall be reduced by 20.00 EUR
    And Ana's spending in "Groceries" shall be reduced by 10.00 EUR

  @AC-122-1
  Scenario: TS-122-1-1 Split into one part
    When Ana splits an expense into 1 part
    Then the Finance Tracker shall refuse the split

  @AC-122-2
  Scenario: TS-122-2-1 Split into too many parts
    When Ana splits an expense into 11 parts
    Then the Finance Tracker shall refuse the split

  @AC-122-3
  Scenario: TS-122-3-1 Split into the maximum number of parts
    When Ana splits an expense into 10 parts that add up to its amount
    Then the Finance Tracker shall not refuse the split

  @AC-123-1
  Scenario: TS-123-1-1 Parts do not add up
    When Ana splits an expense of 80.00 EUR into 60.00 EUR and 19.99 EUR
    Then the Finance Tracker shall refuse the split

  @AC-123-2
  Scenario: TS-123-2-1 Parts add up
    When Ana splits an expense of 80.00 EUR into 60.00 EUR and 20.00 EUR
    Then the Finance Tracker shall not refuse the split

  @AC-124-1
  Scenario: TS-124-1-1 Parts converted on their own
    Given Ana's personal space has the base currency "EUR"
    And the exchange rate from "USD" to "EUR" for the expense's date is 0.9
    When Ana splits an expense of 30.00 USD into 20.00 USD in "Groceries" and 10.00 USD in "Eating out"
    Then the Finance Tracker shall count 18.00 EUR in "Groceries"
    And the Finance Tracker shall count 9.00 EUR in "Eating out"

  @AC-125-1
  Scenario: TS-125-1-1 Change an old transaction
    Given Ana has an expense of 40.00 EUR in "Card" dated 5 January 2026
    When Ana changes its amount to 45.00 EUR
    Then the expense shall have the amount 45.00 EUR
    And every balance of "Card" from 5 January 2026 onwards shall be 5.00 EUR lower

  @AC-126-1
  Scenario: TS-126-1-1 Delete a transaction
    Given Ana has an expense of 40.00 EUR in "Card"
    When Ana deletes the expense
    Then the expense shall no longer exist
    And the balance of "Card" shall be 40.00 EUR higher

  @AC-127-1
  Scenario: TS-127-1-1 Administrator changes a member's transaction
    Given Ana is an administrator of the household "Home"
    And Bo has an expense in an account that takes part in the household
    When Ana tries to change Bo's expense
    Then the Finance Tracker shall not change the expense

  @AC-128-1
  Scenario: TS-128-1-1 Household keeps a deleted person's totals
    Given Bo's expenses that counted for the household "Home" add up to 120.00 EUR in "Groceries" for March 2026
    And Bo has left the household
    When Bo's profile is deleted
    Then the figures of "Home" shall still have 120.00 EUR in "Groceries" for March 2026
    And that amount shall not be linked to Bo
