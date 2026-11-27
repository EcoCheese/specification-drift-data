---
feature: currency-conversion
requirements: [REQ-097, REQ-098, REQ-099, REQ-100, REQ-101, REQ-102, REQ-103, REQ-104, REQ-105, REQ-106, REQ-107, REQ-108, REQ-109]
depends_on_features: [personal-space, household-membership, accounts]
---

# Currency conversion

A transaction is in the currency of its account, but budgets, reports, balances between members and net worth are kept in a base currency. This feature converts every transaction into the base currency of its person's personal space and, when it counts for a household, into the base currency of the household, at the automatic rate of its date or at a rate the person overrides.

### REQ-097: Convert to the personal base currency

**Statement:** The Finance Tracker shall give every transaction a converted amount in the base currency of its person's personal space.
**Rationale:** A person's personal budget and net worth add up amounts from accounts in different currencies.
**Depends on:** REQ-001, REQ-058

#### Acceptance criteria

- **AC-097-1:** WHEN a person whose personal space has the base currency "EUR" records an expense of 20.00 USD AND the exchange rate from "USD" to "EUR" for its date is 0.9 THEN the Finance Tracker SHALL give the expense the converted amount 18.00 EUR

### REQ-098: Convert to the household base currency

**Statement:** The Finance Tracker shall give every transaction that counts for a household a converted amount in the base currency of that household.
**Rationale:** A household's budget, report and balances between members add up amounts from members with different currencies.
**Depends on:** REQ-029, REQ-077

#### Acceptance criteria

- **AC-098-1:** WHEN a transaction of 20.00 USD counts for a household with the base currency "GBP" AND the exchange rate from "USD" to "GBP" for its date is 0.8 THEN the Finance Tracker SHALL give the transaction the converted amount 16.00 GBP for the household
- **AC-098-2:** WHEN a transaction does not count for a household THEN the Finance Tracker SHALL NOT give it a converted amount for that household

### REQ-099: No conversion within a currency

**Statement:** If the currency of a transaction's account is the base currency it is converted to, then the Finance Tracker shall give the transaction a converted amount equal to its amount.
**Rationale:** No exchange rate is involved when nothing changes currency.
**Depends on:** REQ-097, REQ-098

#### Acceptance criteria

- **AC-099-1:** WHEN a person whose personal space has the base currency "EUR" records an expense of 20.00 EUR THEN the Finance Tracker SHALL give the expense the converted amount 20.00 EUR

### REQ-100: Converted amount

**Statement:** The Finance Tracker shall calculate a converted amount as the transaction's amount multiplied by the exchange rate that applies to the transaction.
**Rationale:** The exchange rate that applies to a transaction is its overridden rate if the person entered one, and its automatic rate otherwise.
**Depends on:** REQ-102, REQ-106, REQ-107

#### Acceptance criteria

- **AC-100-1:** WHEN a transaction of 150.00 USD is converted to "EUR" at the exchange rate 0.92 THEN the Finance Tracker SHALL give it the converted amount 138.00 EUR

### REQ-101: Rounding of converted amounts

**Statement:** The Finance Tracker shall round each converted amount to the minor unit of its base currency, rounding a half away from zero.
**Rationale:** Each transaction shows an amount that can actually exist, and a total always equals the sum of the amounts it lists.
**Depends on:** REQ-100

#### Acceptance criteria

- **AC-101-1:** WHEN a converted amount is calculated as 10.005 EUR THEN the Finance Tracker SHALL round it to 10.01 EUR
- **AC-101-2:** WHEN a converted amount is calculated as -10.005 EUR THEN the Finance Tracker SHALL round it to -10.01 EUR
- **AC-101-3:** WHEN a converted amount is calculated as 10.004 EUR THEN the Finance Tracker SHALL round it to 10.00 EUR
- **AC-101-4:** WHEN a converted amount is calculated as 1234.5 JPY THEN the Finance Tracker SHALL round it to 1235 JPY

### REQ-102: Automatic rate of a date

**Statement:** The Finance Tracker shall use as the automatic rate for a transaction the exchange rate published by the rate source for the latest date on or before the transaction's date.
**Rationale:** The rate source publishes one rate per day on working days only, and every day must have a rate.
**Depends on:** none

#### Acceptance criteria

- **AC-102-1:** WHEN a transaction is dated Friday 6 March 2026 AND the rate source published a rate for that day THEN the Finance Tracker SHALL use the rate of 6 March 2026
- **AC-102-2:** WHEN a transaction is dated Saturday 7 March 2026 AND the latest rate the rate source published on or before that day is for Friday 6 March 2026 THEN the Finance Tracker SHALL use the rate of 6 March 2026

### REQ-103: Provisional rate

**Statement:** While a transaction's date is later than the latest date for which the rate source has published a rate, the Finance Tracker shall show the transaction's converted amount as provisional.
**Rationale:** A rate published later may still apply to the transaction, so the person must know its converted amount may change.
**Depends on:** REQ-102

#### Acceptance criteria

