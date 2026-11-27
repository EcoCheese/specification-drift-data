# feature: shared-expenses
# requirements: REQ-129, REQ-130, REQ-131, REQ-132, REQ-133, REQ-134, REQ-135, REQ-136, REQ-137, REQ-138, REQ-139, REQ-140, REQ-141, REQ-142, REQ-143, REQ-144, REQ-145, REQ-146, REQ-147, REQ-148, REQ-149, REQ-150, REQ-151, REQ-152, REQ-153, REQ-154, REQ-155, REQ-156, REQ-157

Feature: Shared expenses

  Background:
    Given Ana, Bo, Cy and Di are members of the household "Home" with the base currency "EUR"

  @AC-129-1
  Scenario: TS-129-1-1 Share an expense
    Given Ana has an expense that counts for the household
    When Ana shares the expense with Ana and Bo
    Then the expense shall be a shared expense with a share for Ana and a share for Bo

  @AC-130-1
  Scenario: TS-130-1-1 Share an expense outside the household
    Given Ana's account "Savings" does not take part in the household
    And Ana has an expense in "Savings"
    When Ana shares the expense with Bo
    Then the Finance Tracker shall refuse to share it

  @AC-130-2
  Scenario: TS-130-2-1 Share an income
    Given Ana has an income that counts for the household
    When Ana shares the income with Bo
    Then the Finance Tracker shall refuse to share it

  @AC-130-3
  Scenario: TS-130-3-1 Share a transfer
    Given Ana has a transfer
    When Ana shares the transfer with Bo
    Then the Finance Tracker shall refuse to share it

  @AC-131-1
  Scenario: TS-131-1-1 Share only with oneself
    Given Ana has an expense that counts for the household
    When Ana shares the expense only with Ana
    Then the Finance Tracker shall refuse to share it

  @AC-131-2
  Scenario: TS-131-2-1 Share with a person outside the household
    Given Ana has an expense that counts for the household
    And Eve is not a member of the household
    When Ana shares the expense with Eve
    Then the Finance Tracker shall refuse to share it

  @AC-131-3
  Scenario: TS-131-3-1 Share only with another member
    Given Ana has an expense that counts for the household
    When Ana shares the expense with Bo only
    Then the expense shall be a shared expense with a share for Bo only

  @AC-132-1
  Scenario: TS-132-1-1 Shares in the household's base currency
    Given Ana has an expense of 50.00 USD with the converted amount 46.00 EUR for the household
    When Ana shares the expense equally with Ana and Bo
    Then the shares shall be in "EUR" and add up to 46.00 EUR

  @AC-133-1
  Scenario: TS-133-1-1 Equal shares without a remainder
    Given Ana has an expense of 30.00 EUR that counts for the household
    When Ana shares it equally between Ana, Bo and Cy
    Then Ana, Bo and Cy shall each have a share of 10.00 EUR

  @AC-133-2
  Scenario: TS-133-2-1 Remainder goes to the payer
    Given Ana has an expense of 10.00 EUR that counts for the household
    When Ana shares it equally between Ana, Bo and Cy
    Then Ana shall have a share of 3.34 EUR
    And Bo and Cy shall each have a share of 3.33 EUR

  @AC-133-3
  Scenario: TS-133-3-1 Remainder goes to the first name when the payer is not sharing
    Given Ana has an expense of 10.00 EUR that counts for the household
    When Ana shares it equally between Bo, Cy and Di only
    Then Bo shall have a share of 3.34 EUR
    And Cy and Di shall each have a share of 3.33 EUR

  @AC-134-1
  Scenario: TS-134-1-1 Shares by percentage
    Given Ana has an expense of 100.00 EUR that counts for the household
    When Ana shares it with Ana at 60% and Bo at 40%
    Then Ana shall have a share of 60.00 EUR
    And Bo shall have a share of 40.00 EUR

  @AC-134-2
  Scenario: TS-134-2-1 Percentages that do not add up
    Given Ana has an expense of 100.00 EUR that counts for the household
    When Ana shares it with Ana at 60% and Bo at 39%
    Then the Finance Tracker shall refuse to share it

  @AC-135-1
  Scenario: TS-135-1-1 Exact shares
    Given Ana has an expense of 50.00 EUR that counts for the household
    When Ana shares it with Ana at 35.00 EUR and Bo at 15.00 EUR
    Then Ana shall have a share of 35.00 EUR
    And Bo shall have a share of 15.00 EUR

  @AC-135-2
  Scenario: TS-135-2-1 Exact shares that do not add up
    Given Ana has an expense of 50.00 EUR that counts for the household
    When Ana shares it with Ana at 35.00 EUR and Bo at 14.99 EUR
    Then the Finance Tracker shall refuse to share it

  @AC-136-1
  Scenario: TS-136-1-1 Another member's share is owed to the payer
    When Ana pays a shared expense with a share of 15.00 EUR for Bo
    Then the Finance Tracker shall count 15.00 EUR as owed by Bo to Ana

  @AC-136-2
  Scenario: TS-136-2-1 The payer's own share is owed by nobody
    When Ana pays a shared expense with a share of 35.00 EUR for Ana
    Then the Finance Tracker shall not count Ana's share as owed by anyone

  @AC-137-1
  Scenario: TS-137-1-1 Share a refund
    Given Ana has a refund of 20.00 EUR that counts for the household
    When Ana shares the refund equally with Ana and Bo
    Then the Finance Tracker shall count 10.00 EUR as owed by Ana to Bo

  @AC-138-1
  Scenario: TS-138-1-1 Net member balance
    Given Bo owes Ana 40.00 EUR from shared expenses
    And Ana owes Bo 15.00 EUR from shared expenses
    When Ana looks at the member balance with Bo
    Then the Finance Tracker shall show "Bo owes Ana 25.00 EUR"

  @AC-138-2
  Scenario: TS-138-2-1 Even member balance
    Given Bo owes Ana 20.00 EUR from shared expenses
    And Ana owes Bo 20.00 EUR from shared expenses
    When Bo looks at the member balance with Ana
    Then the Finance Tracker shall show a member balance of 0.00 EUR

  @AC-139-1
  Scenario: TS-139-1-1 Administrator cannot see another pair's balance
    Given Cy is an administrator of the household
    And Bo owes Ana 25.00 EUR
    When Cy looks at the household
    Then the Finance Tracker shall not show Cy the member balance between Ana and Bo

  @AC-140-1
  Scenario: TS-140-1-1 Sharing member sees the shared expense
    Given Ana paid a shared expense from Ana's account "Card" and shared it with Bo
    When Bo looks at the shared expense
    Then the Finance Tracker shall show Bo its date, converted amount for the household, household category, note, Ana's display name and all its shares
    And the Finance Tracker shall not show Bo the account "Card"

  @AC-140-2
  Scenario: TS-140-2-1 Member outside the sharing does not see it
    Given Ana paid a shared expense and shared it with Bo only
    When Cy looks at the household
    Then the Finance Tracker shall not show Cy the shared expense

  @AC-141-1
  Scenario: TS-141-1-1 Payer counts only the payer's own share
    Given Ana's personal base currency is "EUR"
    When Ana pays a shared expense of 50.00 EUR in "Groceries" with a share of 35.00 EUR for Ana and 15.00 EUR for Bo
    Then Ana's personal spending in "Groceries" shall include 35.00 EUR of it

  @AC-141-2
  Scenario: TS-141-2-1 Payer without a share counts nothing
    When Ana pays a shared expense of 30.00 EUR shared between Bo, Cy and Di only
    Then Ana's personal spending shall include nothing of it

  @AC-142-1
  Scenario: TS-142-1-1 Another member counts their share
    Given Bo's personal base currency is "EUR"
    When Ana pays a shared expense in "Groceries" with a share of 15.00 EUR for Bo
    Then Bo's personal spending in "Groceries" shall include 15.00 EUR

  @AC-142-2
  Scenario: TS-142-2-1 Another member's share in another personal base currency
    Given Bo's personal base currency is "GBP"
    And the automatic rate from "EUR" to "GBP" for 6 March 2026 is 0.8
    When Ana pays a shared expense dated 6 March 2026 with a share of 15.00 EUR for Bo
    Then Bo's personal spending shall include 12.00 GBP

  @AC-142-3
  Scenario: TS-142-3-1 Another member's share of a refund
    Given Bo's personal base currency is "EUR"
    When Ana shares a refund in "Shopping" with a share of 10.00 EUR for Bo
    Then Bo's personal spending in "Shopping" shall be 10.00 EUR lower

  @AC-143-1
  Scenario: TS-143-1-1 Equal shares follow a new amount
    Given Ana's shared expense of 30.00 EUR has equal shares for Ana and Bo
    When Ana changes its amount to 40.00 EUR
    Then Ana and Bo shall each have a share of 20.00 EUR

  @AC-144-1
  Scenario: TS-144-1-1 New amount with unchanged exact shares
    Given Ana's shared expense of 50.00 EUR has exact shares of 35.00 EUR for Ana and 15.00 EUR for Bo
    When Ana changes its amount to 60.00 EUR without changing the shares
    Then the Finance Tracker shall refuse the change

  @AC-144-2
  Scenario: TS-144-2-1 New amount with adjusted exact shares
    Given Ana's shared expense of 50.00 EUR has exact shares of 35.00 EUR for Ana and 15.00 EUR for Bo
    When Ana changes its amount to 60.00 EUR and the shares to 40.00 EUR for Ana and 20.00 EUR for Bo
    Then the expense shall have the amount 60.00 EUR
    And Bo shall have a share of 20.00 EUR

  @AC-145-1
  Scenario: TS-145-1-1 Delete a shared expense
    Given Ana's shared expense has a share of 15.00 EUR for Bo
    When Ana deletes the expense
    Then the Finance Tracker shall no longer count the 15.00 EUR as owed by Bo to Ana

  @AC-145-2
  Scenario: TS-145-2-1 Move a shared expense out of the household
    Given Ana's shared expense is in an account that takes part in the household
    And Ana's account "Savings" does not take part in the household
    When Ana moves the expense to "Savings"
    Then the expense shall no longer be a shared expense

  @AC-146-1
  Scenario: TS-146-1-1 Sharing members told about a change
    Given Ana's shared expense is shared with Ana, Bo and Cy
    When Ana changes the expense
    Then the Finance Tracker shall send an email about the change to Bo and Cy
    And the Finance Tracker shall not send it to Ana

  @AC-146-2
  Scenario: TS-146-2-1 Sharing members told about a new shared expense
    Given Ana has an expense that counts for the household
    When Ana shares the expense with Ana and Bo
    Then the Finance Tracker shall send an email about it to Bo
    And the Finance Tracker shall not send it to Ana

  @AC-147-1
  Scenario: TS-147-1-1 Record a settlement
    Given Bo owes Ana 25.00 EUR
    And Bo's account "Bank" is in "EUR"
    When Bo records a settlement of 25.00 EUR to Ana dated 31 March 2026 from "Bank" with 25.00 EUR leaving
    Then the balance of "Bank" shall be 25.00 EUR lower
    And the settlement shall wait for Ana's confirmation
    And the member balance shall still be "Bo owes Ana 25.00 EUR"

  @AC-147-2
  Scenario: TS-147-2-1 Settlement with a different amount leaving the same currency
    Given Bo's account "Bank" is in "EUR"
    When Bo records a settlement of 25.00 EUR to Ana from "Bank" with 24.00 EUR leaving
    Then the Finance Tracker shall refuse the settlement

  @AC-148-1
  Scenario: TS-148-1-1 Confirm a settlement
    Given Bo owes Ana 25.00 EUR
    And Bo's settlement of 25.00 EUR to Ana is waiting for confirmation
    When Ana confirms it into Ana's "EUR" account "Bank" with 25.00 EUR arriving
    Then the balance of Ana's "Bank" shall be 25.00 EUR higher
    And the member balance between Ana and Bo shall be 0.00 EUR

  @AC-148-2
  Scenario: TS-148-2-1 Confirm a settlement larger than the debt
    Given Bo owes Ana 10.00 EUR
    And Bo's settlement of 25.00 EUR to Ana is waiting for confirmation
    When Ana confirms it
    Then the member balance shall be "Ana owes Bo 15.00 EUR"

  @AC-149-1
  Scenario: TS-149-1-1 Decline a settlement
    Given Bo owes Ana 25.00 EUR
    And Bo's settlement of 25.00 EUR from Bo's account "Bank" is waiting for Ana's confirmation
    When Ana declines it
    Then the settlement shall no longer be in "Bank"
    And the member balance shall still be "Bo owes Ana 25.00 EUR"
    And the Finance Tracker shall send Bo an email saying that it was declined

  @AC-150-1
  Scenario: TS-150-1-1 Settlement is neither spending nor income
    Given Bo's settlement of 25.00 EUR to Ana dated 31 March 2026 has been confirmed
    When Bo and Ana look at their figures for March 2026
    Then Bo's spending shall not include the settlement
    And Ana's income shall not include the settlement

  @AC-151-1
  Scenario: TS-151-1-1 Different amount arriving in the same currency
    Given Bo's settlement of 25.00 EUR to Ana is waiting for confirmation
    When Ana confirms it into a "EUR" account with 24.00 EUR arriving
    Then the Finance Tracker shall refuse the amount

  @AC-151-2
  Scenario: TS-151-2-1 Amount arriving in another currency
    Given Bo's settlement of 25.00 EUR to Ana is waiting for confirmation
    When Ana confirms it into a "USD" account with 27.00 USD arriving
    Then the Finance Tracker shall not refuse the amount

  @AC-152-1
  Scenario: TS-152-1-1 Receive a settlement from a former member
    Given Bo owes Ana 25.00 EUR
    And Bo has left the household
    When Ana records a settlement of 25.00 EUR received from Bo into Ana's account "Bank"
    Then the balance of "Bank" shall be 25.00 EUR higher
    And the member balance between Ana and Bo shall be 0.00 EUR without confirmation

  @AC-152-2
  Scenario: TS-152-2-1 Pay a former member
    Given Ana owes Bo 25.00 EUR
    And Bo has left the household
    When Ana records a settlement of 25.00 EUR paid to Bo from Ana's account "Bank"
    Then the balance of "Bank" shall be 25.00 EUR lower
    And the member balance between Ana and Bo shall be 0.00 EUR

  @AC-153-1
  Scenario: TS-153-1-1 Former member cannot see the balance
    Given Bo owes Ana 25.00 EUR
    And Bo has left the household
    When Bo looks for the member balance with Ana
    Then the Finance Tracker shall not show it to Bo

  @AC-154-1
  Scenario: TS-154-1-1 Receiver leaves with a settlement waiting
    Given Bo owes Ana 25.00 EUR
    And Bo's settlement of 25.00 EUR to Ana is waiting for confirmation
    When Ana leaves the household
    Then the Finance Tracker shall reduce what Bo owes Ana by 25.00 EUR
    And the settlement shall not be recorded in any account of Ana's

  @AC-155-1
  Scenario: TS-155-1-1 Payer leaves with a settlement waiting
    Given Bo owes Ana 25.00 EUR
    And Bo's settlement of 25.00 EUR to Ana is waiting for confirmation
    And Bo has left the household
    When Ana confirms the settlement
    Then the member balance between Ana and Bo shall be 0.00 EUR

  @AC-156-1
  Scenario: TS-156-1-1 Shared expense kept after the payer's profile is deleted
    Given Bo paid a shared expense with a share of 15.00 EUR for Ana
    And Bo has left the household
    When Bo's profile is deleted
    Then Ana shall still see the shared expense
    And the Finance Tracker shall still count 15.00 EUR as owed by Ana to Bo

  @AC-157-1
  Scenario: TS-157-1-1 Deleted person shown under the last display name
    Given Bo's last display name was "Bo"
    And Bo has left the household
    When Bo's profile is deleted
    Then the member balance between Ana and Bo shall show "Bo"
