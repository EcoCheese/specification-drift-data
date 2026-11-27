# feature: recurring-payments
# requirements: REQ-181, REQ-182, REQ-183, REQ-184, REQ-185, REQ-186, REQ-187, REQ-188, REQ-189, REQ-190, REQ-191, REQ-192, REQ-193, REQ-194, REQ-195, REQ-196, REQ-197, REQ-198

Feature: Recurring payments

  @AC-181-1
  Scenario: TS-181-1-1 Create a recurring expense
    When Ana creates a recurring payment for an expense of 900.00 EUR from "Bank" in "Housing" every 1 month from 1 March 2026
    Then Ana's personal space shall have that recurring payment

  @AC-182-1
  Scenario: TS-182-1-1 Recurring refund
    When Ana creates a recurring payment for a refund
    Then the Finance Tracker shall refuse the recurring payment

  @AC-182-2
  Scenario: TS-182-2-1 Recurring settlement
    When Ana creates a recurring payment for a settlement
    Then the Finance Tracker shall refuse the recurring payment

  @AC-182-3
  Scenario: TS-182-3-1 Recurring transfer
    When Ana creates a recurring payment for a transfer of 200.00 EUR from "Bank" to "Savings" every 1 month
    Then Ana's personal space shall have that recurring payment

  @AC-183-1
  Scenario: TS-183-1-1 Interval of zero
    When Ana creates a recurring payment every 0 months
    Then the Finance Tracker shall refuse the recurring payment

  @AC-183-2
  Scenario: TS-183-2-1 Interval too long
    When Ana creates a recurring payment every 100 weeks
    Then the Finance Tracker shall refuse the recurring payment

  @AC-183-3
  Scenario: TS-183-3-1 Longest interval
    When Ana creates a recurring payment every 99 days
    Then the Finance Tracker shall not refuse the recurring payment

  @AC-184-1
  Scenario: TS-184-1-1 End date
    Given Ana's recurring payment every 1 month from 1 March 2026 has the end date 1 May 2026
    When the months up to June 2026 pass
    Then the Finance Tracker shall have recorded occurrences on 1 March, 1 April and 1 May 2026
    And the Finance Tracker shall not have recorded an occurrence on 1 June 2026

  @AC-184-2
  Scenario: TS-184-2-1 Number of occurrences
    Given Ana's recurring payment every 1 month from 1 March 2026 has 2 occurrences
    When the months up to May 2026 pass
    Then the Finance Tracker shall have recorded occurrences on 1 March and 1 April 2026
    And the Finance Tracker shall not have recorded an occurrence on 1 May 2026

  @AC-184-3
  Scenario: TS-184-3-1 No end
    Given Ana's recurring payment every 1 month from 1 March 2026 has no end date and no number of occurrences
    When the months up to December 2026 pass
    Then the Finance Tracker shall have recorded an occurrence on the 1st of every month from March to December 2026

  @AC-185-1
  Scenario: TS-185-1-1 Monthly from the 31st
    When Ana creates a recurring payment every 1 month starting on 31 January 2026
    Then its due dates shall be 31 January, 28 February, 31 March and 30 April 2026

  @AC-185-2
  Scenario: TS-185-2-1 Every two weeks
    When Ana creates a recurring payment every 2 weeks starting on Monday 2 March 2026
    Then its due dates shall be 2 March, 16 March and 30 March 2026

  @AC-185-3
  Scenario: TS-185-3-1 Yearly from 29 February
    When Ana creates a recurring payment every 1 year starting on 29 February 2028
    Then its next due date shall be 28 February 2029

  @AC-186-1
  Scenario: TS-186-1-1 Occurrence recorded on the due date
    Given Ana has a recurring expense of 900.00 EUR from "Bank" in "Housing" every 1 month from 1 March 2026
    When 1 April 2026 comes
    Then "Bank" shall have an expense of 900.00 EUR in "Housing" dated 1 April 2026

  @AC-187-1
  Scenario: TS-187-1-1 Missed due date caught up
    Given 1 April 2026 is a due date of Ana's recurring expense
    And the Finance Tracker was unavailable on 1 April 2026
    When the Finance Tracker becomes available on 2 April 2026
    Then the Finance Tracker shall record the occurrence dated 1 April 2026

  @AC-188-1
  Scenario: TS-188-1-1 Correct one occurrence
    Given Ana has a recurring expense of 60.00 EUR every 1 month
    And its occurrence of 1 April 2026 has been recorded
    When Ana changes the amount of that occurrence to 72.30 EUR
    Then the occurrence of 1 April 2026 shall have the amount 72.30 EUR
    And the occurrence of 1 May 2026 shall be recorded with 60.00 EUR

  @AC-189-1
  Scenario: TS-189-1-1 Occurrences within 30 days
    Given today is 1 March 2026
    And Ana has recurring payments due on 15 March and 31 March 2026
    When Ana looks at the upcoming occurrences
    Then the Finance Tracker shall show both occurrences

  @AC-189-2
  Scenario: TS-189-2-1 Occurrence beyond 30 days
    Given today is 1 March 2026
    And Ana has a recurring payment due on 1 April 2026
    When Ana looks at the upcoming occurrences
    Then the Finance Tracker shall not show that occurrence

  @AC-190-1
  Scenario: TS-190-1-1 New amount from the next occurrence
    Given Ana has a recurring rent of 900.00 EUR every 1 month from 1 March 2026
    And today is 15 April 2026
    When Ana changes the amount of the recurring rent to 950.00 EUR
    Then the occurrence of 1 April 2026 shall still have the amount 900.00 EUR
    And the occurrence of 1 May 2026 shall be recorded with 950.00 EUR

  @AC-191-1
  Scenario: TS-191-1-1 Delete a recurring payment
    Given Ana has a recurring subscription every 1 month from 1 March 2026
    And today is 15 April 2026
    When Ana deletes the recurring subscription
    Then the occurrence of 1 April 2026 shall still exist
    And the Finance Tracker shall not record an occurrence on 1 May 2026

  @AC-192-1
  Scenario: TS-192-1-1 Shared recurring rent
    Given Ana and Bo are members of the household "Home" with the base currency "EUR"
    And Ana has a recurring rent of 900.00 EUR from an account that takes part in the household, set to be shared equally between Ana and Bo
    When an occurrence is recorded
    Then it shall be a shared expense with a share of 450.00 EUR for Ana and 450.00 EUR for Bo

  @AC-193-1
  Scenario: TS-193-1-1 Occurrence in a closed account
    Given Ana has a recurring expense from the account "Old card"
    And "Old card" is a closed account
    When the due date of the recurring expense comes
    Then the Finance Tracker shall not record the occurrence
    And the Finance Tracker shall send Ana an email saying that it was skipped

  @AC-194-1
  Scenario: TS-194-1-1 Equal sharing member left
    Given Ana has a recurring expense of 900.00 EUR set to be shared equally between Ana, Bo and Cy
    And Cy has left the household
    When an occurrence is recorded
    Then Ana and Bo shall each have a share of 450.00 EUR
    And the Finance Tracker shall send Ana an email saying that Cy was left out

  @AC-194-2
  Scenario: TS-194-2-1 Percentage sharing member left
    Given Ana has a recurring expense of 900.00 EUR set to be shared with Ana at 50%, Bo at 30% and Cy at 20%
    And Cy has left the household
    When an occurrence is recorded
    Then Ana shall have a share of 630.00 EUR
    And Bo shall have a share of 270.00 EUR

  @AC-195-1
  Scenario: TS-195-1-1 Account no longer in the household
    Given Ana has a recurring expense set to be shared with Bo
    And its account no longer takes part in the household
    When an occurrence is recorded
    Then the occurrence shall not be shared
    And the Finance Tracker shall send Ana an email saying so

  @AC-195-2
  Scenario: TS-195-2-1 No other sharing member left
    Given Ana has a recurring expense set to be shared between Ana and Bo
    And Bo has left the household
    When an occurrence is recorded
    Then the occurrence shall not be shared

  @AC-196-1
  Scenario: TS-196-1-1 Exact shares with a changing converted amount
    Given Ana has a recurring expense of 100.00 USD set to be shared with Ana at 45.00 EUR and Bo at 45.00 EUR
    And the household has the base currency "EUR"
    When an occurrence is recorded with the converted amount 92.00 EUR for the household
    Then Ana shall have a share of 47.00 EUR
    And Bo shall have a share of 45.00 EUR

  @AC-197-1
  Scenario: TS-197-1-1 Recurring expense moves into the household
    Given Ana has a recurring expense in the personal category "Housing"
    And its account now takes part in the household
    And the household has the expense category "Housing"
    When an occurrence is recorded
    Then the occurrence shall have the household category "Housing"

  @AC-197-2
  Scenario: TS-197-2-1 Recurring expense moves out of the household
    Given Ana has a recurring expense in the household category "Housing"
    And its account no longer takes part in the household
    When an occurrence is recorded
    Then the occurrence shall have Ana's personal category "Housing"

  @AC-198-1
  Scenario: TS-198-1-1 Others see shared occurrences but not the recurring payment
    Given Ana has a recurring rent shared with Bo
    And an occurrence of it has been recorded
    When Bo looks at the household
    Then the Finance Tracker shall not show Bo the recurring payment
    And the Finance Tracker shall show Bo the shared expense recorded from it
