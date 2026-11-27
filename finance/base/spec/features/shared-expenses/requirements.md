---
feature: shared-expenses
requirements: [REQ-129, REQ-130, REQ-131, REQ-132, REQ-133, REQ-134, REQ-135, REQ-136, REQ-137, REQ-138, REQ-139, REQ-140, REQ-141, REQ-142, REQ-143, REQ-144, REQ-145, REQ-146, REQ-147, REQ-148, REQ-149, REQ-150, REQ-151, REQ-152, REQ-153, REQ-154, REQ-155, REQ-156, REQ-157]
depends_on_features: [personal-space, household-membership, accounts, categories, currency-conversion, transactions]
---

# Shared expenses

A member who pays for something on behalf of others in the household shares the expense with them, and the Finance Tracker keeps track of who owes whom. Members settle up by recording settlements, which the receiver confirms. This feature covers sharing expenses and refunds, how shares are set, member balances, settlements, and what happens when a member leaves or deletes their profile.

### REQ-129: Share an expense

**Statement:** When the payer of an expense that counts for their household shares it with members of the household, the Finance Tracker shall make the expense a shared expense with a share for each sharing member.
**Rationale:** Members who pay for each other need to know who owes whom.
**Depends on:** REQ-040, REQ-077, REQ-110

#### Acceptance criteria

- **AC-129-1:** WHEN Ana shares an expense of Ana's that counts for the household with Ana and Bo THEN the Finance Tracker SHALL make it a shared expense with a share for Ana and a share for Bo

### REQ-130: Only expenses and refunds that count for the household

**Statement:** If a person shares a transaction that is not an expense or a refund counting for their household, then the Finance Tracker shall refuse to share it.
**Rationale:** Sharing happens only between household members, about money the household sees.
**Depends on:** REQ-129

#### Acceptance criteria

- **AC-130-1:** WHEN a member shares an expense in an account that does not take part in the household THEN the Finance Tracker SHALL refuse to share it
- **AC-130-2:** WHEN a member shares an income that counts for the household THEN the Finance Tracker SHALL refuse to share it
- **AC-130-3:** WHEN a member shares a transfer THEN the Finance Tracker SHALL refuse to share it

### REQ-131: Sharing members

**Statement:** If the sharing members of a shared expense are not all members of the household, or do not include at least one member other than the payer, then the Finance Tracker shall refuse to share it.
**Rationale:** Sharing is only between household members, and sharing with oneself alone changes nothing.
**Depends on:** REQ-129

#### Acceptance criteria

- **AC-131-1:** WHEN Ana shares an expense only with Ana THEN the Finance Tracker SHALL refuse to share it
- **AC-131-2:** WHEN Ana shares an expense with Bo AND Bo is not a member of the household THEN the Finance Tracker SHALL refuse to share it
- **AC-131-3:** WHEN Ana shares an expense with Bo only AND Bo is a member of the household THEN the Finance Tracker SHALL make it a shared expense with a share for Bo only

### REQ-132: Shares in the household's base currency

**Statement:** The Finance Tracker shall set the shares of a shared expense in the household's base currency so that they add up to the expense's converted amount for the household.
**Rationale:** Members with different currencies settle up in one currency.
**Depends on:** REQ-098, REQ-129

#### Acceptance criteria

- **AC-132-1:** WHEN an expense of 50.00 USD with the converted amount 46.00 EUR for a household with the base currency "EUR" is shared THEN the Finance Tracker SHALL set its shares in "EUR" adding up to 46.00 EUR

### REQ-133: Equal shares

**Statement:** When the payer shares an expense equally, the Finance Tracker shall give every sharing member the same share, and shall add any amount left over by rounding to the minor unit to the payer's share, or, if the payer is not a sharing member, to the share of the sharing member whose display name comes first in alphabetical order.
**Rationale:** Splitting the bill evenly is the most common case, and the shares must add up exactly.
**Depends on:** REQ-101, REQ-132

#### Acceptance criteria

- **AC-133-1:** WHEN Ana shares an expense of 30.00 EUR equally between Ana, Bo and Cy THEN the Finance Tracker SHALL give each of them a share of 10.00 EUR
- **AC-133-2:** WHEN Ana shares an expense of 10.00 EUR equally between Ana, Bo and Cy THEN the Finance Tracker SHALL give Ana a share of 3.34 EUR AND Bo and Cy a share of 3.33 EUR each
- **AC-133-3:** WHEN Ana shares an expense of 10.00 EUR equally between Bo, Cy and Di only THEN the Finance Tracker SHALL give Bo a share of 3.34 EUR AND Cy and Di a share of 3.33 EUR each

