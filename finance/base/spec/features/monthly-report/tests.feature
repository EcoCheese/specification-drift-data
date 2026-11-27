# feature: monthly-report
# requirements: REQ-199, REQ-200, REQ-201, REQ-202, REQ-203, REQ-204, REQ-205, REQ-206, REQ-207, REQ-208, REQ-209, REQ-210

Feature: Monthly report

  @AC-199-1
  Scenario: TS-199-1-1 Household report produced
    Given the household "Home" has 2 members
    When 1 April 2026 begins
    Then the Finance Tracker shall produce the household report of March 2026 for "Home"

  @AC-199-2
  Scenario: TS-199-2-1 No report for an archived household
    Given the household "Old flat" is an archived household
    When 1 April 2026 begins
    Then the Finance Tracker shall not produce a household report for "Old flat"

  @AC-200-1
  Scenario: TS-200-1-1 Personal report for a space created on the last day
    Given Ana's personal space was created on 31 March 2026
    When 1 April 2026 begins
    Then the Finance Tracker shall produce Ana's personal report of March 2026

  @AC-200-2
  Scenario: TS-200-2-1 No personal report before the space existed
    Given Bo's personal space was created on 1 April 2026
    When 1 April 2026 begins
    Then the Finance Tracker shall not produce a personal report of March 2026 for Bo

  @AC-201-1
  Scenario: TS-201-1-1 Category with a limit and carry-over
    Given in March 2026 "Groceries" had a monthly limit of 400.00 EUR, a carried amount of 50.00 EUR, spending of 300.00 EUR and carry-over on
    When the report of March 2026 is produced
    Then the report shall show for "Groceries" a monthly limit of 400.00 EUR, a carried amount of 50.00 EUR, an available amount of 450.00 EUR, spending of 300.00 EUR, a remaining amount of 150.00 EUR and 150.00 EUR carried into April 2026

  @AC-201-2
  Scenario: TS-201-2-1 Category without a limit
    Given in March 2026 "Health" had no monthly limit and spending of 45.00 EUR
    When the report of March 2026 is produced
    Then the report shall show spending of 45.00 EUR for "Health" without a monthly limit

  @AC-202-1
  Scenario: TS-202-1-1 Overspent category
    Given in March 2026 "Groceries" had an available amount of 400.00 EUR and spending of 400.01 EUR
    When the report of March 2026 is produced
    Then the report shall mark "Groceries" as overspent

  @AC-202-2
  Scenario: TS-202-2-1 Category spent exactly to its available amount
    Given in March 2026 "Groceries" had an available amount of 400.00 EUR and spending of 400.00 EUR
    When the report of March 2026 is produced
    Then the report shall not mark "Groceries" as overspent

  @AC-203-1
  Scenario: TS-203-1-1 Uncategorised spending in the household report
    Given the household "Home" had 25.00 EUR of uncategorised spending in March 2026
    When the household report of March 2026 is produced
    Then the report shall show 25.00 EUR of uncategorised spending

  @AC-204-1
  Scenario: TS-204-1-1 Personal totals without transfers
    Given in March 2026 Ana's personal spending was 1200.00 EUR across all categories
    And Ana's income in March 2026 was 2500.00 EUR
    And Ana made a transfer of 500.00 EUR to savings in March 2026
    When Ana's personal report of March 2026 is produced
    Then the report shall show total spending of 1200.00 EUR
    And the report shall show total income of 2500.00 EUR

  @AC-204-2
  Scenario: TS-204-2-1 Household total includes uncategorised spending
    Given in March 2026 the household "Home" had 1800.00 EUR of spending in its categories and 25.00 EUR of uncategorised spending
    When the household report of March 2026 is produced
    Then the report shall show total spending of 1825.00 EUR

  @AC-205-1
  Scenario: TS-205-1-1 More than the previous month
    Given the report of February 2026 shows total spending of 1100.00 EUR
    When the report of March 2026 is produced with total spending of 1200.00 EUR
    Then the report shall show a change of 100.00 EUR more than the previous month

  @AC-205-2
  Scenario: TS-205-2-1 No previous report
    Given there is no report of February 2026
    When the report of March 2026 is produced
    Then the report shall not show a change against the previous month

  @AC-206-1
  Scenario: TS-206-1-1 Backdated expense after the report
    Given the report of March 2026 shows spending of 300.00 EUR in "Groceries"
    When on 5 April 2026 a person records an expense of 20.00 EUR in "Groceries" dated 30 March 2026
    Then the report of March 2026 shall still show spending of 300.00 EUR in "Groceries"

  @AC-207-1
  Scenario: TS-207-1-1 Household report emailed to the members
    Given the household "Home" has the members Ana and Bo
    And neither has switched report emails off
    When the household report of March 2026 is produced
    Then the Finance Tracker shall send it by email to Ana and Bo

  @AC-207-2
  Scenario: TS-207-2-1 Personal report emailed to its person
    Given Ana and Bo are members of the household "Home"
    And Ana has not switched report emails off
    When Ana's personal report of March 2026 is produced
    Then the Finance Tracker shall send it by email to Ana only

  @AC-208-1
  Scenario: TS-208-1-1 Report emails switched off
    Given Bo is a member of the household "Home"
    And Bo has switched report emails off
    When the household report of March 2026 is produced
    Then the Finance Tracker shall not send it to Bo by email
    And Bo shall be able to open it

  @AC-208-2
  Scenario: TS-208-2-1 Report emails switched on again
    Given Bo had switched report emails off
    And Bo switches report emails on again
    When the next report is produced
    Then the Finance Tracker shall send it to Bo by email

  @AC-209-1
  Scenario: TS-209-1-1 New member opens an older household report
    Given Cy joined the household "Home" in May 2026
    When Cy opens the household report of March 2026
    Then the Finance Tracker shall show Cy the report

  @AC-209-2
  Scenario: TS-209-2-1 Former member opens a household report
    Given Bo was a member of the household "Home" in March 2026
    And Bo has left the household
    When Bo tries to open the household report of March 2026
    Then the Finance Tracker shall not show Bo the report

  @AC-210-1
  Scenario: TS-210-1-1 Another member opens a personal report
    Given Ana and Bo are members of the household "Home"
    When Bo tries to open Ana's personal report of March 2026
    Then the Finance Tracker shall not show it to Bo
