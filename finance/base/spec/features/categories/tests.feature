# feature: categories
# requirements: REQ-080, REQ-081, REQ-082, REQ-083, REQ-084, REQ-085, REQ-086, REQ-087, REQ-088, REQ-089, REQ-090, REQ-091, REQ-092, REQ-093, REQ-094, REQ-095, REQ-096

Feature: Categories

  @AC-080-1
  Scenario: TS-080-1-1 Create a personal category
    When Ana creates a category named "Pets" of the category kind expense in the personal space
    Then Ana's personal space shall have the personal category "Pets" of the category kind expense

  @AC-081-1
  Scenario: TS-081-1-1 Administrator creates a household category
    Given Ana is an administrator of the household "Home"
    When Ana creates a category named "Pets" of the category kind expense in the household
    Then the household shall have the household category "Pets" of the category kind expense

  @AC-081-2
  Scenario: TS-081-2-1 Member without the role creates a household category
    Given Bo is a member of the household "Home" who is not an administrator
    When Bo creates a category named "Games" in the household
    Then the household shall have no household category "Games"

  @AC-082-1
  Scenario: TS-082-1-1 Empty category name
    When a person sets an empty category name
    Then the Finance Tracker shall refuse the name

  @AC-082-2
  Scenario: TS-082-2-1 Category name one character too long
    When a person sets a category name of 31 characters
    Then the Finance Tracker shall refuse the name

  @AC-082-3
  Scenario: TS-082-3-1 Category name of the maximum length
    When a person sets a category name of 30 characters
    Then the Finance Tracker shall not refuse the name

  @AC-083-1
  Scenario: TS-083-1-1 Personal category name already used in the personal space
    Given Ana has the personal category "Pets"
    When Ana creates another personal category named "Pets"
    Then the Finance Tracker shall refuse the name

  @AC-083-2
  Scenario: TS-083-2-1 Personal category with the name of a household category
    Given Ana's household has the household category "Pets"
    And Ana has no personal category "Pets"
    When Ana creates a personal category named "Pets"
    Then the Finance Tracker shall not refuse the name

  @AC-084-1
  Scenario: TS-084-1-1 Category kind cannot be changed
    Given Ana has the personal category "Pets" of the category kind expense
    When Ana tries to change the category kind of "Pets" to income
    Then "Pets" shall be of the category kind expense

  @AC-085-1
  Scenario: TS-085-1-1 Starter categories of a new personal space
    When Ana signs up and the Finance Tracker creates Ana's personal space
    Then the personal space shall have exactly the expense categories Groceries, Housing, Utilities, Transport, Eating out, Health, Entertainment, Shopping and Other expenses
    And the personal space shall have exactly the income categories Salary and Other income

  @AC-086-1
  Scenario: TS-086-1-1 Starter categories of a new household
    When Ana creates the household "Home"
    Then the household shall have exactly the expense categories Groceries, Housing, Utilities, Transport, Eating out, Health, Entertainment, Shopping and Other expenses
    And the household shall have exactly the income categories Salary and Other income

  @AC-087-1
  Scenario: TS-087-1-1 Rename a personal category
    Given Ana's personal category "Shopping" has 3 transactions
    When Ana renames "Shopping" to "Clothes"
    Then Ana shall have the personal category "Clothes"
    And the 3 transactions shall have the category "Clothes"

  @AC-087-2
  Scenario: TS-087-2-1 Administrator renames a household category
    Given Ana is an administrator of the household "Home"
    And the household has the household category "Shopping"
    When Ana renames "Shopping" to "Clothes"
    Then the household shall have the household category "Clothes"

  @AC-087-3
  Scenario: TS-087-3-1 Member without the role renames a household category
    Given Bo is a member of the household "Home" who is not an administrator
    And the household has the household category "Shopping"
    When Bo renames "Shopping" to "Toys"
    Then the household shall have the household category "Shopping"

  @AC-088-1
  Scenario: TS-088-1-1 Delete an unused personal category
    Given Ana's personal category "Pets" has no transactions
    When Ana deletes "Pets"
    Then Ana shall have no personal category "Pets"

  @AC-088-2
  Scenario: TS-088-2-1 Member without the role deletes a household category
    Given Bo is a member of the household "Home" who is not an administrator
    And the household category "Pets" has no transactions
    When Bo deletes "Pets"
    Then the household shall have the household category "Pets"

  @AC-089-1
  Scenario: TS-089-1-1 Delete a used category with a replacement
    Given Ana's personal expense category "Shopping" has 5 transactions
    When Ana deletes "Shopping" and chooses the personal expense category "Other expenses" as the replacement category
    Then the 5 transactions shall have the category "Other expenses"
    And Ana shall have no personal category "Shopping"

  @AC-089-2
  Scenario: TS-089-2-1 Delete a used category without a replacement
    Given Ana's personal category "Shopping" has 5 transactions
    When Ana deletes "Shopping" without choosing a replacement category
    Then Ana shall have the personal category "Shopping"

  @AC-089-3
  Scenario: TS-089-3-1 Replacement of the other category kind
    Given Ana's personal expense category "Shopping" has 5 transactions
    When Ana deletes "Shopping" and chooses the income category "Other income" as the replacement category
    Then Ana shall have the personal category "Shopping"

  @AC-089-4
  Scenario: TS-089-4-1 Delete a household category used by two members
    Given Ana is an administrator of the household "Home"
    And Ana and Bo each have transactions in the household category "Shopping"
    When Ana deletes "Shopping" and chooses the household category "Other expenses" as the replacement category
    Then Ana's and Bo's transactions shall have the household category "Other expenses"

  @AC-090-1
  Scenario: TS-090-1-1 Expense with an income category
    When Ana gives an expense the category "Salary" of the category kind income
    Then the Finance Tracker shall refuse the category

  @AC-090-2
  Scenario: TS-090-2-1 Expense with an expense category
    When Ana gives an expense the category "Groceries" of the category kind expense
    Then the Finance Tracker shall not refuse the category

  @AC-091-1
  Scenario: TS-091-1-1 Categories for an account outside the household
    Given Bo is a member of the household "Home"
    And Bo's account "Bo's savings" does not take part in the household
    When Bo chooses the category of a transaction in "Bo's savings"
    Then the Finance Tracker shall offer only Bo's personal categories

  @AC-092-1
  Scenario: TS-092-1-1 Categories for a transaction that counts for the household
    Given Bo's account "Bo's card" takes part in the household "Home"
    When Bo chooses the category of a transaction in "Bo's card" dated during the participation
    Then the Finance Tracker shall offer only the household categories of "Home"

  @AC-093-1
  Scenario: TS-093-1-1 Matching household category
    Given Bo's account "Bo's card" has a transaction dated 15 March 2026 in the personal category "Groceries"
    And the household "Home" has the expense category "Groceries"
    When Bo adds "Bo's card" to the household on 10 March 2026
    Then the transaction shall have the household category "Groceries"

  @AC-094-1
  Scenario: TS-094-1-1 No matching household category
    Given Bo's account "Bo's card" has a transaction dated 15 March 2026 in the personal category "Pets"
    And the household "Home" has no expense category "Pets"
    When Bo adds "Bo's card" to the household on 10 March 2026
    Then the Finance Tracker shall count the transaction for the household as uncategorised

  @AC-094-2
  Scenario: TS-094-2-1 Categorise an uncategorised transaction
    Given a transaction of Bo's counts for the household "Home" as uncategorised
    When Bo gives the transaction the household category "Other expenses"
    Then the Finance Tracker shall count the transaction for the household in "Other expenses"

  @AC-095-1
  Scenario: TS-095-1-1 Participation ends with a matching personal category
    Given Bo's account "Bo's card" has transactions in the household category "Groceries"
    And Bo has the personal expense category "Groceries"
    When Bo withdraws "Bo's card" from the household
    Then those transactions shall have the personal category "Groceries" in Bo's personal space
    And the Finance Tracker shall keep counting them for the household in the household category "Groceries"

  @AC-095-2
  Scenario: TS-095-2-1 Participation ends without a matching personal category
    Given Bo's account "Bo's card" has transactions in the household category "Car"
    And Bo has no personal expense category "Car"
    When Bo leaves the household
    Then Bo shall have the personal expense category "Car"
    And those transactions shall have the personal category "Car" in Bo's personal space

  @AC-096-1
  Scenario: TS-096-1-1 Transaction moved out of the household
    Given Bo's transaction in "Bo's card" has the household category "Groceries"
    And Bo's account "Bo's savings" does not take part in the household
    When Bo moves the transaction to "Bo's savings"
    Then the transaction shall have the personal category "Groceries"
    And the Finance Tracker shall not count it for the household