### REQ-134: Shares by percentage

**Statement:** When the payer shares an expense by percentages that add up to 100%, the Finance Tracker shall give each sharing member their percentage of the expense, rounded to the minor unit, and shall add any amount left over by rounding as for equal shares.
**Rationale:** Members may agree to share costs in proportion, such as to their incomes.
**Depends on:** REQ-133

#### Acceptance criteria

- **AC-134-1:** WHEN Ana shares an expense of 100.00 EUR with Ana at 60% and Bo at 40% THEN the Finance Tracker SHALL give Ana a share of 60.00 EUR AND Bo a share of 40.00 EUR
- **AC-134-2:** WHEN Ana shares an expense with percentages that add up to 99% THEN the Finance Tracker SHALL refuse to share it

### REQ-135: Exact shares

**Statement:** When the payer shares an expense by exact amounts that add up to the expense's converted amount for the household, the Finance Tracker shall give each sharing member the amount set for them.
**Rationale:** Members may each have bought different things on the same receipt.
**Depends on:** REQ-132

#### Acceptance criteria

- **AC-135-1:** WHEN Ana shares an expense of 50.00 EUR with Ana at 35.00 EUR and Bo at 15.00 EUR THEN the Finance Tracker SHALL give Ana a share of 35.00 EUR AND Bo a share of 15.00 EUR
- **AC-135-2:** WHEN Ana shares an expense of 50.00 EUR with exact amounts that add up to 49.99 EUR THEN the Finance Tracker SHALL refuse to share it

### REQ-136: Shares are owed to the payer

**Statement:** The Finance Tracker shall count the share of every sharing member other than the payer as owed by that member to the payer.
**Rationale:** The payer paid for the others' shares.
**Depends on:** REQ-129

#### Acceptance criteria

- **AC-136-1:** WHEN Ana pays a shared expense with a share of 15.00 EUR for Bo THEN the Finance Tracker SHALL count 15.00 EUR as owed by Bo to Ana
- **AC-136-2:** WHEN Ana pays a shared expense with a share of 35.00 EUR for Ana THEN the Finance Tracker SHALL NOT count Ana's share as owed by anyone

### REQ-137: Share a refund

**Statement:** When the payer of a refund that counts for their household shares it with members of the household, the Finance Tracker shall set the shares as for an expense and count each share of a member other than the payer as owed by the payer to that member.
**Rationale:** Money returned for a shared purchase belongs to those who shared its cost.
**Depends on:** REQ-132, REQ-136

#### Acceptance criteria

- **AC-137-1:** WHEN Ana shares a refund of 20.00 EUR equally with Ana and Bo THEN the Finance Tracker SHALL count 10.00 EUR as owed by Ana to Bo

### REQ-138: Member balance

**Statement:** The Finance Tracker shall show each member, for every other member they have shared expenses, shared refunds or settlements with, one member balance that nets everything the two owe each other in the household's base currency.
**Rationale:** A member needs one figure per person to know whether to pay or to be paid.
**Depends on:** REQ-136, REQ-137, REQ-147

#### Acceptance criteria

- **AC-138-1:** WHEN Bo owes Ana 40.00 EUR from shared expenses AND Ana owes Bo 15.00 EUR from shared expenses THEN the Finance Tracker SHALL show Ana and Bo the member balance "Bo owes Ana 25.00 EUR"
- **AC-138-2:** WHEN Bo and Ana owe each other the same amount THEN the Finance Tracker SHALL show Ana and Bo a member balance of 0.00 EUR

### REQ-139: Member balances are private to the pair

**Statement:** The Finance Tracker shall show a member balance only to the two members it is between.
**Rationale:** What two members owe each other is their own business, including towards the administrators.
**Depends on:** REQ-138

#### Acceptance criteria

- **AC-139-1:** WHEN Cy, an administrator of the household, looks at the household THEN the Finance Tracker SHALL NOT show Cy the member balance between Ana and Bo

### REQ-140: What sharing members see

**Statement:** The Finance Tracker shall show a shared expense or shared refund to each of its sharing members with its date, its converted amount for the household, its household category, its note, the payer's display name and all its shares, and without the payer's account.
**Rationale:** Sharing members must be able to check what they owe, while the payer's accounts stay private.
**Depends on:** REQ-074, REQ-129

