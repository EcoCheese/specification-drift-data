# feature: currency-conversion
# requirements: REQ-097, REQ-098, REQ-099, REQ-100, REQ-101, REQ-102, REQ-103, REQ-104, REQ-105, REQ-106, REQ-107, REQ-108, REQ-109

Feature: Currency conversion

  @AC-097-1
  Scenario: TS-097-1-1 Convert to the personal base currency
    Given Ana's personal space has the base currency "EUR"
    And the exchange rate from "USD" to "EUR" for 6 March 2026 is 0.9
    When Ana records an expense of 20.00 USD dated 6 March 2026 in a "USD" account
    Then the expense shall have the converted amount 18.00 EUR

  @AC-098-1
  Scenario: TS-098-1-1 Convert to the household base currency
    Given the household "Home" has the base currency "GBP"
    And Ana's "USD" account takes part in the household
    And the exchange rate from "USD" to "GBP" for 6 March 2026 is 0.8
    When Ana records an expense of 20.00 USD dated 6 March 2026 in that account
    Then the expense shall have the converted amount 16.00 GBP for the household

  @AC-098-2
  Scenario: TS-098-2-1 No household amount outside the household
    Given Ana is a member of the household "Home"
    And Ana's account "Savings" does not take part in the household
    When Ana records an expense in "Savings"
    Then the expense shall have no converted amount for the household

  @AC-099-1
  Scenario: TS-099-1-1 Same currency
    Given Ana's personal space has the base currency "EUR"
    When Ana records an expense of 20.00 EUR in a "EUR" account
    Then the expense shall have the converted amount 20.00 EUR

  @AC-100-1
  Scenario: TS-100-1-1 Converted amount at the applying rate
    Given the exchange rate that applies to a transaction of 150.00 USD is 0.92 to "EUR"
    When the Finance Tracker converts the transaction to "EUR"
    Then the transaction shall have the converted amount 138.00 EUR

  @AC-101-1
  Scenario: TS-101-1-1 Half rounded up
    When a converted amount is calculated as 10.005 EUR
    Then the Finance Tracker shall round it to 10.01 EUR

  @AC-101-2
  Scenario: TS-101-2-1 Negative half rounded away from zero
    When a converted amount is calculated as -10.005 EUR
    Then the Finance Tracker shall round it to -10.01 EUR

  @AC-101-3
  Scenario: TS-101-3-1 Less than half rounded down
    When a converted amount is calculated as 10.004 EUR
    Then the Finance Tracker shall round it to 10.00 EUR

  @AC-101-4
  Scenario: TS-101-4-1 Currency without a minor unit
    When a converted amount is calculated as 1234.5 JPY
    Then the Finance Tracker shall round it to 1235 JPY

  @AC-102-1
  Scenario: TS-102-1-1 Rate of a working day
    Given the rate source published a rate from "USD" to "EUR" for Friday 6 March 2026
    When Ana records a transaction in "USD" dated 6 March 2026
    Then the Finance Tracker shall use the rate of 6 March 2026

  @AC-102-2
  Scenario: TS-102-2-1 Rate of a weekend day
    Given the latest rate from "USD" to "EUR" on or before Saturday 7 March 2026 is for Friday 6 March 2026
    When Ana records a transaction in "USD" dated 7 March 2026
    Then the Finance Tracker shall use the rate of 6 March 2026

  @AC-103-1
  Scenario: TS-103-1-1 Transaction dated after the latest published rate
    Given the latest published rate is for 4 March 2026
    When Ana records a transaction in "USD" dated 10 March 2026
    Then the Finance Tracker shall show its converted amount as provisional

  @AC-103-2
  Scenario: TS-103-2-1 Transaction dated on the latest published rate
    Given the latest published rate is for 4 March 2026
    When Ana records a transaction in "USD" dated 4 March 2026
    Then the Finance Tracker shall not show its converted amount as provisional

  @AC-104-1
  Scenario: TS-104-1-1 Provisional amount updated when the rate is published
    Given Ana's transaction of 20.00 USD dated 10 March 2026 has a provisional converted amount at the rate of 4 March 2026
    When the rate source publishes the rate from "USD" to "EUR" for 10 March 2026 as 0.95
    Then the transaction shall have the converted amount 19.00 EUR
    And the Finance Tracker shall not show it as provisional

  @AC-105-1
  Scenario: TS-105-1-1 Published rate kept
    Given the Finance Tracker has the rate 0.9 from "USD" to "EUR" for 6 March 2026
    When the rate source later publishes 0.91 for 6 March 2026
    Then the Finance Tracker shall keep the rate 0.9 for 6 March 2026

  @AC-106-1
  Scenario: TS-106-1-1 Override the personal rate
    Given Ana's personal space has the base currency "EUR"
    And Ana has an expense of 20.00 USD
    When Ana overrides its exchange rate to "EUR" with 0.95
    Then the expense shall have the converted amount 19.00 EUR

  @AC-106-2
  Scenario: TS-106-2-1 Personal override leaves the household amount
    Given Ana's expense of 20.00 USD counts for a household with the base currency "GBP" and has the converted amount 16.00 GBP
    When Ana overrides its exchange rate to the personal base currency "EUR"
    Then the expense shall still have the converted amount 16.00 GBP for the household

  @AC-107-1
  Scenario: TS-107-1-1 Override the household rate
    Given Ana's expense of 20.00 USD counts for a household with the base currency "GBP"
    When Ana overrides its exchange rate to "GBP" with 0.85
    Then the expense shall have the converted amount 17.00 GBP for the household

  @AC-107-2
  Scenario: TS-107-2-1 Household override leaves the personal amount
    Given Ana's expense of 20.00 USD has the converted amount 18.00 EUR in the personal base currency
    And it counts for a household with the base currency "GBP"
    When Ana overrides its exchange rate to "GBP" with 0.85
    Then the expense shall still have the converted amount 18.00 EUR

  @AC-108-1
  Scenario: TS-108-1-1 No published rate and no rate entered
    Given the rate source publishes no rate from "XAF" to "EUR"
    And Ana's personal space has the base currency "EUR"
    When Ana records a transaction in a "XAF" account without entering a rate
    Then the Finance Tracker shall refuse to record the transaction

  @AC-108-2
  Scenario: TS-108-2-1 No published rate and a rate entered
    Given the rate source publishes no rate from "XAF" to "EUR"
    And Ana's personal space has the base currency "EUR"
    When Ana records a transaction in a "XAF" account and enters the rate 0.0015
    Then the Finance Tracker shall record the transaction with the overridden rate 0.0015

  @AC-109-1
  Scenario: TS-109-1-1 No rate for a transaction that starts to count for the household
    Given the household "Home" has the base currency "EUR"
    And the rate source publishes no rate from "XAF" to "EUR"
    And Ana's account "Cash XAF" in "XAF" has an expense dated 15 March 2026
    When Ana adds "Cash XAF" to the household on 10 March 2026
    Then the expense shall be awaiting a rate
    And the Finance Tracker shall leave the expense out of the household's figures

  @AC-109-2
  Scenario: TS-109-2-1 Rate entered for a transaction awaiting a rate
    Given Ana's expense of 10000 XAF counts for the household "Home" with the base currency "EUR" and is awaiting a rate
    When Ana enters the overridden rate 0.0015 to "EUR"
    Then the expense shall have the converted amount 15.00 EUR for the household
    And the Finance Tracker shall count the expense in the household's figures
