# feature: budgets
# requirements: REQ-158, REQ-159, REQ-160, REQ-161, REQ-162, REQ-163, REQ-164, REQ-165, REQ-166, REQ-167, REQ-168, REQ-169, REQ-170, REQ-171, REQ-172, REQ-173, REQ-174, REQ-175, REQ-176, REQ-177, REQ-178, REQ-179, REQ-180

Feature: Budgets

  @AC-158-1
  Scenario: TS-158-1-1 Administrator sets a household limit
    Given Ana is an administrator of the household "Home" with the base currency "EUR"
    And the current month is March 2026
    When Ana sets a monthly limit of 400.00 EUR on the household category "Groceries"
    Then the household budget shall have a monthly limit of 400.00 EUR on "Groceries" for March 2026
    And the household budget shall have a monthly limit of 400.00 EUR on "Groceries" for April 2026

  @AC-158-2
  Scenario: TS-158-2-1 Member without the role sets a household limit
    Given Bo is a member of the household "Home" who is not an administrator
    When Bo sets a monthly limit of 400.00 EUR on the household category "Groceries" in the household budget
    Then the household budget shall have no monthly limit on "Groceries"

  @AC-159-1
  Scenario: TS-159-1-1 Set a personal limit
    Given Ana's personal space has the base currency "EUR"
    And the current month is March 2026
    When Ana sets a monthly limit of 100.00 EUR on the personal category "Eating out"
    Then Ana's personal budget shall have a monthly limit of 100.00 EUR on "Eating out" for March 2026 and every later month

  @AC-159-2
  Scenario: TS-159-2-1 Personal limit on a household category
    Given Bo is a member of the household "Home"
    And the household budget has no monthly limit on "Groceries"
    When Bo sets a monthly limit of 150.00 EUR on the household category "Groceries" in Bo's personal budget
    Then Bo's personal budget shall have a monthly limit of 150.00 EUR on "Groceries"
    And the household budget shall still have no monthly limit on "Groceries"

  @AC-160-1
  Scenario: TS-160-1-1 Zero limit
    When Ana sets a monthly limit of 0.00 EUR on "Eating out"
    Then the Finance Tracker shall refuse the monthly limit

  @AC-160-2
  Scenario: TS-160-2-1 Smallest positive limit
    When Ana sets a monthly limit of 0.01 EUR on "Eating out"
    Then the Finance Tracker shall not refuse the monthly limit

  @AC-161-1
  Scenario: TS-161-1-1 Limit on an income category
    When Ana sets a monthly limit on the income category "Salary"
    Then the Finance Tracker shall refuse the monthly limit

  @AC-162-1
  Scenario: TS-162-1-1 Change a limit
    Given "Groceries" has had a monthly limit of 400.00 EUR since January 2026
    And the current month is March 2026
    When the monthly limit of "Groceries" is changed to 450.00 EUR
    Then the monthly limit of "Groceries" shall be 400.00 EUR for February 2026
    And the monthly limit of "Groceries" shall be 450.00 EUR for March 2026

  @AC-162-2
  Scenario: TS-162-2-1 Remove a limit
    Given "Groceries" has had a monthly limit of 400.00 EUR since January 2026
    And the current month is March 2026
    When the monthly limit of "Groceries" is removed
    Then "Groceries" shall have no monthly limit for March 2026
    And the monthly limit of "Groceries" shall be 400.00 EUR for February 2026

  @AC-163-1
  Scenario: TS-163-1-1 Expense on the last day of the month
    When Ana records an expense dated 31 March 2026
    Then the Finance Tracker shall count it in the spending of March 2026

  @AC-163-2
  Scenario: TS-163-2-1 Expense on the first day of the next month
    When Ana records an expense dated 1 April 2026
    Then the Finance Tracker shall not count it in the spending of March 2026

  @AC-164-1
  Scenario: TS-164-1-1 Household spending from several members
    Given Ana and Bo are members of the household "Home" with the base currency "EUR"
    And in March 2026 Ana has expenses of 120.00 EUR in "Groceries" that count for the household
    And in March 2026 Bo has expenses of 80.00 EUR and a refund of 20.00 EUR in "Groceries" that count for the household
    When Ana looks at the household budget for March 2026
    Then the household spending in "Groceries" shall be 180.00 EUR

  @AC-164-2
  Scenario: TS-164-2-1 Shared expense counts in full for the household
    Given Ana and Bo are members of the household "Home" with the base currency "EUR"
    When Ana pays a shared expense of 60.00 EUR in "Groceries" shared equally with Bo
    Then the household spending in "Groceries" shall include 60.00 EUR

  @AC-164-3
  Scenario: TS-164-3-1 Expense outside the household
    Given Bo's account "Bo's savings" does not take part in the household "Home"
    When Bo records an expense in "Groceries" in "Bo's savings"
    Then the household spending shall not include it

  @AC-165-1
  Scenario: TS-165-1-1 Personal spending with a refund
    Given Ana's personal space has the base currency "EUR"
    And in March 2026 Ana has expenses of 50.00 EUR and a refund of 10.00 EUR in the personal category "Shopping"
    When Ana looks at the personal budget for March 2026
    Then Ana's personal spending in "Shopping" shall be 40.00 EUR

  @AC-165-2
  Scenario: TS-165-2-1 Personal spending with an own expense and a share
    Given Ana's personal space has the base currency "EUR"
    And Ana has an expense of 30.00 EUR in the household category "Groceries" that is not shared
    And Ana has a share of 15.00 EUR in a shared expense paid by Bo in "Groceries"
    When Ana looks at the personal budget
    Then Ana's personal spending in "Groceries" shall be 45.00 EUR

  @AC-166-1
  Scenario: TS-166-1-1 Uncategorised household spending
    Given an expense of 25.00 EUR counts for the household "Home" as uncategorised in March 2026
    When a member looks at the household budget for March 2026
    Then the Finance Tracker shall show 25.00 EUR of uncategorised spending
    And no household category shall include it

  @AC-167-1
  Scenario: TS-167-1-1 Available and remaining amounts
    Given "Groceries" has a monthly limit of 400.00 EUR and a carried amount of 50.00 EUR for March 2026
    And the spending in "Groceries" for March 2026 is 300.00 EUR
    When Ana looks at the budget for March 2026
    Then "Groceries" shall have an available amount of 450.00 EUR
    And "Groceries" shall have a remaining amount of 150.00 EUR

  @AC-167-2
  Scenario: TS-167-2-1 Negative remaining amount
    Given "Groceries" has an available amount of 400.00 EUR for March 2026
    And the spending in "Groceries" for March 2026 is 430.00 EUR
    When Ana looks at the budget for March 2026
    Then "Groceries" shall have a remaining amount of -30.00 EUR

  @AC-168-1
  Scenario: TS-168-1-1 Administrator switches carry-over on
    Given Ana is an administrator of the household "Home"
    And the current month is March 2026
    When Ana switches carry-over on for the household category "Groceries"
    Then carry-over shall be on for "Groceries" in the household budget from March 2026 onwards

  @AC-168-2
  Scenario: TS-168-2-1 Member without the role switches carry-over on
    Given Bo is a member of the household "Home" who is not an administrator
    When Bo switches carry-over on for the household category "Groceries" in the household budget
    Then carry-over shall stay off for "Groceries" in the household budget

  @AC-169-1
  Scenario: TS-169-1-1 Leftover carried into the next month
    Given carry-over is on for "Groceries"
    And the remaining amount of "Groceries" for March 2026 is 50.00 EUR
    And the monthly limit of "Groceries" for April 2026 is 400.00 EUR
    When Ana looks at the budget for April 2026
    Then "Groceries" shall have an available amount of 450.00 EUR

  @AC-169-2
  Scenario: TS-169-2-1 Overspending carried into the next month
    Given carry-over is on for "Groceries"
    And the remaining amount of "Groceries" for March 2026 is -30.00 EUR
    And the monthly limit of "Groceries" for April 2026 is 400.00 EUR
    When Ana looks at the budget for April 2026
    Then "Groceries" shall have an available amount of 370.00 EUR

  @AC-169-3
  Scenario: TS-169-3-1 Carried amounts accumulate
    Given carry-over is on for "Groceries" with a monthly limit of 400.00 EUR since March 2026
    And the spending in "Groceries" is 380.00 EUR in March 2026 and 390.00 EUR in April 2026
    When Ana looks at the budget for May 2026
    Then "Groceries" shall have an available amount of 430.00 EUR

  @AC-169-4
  Scenario: TS-169-4-1 Nothing carried while carry-over is off
    Given carry-over is off for "Groceries" in March 2026
    And the remaining amount of "Groceries" for March 2026 is 50.00 EUR
    When Ana looks at the budget for April 2026
    Then "Groceries" shall have a carried amount of 0.00 EUR

  @AC-170-1
  Scenario: TS-170-1-1 Spending reaches 80%
    Given the available amount of "Groceries" in the current month is 400.00 EUR
    And the spending in "Groceries" in the current month is 310.00 EUR
    When an expense of 10.00 EUR in "Groceries" is recorded in the current month
    Then the Finance Tracker shall send a budget warning that 80% of the available amount has been reached

  @AC-170-2
  Scenario: TS-170-2-1 Spending just below 80%
    Given the available amount of "Groceries" in the current month is 400.00 EUR
    And the spending in "Groceries" in the current month is 300.00 EUR
    When an expense of 19.99 EUR in "Groceries" is recorded in the current month
    Then the Finance Tracker shall not send a budget warning

  @AC-170-3
  Scenario: TS-170-3-1 Reaching 80% a second time in the month
    Given a budget warning for 80% of "Groceries" was sent in the current month
    And a refund has since taken the spending in "Groceries" below 80% of its available amount
    When an expense takes the spending in "Groceries" to 80% again in the current month
    Then the Finance Tracker shall not send another budget warning for 80%

  @AC-171-1
  Scenario: TS-171-1-1 Spending exceeds the available amount
    Given the available amount of "Groceries" in the current month is 400.00 EUR
    And the spending in "Groceries" in the current month is 395.00 EUR
    When an expense of 5.01 EUR in "Groceries" is recorded in the current month
    Then the Finance Tracker shall send a budget warning that the available amount has been exceeded

  @AC-171-2
  Scenario: TS-171-2-1 Spending equals the available amount
    Given the available amount of "Groceries" in the current month is 400.00 EUR
    And the spending in "Groceries" in the current month is 395.00 EUR
    When an expense of 5.00 EUR in "Groceries" is recorded in the current month
    Then the Finance Tracker shall not send a budget warning that the available amount has been exceeded

  @AC-172-1
  Scenario: TS-172-1-1 Backdated expense in a past month
    Given the current month is April 2026
    When Ana records an expense dated 20 March 2026 that takes the spending in "Groceries" for March 2026 over its available amount
    Then the Finance Tracker shall not send a budget warning

  @AC-173-1
  Scenario: TS-173-1-1 Household warning to every member
    Given the household "Home" has the members Ana, Bo and Cy
    When a budget warning of the household budget is sent
    Then the Finance Tracker shall send it by email to Ana, Bo and Cy

  @AC-173-2
  Scenario: TS-173-2-1 Personal warning to the person only
    Given Ana and Bo are members of the household "Home"
    When a budget warning of Ana's personal budget is sent
    Then the Finance Tracker shall send it by email to Ana only

  @AC-174-1
  Scenario: TS-174-1-1 Member sees the household budget
    Given Bo is a member of the household "Home" who is not an administrator
    When Bo looks at the household budget
    Then the Finance Tracker shall show Bo the monthly limit, carried amount, available amount, spending and remaining amount of every household category
    And the Finance Tracker shall not show Bo the transactions of other members

  @AC-174-2
  Scenario: TS-174-2-1 Member cannot see another member's personal budget
    Given Ana and Bo are members of the household "Home"
    When Bo looks for Ana's personal budget
    Then the Finance Tracker shall not show it to Bo

  @AC-175-1
  Scenario: TS-175-1-1 Budget of a deleted category
    Given the category "Shopping" has a monthly limit of 100.00 EUR
    And the category "Other expenses" has a monthly limit of 200.00 EUR
    When "Shopping" is deleted with "Other expenses" as the replacement category
    Then there shall be no monthly limit on "Shopping"
    And "Other expenses" shall keep its monthly limit of 200.00 EUR
    And the spending of "Other expenses" shall include the moved transactions

  @AC-176-1
  Scenario: TS-176-1-1 Personal limit moves when leaving
    Given Bo's personal budget has a monthly limit of 300.00 EUR with carry-over on the household category "Groceries"
    And Bo has no personal category "Groceries"
    When Bo leaves the household
    Then Bo's personal category "Groceries" shall have a monthly limit of 300.00 EUR with carry-over and the same carried amount

  @AC-177-1
  Scenario: TS-177-1-1 Existing personal limit kept when leaving
    Given Bo's personal budget has a monthly limit of 300.00 EUR on the household category "Groceries"
    And Bo's personal category "Groceries" has a monthly limit of 250.00 EUR
    When Bo leaves the household
    Then Bo's personal category "Groceries" shall have a monthly limit of 250.00 EUR

  @AC-178-1
  Scenario: TS-178-1-1 Former member sets a limit on a household category
    Given Bo has left the household "Home"
    When Bo sets a monthly limit on a household category of "Home"
    Then the Finance Tracker shall not apply it

  @AC-179-1
  Scenario: TS-179-1-1 Category without a limit
    Given the household category "Health" has no monthly limit
    And the household spending in "Health" for March 2026 is 45.00 EUR
    When a member looks at the household budget for March 2026
    Then the Finance Tracker shall show 45.00 EUR of spending in "Health"
    And "Health" shall have no available or remaining amount

  @AC-180-1
  Scenario: TS-180-1-1 Deleting a past expense updates the carried amount
    Given carry-over is on for "Groceries"
    And an expense of 20.00 EUR in "Groceries" is dated in March 2026
    And the current month is April 2026
    When the expense is deleted
    Then the spending in "Groceries" for March 2026 shall be 20.00 EUR lower
    And the carried amount of "Groceries" into April 2026 shall be 20.00 EUR higher