#### Acceptance criteria

- **AC-140-1:** WHEN Bo looks at a shared expense that Ana paid and shared with Bo THEN the Finance Tracker SHALL show Bo its date, converted amount for the household, household category, note, Ana's display name and all its shares AND SHALL NOT show Bo Ana's account
- **AC-140-2:** WHEN Cy is a member of the household but not a sharing member of a shared expense THEN the Finance Tracker SHALL NOT show Cy the shared expense

### REQ-141: The payer's personal spending counts only the payer's share

**Statement:** While an expense or a refund is shared, the Finance Tracker shall count in the payer's personal spending only the payer's own share, converted to the payer's personal base currency.
**Rationale:** The rest of the expense is money the others owe, not the payer's spending.
**Depends on:** REQ-097, REQ-129

#### Acceptance criteria

- **AC-141-1:** WHEN Ana pays a shared expense of 50.00 EUR in "Groceries" with a share of 35.00 EUR for Ana AND Ana's personal base currency is "EUR" THEN the Finance Tracker SHALL count 35.00 EUR in Ana's personal spending in "Groceries"
- **AC-141-2:** WHEN Ana pays a shared expense in which Ana has no share THEN the Finance Tracker SHALL count nothing of it in Ana's personal spending

### REQ-142: Other sharing members' personal spending counts their share

**Statement:** The Finance Tracker shall count each share of a sharing member other than the payer in that member's personal spending, in the household category of the shared expense or shared refund, converted to the member's personal base currency at the automatic rate of its date, adding a share of an expense and subtracting a share of a refund.
**Rationale:** What a member owes for a shared purchase is their own spending, even before they pay it back.
**Depends on:** REQ-102, REQ-129

#### Acceptance criteria

- **AC-142-1:** WHEN Ana pays a shared expense in "Groceries" with a share of 15.00 EUR for Bo AND Bo's personal base currency is "EUR" THEN the Finance Tracker SHALL count 15.00 EUR in Bo's personal spending in "Groceries"
- **AC-142-2:** WHEN Bo's share of a shared expense is 15.00 EUR AND Bo's personal base currency is "GBP" AND the automatic rate from "EUR" to "GBP" for the expense's date is 0.8 THEN the Finance Tracker SHALL count 12.00 GBP in Bo's personal spending
- **AC-142-3:** WHEN Ana shares a refund in "Shopping" with a share of 10.00 EUR for Bo AND Bo's personal base currency is "EUR" THEN the Finance Tracker SHALL reduce Bo's personal spending in "Shopping" by 10.00 EUR

### REQ-143: Shares follow a changed amount

**Statement:** When the payer changes the amount of a shared expense or shared refund with equal or percentage shares, the Finance Tracker shall recalculate the shares from the new converted amount for the household.
**Rationale:** The shares stay as agreed when the amount is corrected.
**Depends on:** REQ-125, REQ-133, REQ-134

#### Acceptance criteria

- **AC-143-1:** WHEN Ana changes the amount of a shared expense with equal shares for Ana and Bo from 30.00 EUR to 40.00 EUR THEN the Finance Tracker SHALL set Ana's and Bo's shares to 20.00 EUR each

### REQ-144: Exact shares must be adjusted with the amount

**Statement:** If the payer changes the amount of a shared expense or shared refund with exact shares and the shares no longer add up to its converted amount for the household, then the Finance Tracker shall refuse the change.
**Rationale:** Only the payer knows how the new amount divides between the members.
**Depends on:** REQ-125, REQ-135

#### Acceptance criteria

- **AC-144-1:** WHEN Ana changes the amount of a shared expense with exact shares of 35.00 EUR and 15.00 EUR from 50.00 EUR to 60.00 EUR without changing the shares THEN the Finance Tracker SHALL refuse the change
- **AC-144-2:** WHEN Ana changes the amount of a shared expense with exact shares from 50.00 EUR to 60.00 EUR AND changes the shares to 40.00 EUR and 20.00 EUR in the same change THEN the Finance Tracker SHALL make the change

### REQ-145: Sharing ends with the expense

**Statement:** When the payer deletes a shared expense or shared refund, or changes it so that it no longer counts for the household, the Finance Tracker shall end its sharing and remove its shares from every member balance.
**Rationale:** Members owe nothing for a purchase that no longer exists in the household.
**Depends on:** REQ-126, REQ-136, REQ-138

#### Acceptance criteria