- **AC-103-1:** WHEN a transaction is dated 10 March 2026 AND the latest published rate is for 4 March 2026 THEN the Finance Tracker SHALL show its converted amount as provisional
- **AC-103-2:** WHEN a transaction is dated 4 March 2026 AND the latest published rate is for 4 March 2026 THEN the Finance Tracker SHALL NOT show its converted amount as provisional

### REQ-104: Update provisional amounts

**Statement:** When the rate source publishes a new exchange rate, the Finance Tracker shall recalculate the converted amount of every transaction whose converted amount is provisional and whose rate is not overridden.
**Rationale:** A transaction recorded in advance ends up with the rate of its own date.
**Depends on:** REQ-102, REQ-103

#### Acceptance criteria

- **AC-104-1:** WHEN a transaction dated 10 March 2026 has a provisional converted amount at the rate of 4 March 2026 AND the rate source publishes the rate for 10 March 2026 THEN the Finance Tracker SHALL recalculate its converted amount at the rate of 10 March 2026 AND SHALL NOT show it as provisional

### REQ-105: Published rates do not change

**Statement:** The Finance Tracker shall not change the exchange rate of a date once the rate source has published it.
**Rationale:** Past budgets, reports and net worth stay as they were.
**Depends on:** REQ-102

#### Acceptance criteria

- **AC-105-1:** WHEN the Finance Tracker has the rate of 6 March 2026 from "USD" to "EUR" AND the rate source later publishes a different rate for 6 March 2026 THEN the Finance Tracker SHALL keep the rate it has

### REQ-106: Override the rate to the personal base currency

**Statement:** When a person overrides the exchange rate of their transaction to the base currency of their personal space, the Finance Tracker shall use the overridden rate for that transaction's converted amount in that base currency.
**Rationale:** The card or bank may have charged a different rate than the rate source, and the person knows the amount actually charged.
**Depends on:** REQ-097, REQ-100

#### Acceptance criteria

- **AC-106-1:** WHEN a person overrides the exchange rate of their expense of 20.00 USD to "EUR" with 0.95 THEN the Finance Tracker SHALL give the expense the converted amount 19.00 EUR
- **AC-106-2:** WHEN a person overrides the exchange rate of their transaction to their personal base currency THEN the Finance Tracker SHALL NOT change the transaction's converted amount for the household

### REQ-107: Override the rate to the household base currency

**Statement:** When a person overrides the exchange rate of their transaction to the base currency of the household it counts for, the Finance Tracker shall use the overridden rate for that transaction's converted amount in that base currency.
**Rationale:** The household's base currency may differ from the person's, and the person knows what the transaction really cost.
**Depends on:** REQ-098, REQ-100

#### Acceptance criteria

- **AC-107-1:** WHEN a person overrides the exchange rate of their transaction of 20.00 USD to the household base currency "GBP" with 0.85 THEN the Finance Tracker SHALL give the transaction the converted amount 17.00 GBP for the household
- **AC-107-2:** WHEN a person overrides the exchange rate of their transaction to the household base currency THEN the Finance Tracker SHALL NOT change the transaction's converted amount in their personal base currency

### REQ-108: Rate needed when none is published

**Statement:** If the rate source has published no exchange rate between a transaction's currency and a base currency it must be converted to on or before the transaction's date, then the Finance Tracker shall refuse to record the transaction until the person enters an overridden rate.
**Rationale:** A transaction must always have a converted amount, also in a currency the rate source does not cover.
**Depends on:** REQ-102, REQ-106, REQ-107

#### Acceptance criteria

- **AC-108-1:** WHEN a person records a transaction in a currency for which the rate source publishes no rate to their personal base currency AND enters no rate THEN the Finance Tracker SHALL refuse to record the transaction
- **AC-108-2:** WHEN a person records a transaction in a currency for which the rate source publishes no rate to their personal base currency AND enters the rate 0.0015 THEN the Finance Tracker SHALL record the transaction with that overridden rate

### REQ-109: Rate needed when a transaction starts to count for a household

**Statement:** If a transaction starts to count for a household and the rate source has published no exchange rate between the transaction's currency and the household's base currency on or before the transaction's date, then the Finance Tracker shall mark the transaction as awaiting a rate and leave it out of the household's figures until the person enters an overridden rate to the household's base currency.
**Rationale:** A transaction whose account is added to a household, or that is moved into a participation, may need a rate the rate source does not cover; the household's figures stay correct while the person supplies it.
**Depends on:** REQ-077, REQ-098, REQ-107

#### Acceptance criteria

- **AC-109-1:** WHEN an account in "XAF" with a transaction is added to a household with the base currency "EUR" AND the rate source publishes no rate from "XAF" to "EUR" THEN the Finance Tracker SHALL mark the transaction as awaiting a rate AND SHALL leave it out of the household's figures
- **AC-109-2:** WHEN a transaction is awaiting a rate AND the person enters the overridden rate 0.0015 to the household's base currency THEN the Finance Tracker SHALL give the transaction a converted amount for the household at that rate AND SHALL count it in the household's figures
