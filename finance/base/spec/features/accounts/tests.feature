# feature: accounts
# requirements: REQ-058, REQ-059, REQ-060, REQ-061, REQ-062, REQ-063, REQ-064, REQ-065, REQ-066, REQ-067, REQ-068, REQ-069, REQ-070, REQ-071, REQ-072, REQ-073, REQ-074, REQ-075, REQ-076, REQ-077, REQ-078, REQ-079

Feature: Accounts

  @AC-058-1
  Scenario: TS-058-1-1 Create an account
    When Ana creates an account named "Wallet" of the account kind cash in "EUR" with an opening balance of 50.00 EUR on 1 March 2026
    Then Ana's personal space shall have the account "Wallet" of the account kind cash in "EUR"
    And its opening balance shall be 50.00 EUR on 1 March 2026

  @AC-058-2
  Scenario: TS-058-2-1 Create an account without a currency
    When Ana creates an account named "Wallet" without a currency
    Then the Finance Tracker shall not create the account

  @AC-059-1
  Scenario: TS-059-1-1 Empty account name
    When a person sets an empty account name
    Then the Finance Tracker shall refuse the name

  @AC-059-2
  Scenario: TS-059-2-1 Account name one character too long
    When a person sets an account name of 51 characters
    Then the Finance Tracker shall refuse the name

  @AC-059-3
  Scenario: TS-059-3-1 Account name of the maximum length
    When a person sets an account name of 50 characters
    Then the Finance Tracker shall not refuse the name

  @AC-060-1
  Scenario: TS-060-1-1 Account name already used by the same person
    Given Ana has an account named "Wallet"
    When Ana creates another account named "Wallet"
    Then the Finance Tracker shall refuse the name

  @AC-060-2
  Scenario: TS-060-2-1 Account name used only by another person
    Given Bo has an account named "Wallet"
    And Ana has no account named "Wallet"
    When Ana creates an account named "Wallet"
    Then the Finance Tracker shall not refuse the name

  @AC-061-1
  Scenario: TS-061-1-1 Offered account kinds
    When Ana chooses the account kind of a new account
    Then the Finance Tracker shall offer exactly cash, bank account, card, credit card, savings and loan

  @AC-062-1
  Scenario: TS-062-1-1 Cash account goes negative
    Given Ana's cash account "Wallet" has a balance of 10.00 EUR
    When Ana records a transaction subtracting 15.00 EUR in "Wallet"
    Then the Finance Tracker shall record the transaction
    And the balance of "Wallet" shall be -5.00 EUR

  @AC-062-2
  Scenario: TS-062-2-1 Loan with a negative opening balance
    When Ana creates an account named "Mortgage" of the account kind loan in "EUR" with an opening balance of -10000.00 EUR
    Then the Finance Tracker shall create the account

  @AC-063-1
  Scenario: TS-063-1-1 Balance after transactions
    Given Ana's account "Bank" has an opening balance of 100.00 EUR on 1 March 2026
    And "Bank" has a transaction adding 50.00 EUR on 2 March 2026
    And "Bank" has a transaction subtracting 30.00 EUR on 3 March 2026
    When Ana looks at the balance of "Bank" on 3 March 2026
    Then the Finance Tracker shall show 120.00 EUR

  @AC-063-2
  Scenario: TS-063-2-1 Later transactions do not count in an earlier balance
    Given Ana's account "Bank" has an opening balance of 100.00 EUR on 1 March 2026
    And "Bank" has a transaction adding 50.00 EUR on 4 March 2026
    When Ana looks at the balance of "Bank" on 3 March 2026
    Then the Finance Tracker shall show 100.00 EUR

  @AC-064-1
  Scenario: TS-064-1-1 Correct the opening balance
    Given Ana's account "Bank" has an opening balance of 100.00 EUR and a balance of 250.00 EUR today
    When Ana changes the opening balance of "Bank" to 80.00 EUR
    Then the balance of "Bank" today shall be 230.00 EUR

  @AC-065-1
  Scenario: TS-065-1-1 Account currency cannot be changed
    Given Ana's account "Bank" is in "EUR"
    When Ana tries to change the currency of "Bank" to "USD"
    Then the currency of "Bank" shall be "EUR"

  @AC-066-1
  Scenario: TS-066-1-1 Move the opening date to the earliest transaction
    Given the earliest transaction of Ana's account "Bank" is dated 10 March 2026
    When Ana changes the opening date of "Bank" to 10 March 2026
    Then the opening date of "Bank" shall be 10 March 2026

  @AC-067-1
  Scenario: TS-067-1-1 Move the opening date past the earliest transaction
    Given the earliest transaction of Ana's account "Bank" is dated 10 March 2026
    When Ana changes the opening date of "Bank" to 11 March 2026
    Then the Finance Tracker shall refuse the change

  @AC-068-1
  Scenario: TS-068-1-1 Transaction the day before the opening date
    Given Ana's account "Bank" has the opening date 1 March 2026
    When Ana records a transaction in "Bank" dated 28 February 2026
    Then the Finance Tracker shall refuse the transaction

  @AC-068-2
  Scenario: TS-068-2-1 Transaction on the opening date
    Given Ana's account "Bank" has the opening date 1 March 2026
    When Ana records a transaction in "Bank" dated 1 March 2026
    Then the Finance Tracker shall record the transaction

  @AC-069-1
  Scenario: TS-069-1-1 Close an account
    Given Ana's account "Old card" has 12 transactions
    When Ana closes "Old card" on 31 May 2026
    Then "Old card" shall be a closed account with the closing date 31 May 2026
    And "Old card" shall still have its 12 transactions

  @AC-070-1
  Scenario: TS-070-1-1 Record a transaction in a closed account
    Given Ana's account "Old card" is a closed account
    When Ana records a transaction in "Old card"
    Then the Finance Tracker shall refuse the transaction

  @AC-070-2
  Scenario: TS-070-2-1 Record a transaction in a reopened account
    Given Ana's account "Old card" was closed and has been reopened
    When Ana records a transaction in "Old card"
    Then the Finance Tracker shall record the transaction

  @AC-071-1
  Scenario: TS-071-1-1 Reopen an account
    Given Ana's account "Old card" is a closed account with the closing date 31 May 2026
    When Ana reopens "Old card"
    Then "Old card" shall not be a closed account
    And "Old card" shall have no closing date

  @AC-072-1
  Scenario: TS-072-1-1 Delete an account without transactions
    Given Ana's account "Mistake" has no transactions
    When Ana deletes "Mistake"
    Then the Finance Tracker shall permanently delete "Mistake"

  @AC-073-1
  Scenario: TS-073-1-1 Delete an account with a transaction
    Given Ana's account "Bank" has 1 transaction
    When Ana deletes "Bank"
    Then the Finance Tracker shall refuse to delete "Bank"

  @AC-074-1
  Scenario: TS-074-1-1 Administrator cannot see a member's account
    Given Ana is an administrator of the household "Home"
    And Bo's account "Bo's card" takes part in the household
    When Ana looks at the household
    Then the Finance Tracker shall not show Ana "Bo's card" or its transactions

  @AC-074-2
  Scenario: TS-074-2-1 Person sees their own accounts
    Given Bo has the accounts "Bo's card" and "Bo's savings"
    When Bo looks at the accounts of the personal space
    Then the Finance Tracker shall show Bo "Bo's card" and "Bo's savings" with their transactions

  @AC-075-1
  Scenario: TS-075-1-1 Add an account to the household
    Given Bo is a member of the household "Home"
    When Bo adds the account "Bo's card" to the household on 10 March 2026
    Then the participation of "Bo's card" in the household shall start on 10 March 2026

  @AC-076-1
  Scenario: TS-076-1-1 Withdraw an account from the household
    Given Bo's account "Bo's card" takes part in the household "Home"
    When Bo withdraws "Bo's card" from the household on 20 March 2026
    Then the participation of "Bo's card" in the household shall end on 20 March 2026

  @AC-077-1
  Scenario: TS-077-1-1 Transaction on the day participation starts
    Given the participation of Bo's account "Bo's card" in the household "Home" started on 10 March 2026
    When Bo records a transaction in "Bo's card" dated 10 March 2026
    Then the Finance Tracker shall count the transaction for the household

  @AC-077-2
  Scenario: TS-077-2-1 Transaction the day before participation starts
    Given the participation of Bo's account "Bo's card" in the household "Home" started on 10 March 2026
    When Bo records a transaction in "Bo's card" dated 9 March 2026
    Then the Finance Tracker shall not count the transaction for the household

  @AC-077-3
  Scenario: TS-077-3-1 Transaction the day before participation ends
    Given the participation of Bo's account "Bo's card" in the household "Home" ended on 20 March 2026
    When Bo records a transaction in "Bo's card" dated 19 March 2026
    Then the Finance Tracker shall count the transaction for the household

  @AC-077-4
  Scenario: TS-077-4-1 Transaction on the day participation ends
    Given the participation of Bo's account "Bo's card" in the household "Home" ended on 20 March 2026
    When Bo records a transaction in "Bo's card" dated 20 March 2026
    Then the Finance Tracker shall not count the transaction for the household

  @AC-078-1
  Scenario: TS-078-1-1 Leaving ends participation of all accounts
    Given Bo's accounts "Bo's card" and "Bo's bank" take part in the household "Home"
    When Bo leaves the household on 20 March 2026
    Then the participation of "Bo's card" in the household shall end on 20 March 2026
    And the participation of "Bo's bank" in the household shall end on 20 March 2026

  @AC-078-2
  Scenario: TS-078-2-1 Removal ends participation
    Given Bo's account "Bo's card" takes part in the household "Home"
    When an administrator removes Bo from the household on 20 March 2026
    Then the participation of "Bo's card" in the household shall end on 20 March 2026

  @AC-079-1
  Scenario: TS-079-1-1 Joining shares no account
    Given Cy has 3 accounts
    When Cy accepts an invitation to the household "Home"
    Then none of Cy's accounts shall take part in the household

  @AC-079-2
  Scenario: TS-079-2-1 Restoring shares no account
    Given Ana is the last member of the archived household "Home"
    And Ana has 2 accounts
    When Ana restores the household "Home"
    Then none of Ana's accounts shall take part in the household