- **AC-145-1:** WHEN Ana deletes a shared expense with a share of 15.00 EUR for Bo THEN the Finance Tracker SHALL no longer count the 15.00 EUR as owed by Bo to Ana
- **AC-145-2:** WHEN Ana moves a shared expense to an account that does not take part in the household THEN the Finance Tracker SHALL end its sharing

### REQ-146: Tell sharing members about sharing and changes

**Statement:** When the payer shares, changes or deletes a shared expense or shared refund, the Finance Tracker shall send an email about it to every sharing member other than the payer.
**Rationale:** Members learn when they owe something new or when what they owe changes.
**Depends on:** REQ-129, REQ-137, REQ-143, REQ-145

#### Acceptance criteria

- **AC-146-1:** WHEN Ana changes a shared expense shared with Ana, Bo and Cy THEN the Finance Tracker SHALL send an email about the change to Bo and Cy AND SHALL NOT send it to Ana
- **AC-146-2:** WHEN Ana shares an expense with Ana and Bo THEN the Finance Tracker SHALL send an email about it to Bo AND SHALL NOT send it to Ana

### REQ-147: Record a settlement

**Statement:** When a member records a settlement to another member of their household with an amount in the household's base currency, a date, one of their own accounts and the amount leaving that account, the Finance Tracker shall record the settlement in the payer's account and mark it as waiting for the receiver's confirmation.
**Rationale:** The payer records the money they paid, and the receiver confirms that it arrived.
**Depends on:** REQ-058, REQ-138

#### Acceptance criteria

- **AC-147-1:** WHEN Bo records a settlement of 25.00 EUR to Ana dated 31 March 2026 from Bo's account "Bank" with 25.00 EUR leaving THEN the Finance Tracker SHALL subtract 25.00 EUR from the balance of "Bank" AND SHALL mark the settlement as waiting for Ana's confirmation AND SHALL NOT change the member balance between Ana and Bo
- **AC-147-2:** WHEN Bo records a settlement of 25.00 EUR to Ana from a "EUR" account with 24.00 EUR leaving THEN the Finance Tracker SHALL refuse the settlement

### REQ-148: Confirm a settlement

**Statement:** When the receiver confirms a settlement waiting for confirmation with one of their own accounts and the amount arriving in it, the Finance Tracker shall record the settlement in the receiver's account and reduce what the payer owes the receiver by the settlement's amount.
**Rationale:** A settlement changes who owes whom only once the money has arrived.
**Depends on:** REQ-147

#### Acceptance criteria

- **AC-148-1:** WHEN Bo owes Ana 25.00 EUR AND Ana confirms Bo's settlement of 25.00 EUR into Ana's account "Bank" with 25.00 EUR arriving THEN the Finance Tracker SHALL add 25.00 EUR to the balance of "Bank" AND SHALL show the member balance between Ana and Bo as 0.00 EUR
- **AC-148-2:** WHEN Bo owes Ana 10.00 EUR AND Ana confirms Bo's settlement of 25.00 EUR THEN the Finance Tracker SHALL show the member balance "Ana owes Bo 15.00 EUR"

### REQ-149: Decline a settlement

**Statement:** When the receiver declines a settlement waiting for confirmation, the Finance Tracker shall delete the settlement from the payer's account and send the payer an email saying that it was declined.
**Rationale:** A settlement the receiver never got must not count, and the payer must learn so.
**Depends on:** REQ-147

#### Acceptance criteria

- **AC-149-1:** WHEN Ana declines Bo's settlement of 25.00 EUR from Bo's account "Bank" THEN the Finance Tracker SHALL delete the settlement from "Bank" AND SHALL NOT change the member balance between Ana and Bo AND SHALL send Bo an email saying that it was declined

### REQ-150: Settlements are not income or expenses

**Statement:** The Finance Tracker shall not count a settlement as income or as an expense in any budget or report.
**Rationale:** Paying back a share moves money between members; the spending was already counted when the expense was shared.
**Depends on:** REQ-147

#### Acceptance criteria

- **AC-150-1:** WHEN Bo records a settlement of 25.00 EUR to Ana in March 2026 AND Ana confirms it THEN the Finance Tracker SHALL NOT count it in Bo's spending or in Ana's income for March 2026

### REQ-151: Same currency, same amount

**Statement:** If the account of the payer or of the receiver of a settlement is in the household's base currency and the amount leaving or arriving in it differs from the settlement's amount, then the Finance Tracker shall refuse that amount.
**Rationale:** Within one currency, the money paid is the settlement's amount.
**Depends on:** REQ-147, REQ-148

