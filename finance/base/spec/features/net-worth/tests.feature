# feature: net-worth
# requirements: REQ-211, REQ-212, REQ-213, REQ-214, REQ-215, REQ-216, REQ-217, REQ-218, REQ-219

Feature: Net worth

  @AC-211-1
  Scenario: TS-211-1-1 Net worth with a loan and member balances
    Given Ana's personal base currency is "EUR"
    And Ana's accounts "Bank", "Savings" and "Mortgage" have balances of 2000.00 EUR, 500.00 EUR and -10000.00 EUR
    And Bo owes Ana 25.00 EUR
    And Ana owes Cy 15.00 EUR
    When Ana looks at the net worth
    Then the Finance Tracker shall show a net worth of -7490.00 EUR

  @AC-212-1
  Scenario: TS-212-1-1 Account counts from its opening date
    Given Ana's account "Bank" has the opening date 10 March 2026
    When Ana looks at the net worth on 9 March and on 10 March 2026
    Then "Bank" shall not count on 9 March 2026
    And "Bank" shall count on 10 March 2026

  @AC-212-2
  Scenario: TS-212-2-1 Closed account stops counting on its closing date
    Given Ana's account "Old card" was closed with the closing date 31 May 2026
    When Ana looks at the net worth on 30 May and on 31 May 2026
    Then "Old card" shall count on 30 May 2026
    And "Old card" shall not count on 31 May 2026

  @AC-212-3
  Scenario: TS-212-3-1 Reopened account counts again
    Given Ana's account "Old card" with the opening date 1 January 2026 was closed on 31 May 2026
    When Ana reopens "Old card"
    Then "Old card" shall count in Ana's net worth on every day from 1 January 2026

  @AC-213-1
  Scenario: TS-213-1-1 Month-end at that day's rate
    Given Ana's personal base currency is "EUR"
    And Ana's "USD" account had a balance of 1000.00 USD on 31 March 2026
    And the automatic rate from "USD" to "EUR" for 31 March 2026 is 0.9
    When Ana looks at the net worth at the end of March 2026
    Then the account shall count 900.00 EUR

  @AC-213-2
  Scenario: TS-213-2-1 Month-end does not follow later rates
    Given the account counted 900.00 EUR in Ana's net worth at the end of March 2026
    When the latest published rate from "USD" to "EUR" is 0.95
    Then the account shall still count 900.00 EUR at the end of March 2026

  @AC-214-1
  Scenario: TS-214-1-1 Former member keeps counting the balance of the day they left
    Given Bo owes Ana 25.00 EUR
    When Ana leaves the household on 10 April 2026
    Then Ana's net worth on 10 April 2026 and every later day shall count 25.00 EUR as owed by Bo

  @AC-214-2
  Scenario: TS-214-2-1 Later changes do not move the counted amount
    Given Bo owed Ana 25.00 EUR when Ana left the household
    When Bo deletes a shared expense in which Ana had a share
    Then Ana's net worth shall still count 25.00 EUR as owed by Bo

  @AC-214-3
  Scenario: TS-214-3-1 A settlement by the remaining member ends the counting
    Given Bo owed Ana 100.00 EUR when Ana left the household
    When Bo records a settlement of 40.00 EUR to Ana on 20 April 2026
    Then Ana's net worth from 20 April 2026 shall not count anything owed by Bo

  @AC-214-4
  Scenario: TS-214-4-1 Remaining member still counts the balance
    Given Bo owes Ana 25.00 EUR
    When Ana leaves the household
    Then Bo's net worth shall still count 25.00 EUR as owed by Bo while Bo is a member

  @AC-215-1
  Scenario: TS-215-1-1 Payer's net worth while a settlement waits
    Given Bo owes Ana 25.00 EUR
    And Bo's net worth is 1000.00 EUR
    When Bo records a settlement of 25.00 EUR to Ana from a "EUR" account
    And the settlement is waiting for confirmation
    Then Bo's net worth shall be 1000.00 EUR

  @AC-215-2
  Scenario: TS-215-2-1 Receiver's net worth while a settlement waits
    Given Bo owes Ana 25.00 EUR
    When Bo's settlement of 25.00 EUR to Ana is waiting for confirmation
    Then Ana's net worth shall still count 25.00 EUR as owed by Bo

  @AC-216-1
  Scenario: TS-216-1-1 History since the personal space was created
    Given Ana's personal space was created on 15 January 2026
    And today is 4 April 2026
    When Ana looks at the net worth history
    Then the Finance Tracker shall show the net worth at the end of January, February and March 2026

  @AC-216-2
  Scenario: TS-216-2-1 No history before the personal space
    Given Ana's personal space was created on 15 January 2026
    When Ana looks at the net worth history
    Then the Finance Tracker shall not show a net worth at the end of December 2025

  @AC-217-1
  Scenario: TS-217-1-1 Backdated expense changes the history
    Given Ana's net worth at the end of February 2026 was 3000.00 EUR
    When Ana records an expense of 40.00 EUR dated 10 February 2026 in a "EUR" account
    Then Ana's net worth at the end of February 2026 shall be 2960.00 EUR

  @AC-218-1
  Scenario: TS-218-1-1 Breakdown of today's net worth
    Given Ana's net worth today is made of the accounts "Bank" and "Mortgage" and the member balance with Bo
    When Ana looks at the net worth
    Then the Finance Tracker shall show the converted balance of "Bank", the converted balance of "Mortgage" and the member balance with Bo

  @AC-219-1
  Scenario: TS-219-1-1 Administrator cannot see a member's net worth
    Given Cy is an administrator of Ana's household
    When Cy tries to see Ana's net worth
    Then the Finance Tracker shall not show it to Cy