#### Acceptance criteria

- **AC-151-1:** WHEN Ana confirms a settlement of 25.00 EUR into a "EUR" account with 24.00 EUR arriving THEN the Finance Tracker SHALL refuse the amount
- **AC-151-2:** WHEN Ana confirms a settlement of 25.00 EUR into a "USD" account with 27.00 USD arriving THEN the Finance Tracker SHALL NOT refuse the amount

### REQ-152: Settle with a former member

**Statement:** While the other member of a member balance is a former member, the Finance Tracker shall let the remaining member record a settlement in either direction alone, with one of their own accounts, and count it without confirmation.
**Rationale:** A person who left or erased their profile can no longer confirm, but the remaining member can still close the balance.
**Depends on:** REQ-047, REQ-049, REQ-147

#### Acceptance criteria

- **AC-152-1:** WHEN Bo has left the household AND Bo owes Ana 25.00 EUR AND Ana records a settlement of 25.00 EUR received from Bo into Ana's account "Bank" THEN the Finance Tracker SHALL add 25.00 EUR to the balance of "Bank" AND SHALL show the member balance between Ana and Bo as 0.00 EUR without confirmation
- **AC-152-2:** WHEN Bo has left the household AND Ana owes Bo 25.00 EUR AND Ana records a settlement of 25.00 EUR paid to Bo from Ana's account "Bank" THEN the Finance Tracker SHALL subtract 25.00 EUR from the balance of "Bank" AND SHALL show the member balance between Ana and Bo as 0.00 EUR

### REQ-153: Former members lose access

**Statement:** The Finance Tracker shall not show a former member any shared expense, shared refund, settlement or member balance of the household they left.
**Rationale:** Leaving the household ends everything the person saw of it.
**Depends on:** REQ-047, REQ-138

#### Acceptance criteria

- **AC-153-1:** WHEN Bo has left the household AND Bo looks for the member balance with Ana THEN the Finance Tracker SHALL NOT show it to Bo

### REQ-154: Pending settlement when the receiver leaves

**Statement:** When the receiver of a settlement waiting for confirmation becomes a former member, the Finance Tracker shall count the settlement as confirmed without recording it in any account of the receiver.
**Rationale:** The payer has already paid, and the receiver can no longer confirm.
**Depends on:** REQ-147, REQ-148

#### Acceptance criteria

- **AC-154-1:** WHEN Bo's settlement of 25.00 EUR to Ana is waiting for confirmation AND Ana leaves the household THEN the Finance Tracker SHALL reduce what Bo owes Ana by 25.00 EUR AND SHALL NOT record the settlement in any account of Ana's

### REQ-155: Pending settlement when the payer leaves

**Statement:** While the payer of a settlement waiting for confirmation is a former member, the Finance Tracker shall still let the receiver confirm or decline the settlement.
**Rationale:** The receiver still knows whether the money arrived.
**Depends on:** REQ-148, REQ-149

#### Acceptance criteria

- **AC-155-1:** WHEN Bo's settlement to Ana is waiting for confirmation AND Bo has left the household AND Ana confirms it THEN the Finance Tracker SHALL reduce what Bo owes Ana by the settlement's amount

### REQ-156: Shared records outlive a deleted profile

**Statement:** When the Finance Tracker deletes a profile, the Finance Tracker shall keep every shared expense, shared refund and settlement the person took part in, as the other members see it, without the person's accounts.
**Rationale:** The other members' balances must not change when a former member erases their data.
**Depends on:** REQ-014, REQ-140

#### Acceptance criteria

- **AC-156-1:** WHEN Bo paid a shared expense with a share of 15.00 EUR for Ana AND Bo's profile is deleted THEN the Finance Tracker SHALL keep the shared expense AND SHALL still count 15.00 EUR as owed by Ana to Bo

### REQ-157: Last display name of a deleted person

**Statement:** The Finance Tracker shall show a person whose profile has been deleted under the last display name the profile had, on every shared expense, shared refund, settlement and member balance.
**Rationale:** The remaining members still need to know whom a record is about.
**Depends on:** REQ-013, REQ-156

#### Acceptance criteria

- **AC-157-1:** WHEN Bo's last display name was "Bo" AND Bo's profile is deleted THEN the Finance Tracker SHALL show "Bo" on the member balance between Ana and Bo
