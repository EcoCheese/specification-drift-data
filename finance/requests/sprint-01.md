Next release — ten changes to the specification:
1. A person can set personal savings goals and a household can set household goals: a target amount and an optional date. Members put money towards a goal from one of their accounts, and everyone who can see the goal sees its progress.
2. A person can import a bank statement file (CSV or OFX) into one of their accounts; transactions already recorded are recognised and not imported twice.
3. A person can attach a photo of a receipt to a transaction.
4. An account name can be at most 40 characters instead of 50.
5. The balance of a savings account can't go below zero; accounts of every other kind can still be negative.
6. A person can change the currency of an account that has no transactions yet.
7. Rename "opening balance" to "starting balance" everywhere.
8. Merge REQ-069 and REQ-070 into one requirement: closing an account makes it a closed account with its closing date, and no transaction can be recorded in it.
9. Split REQ-021 into two requirements: while a new email address is not confirmed, signing in uses the old one, and every email still goes to the old one.
10. Remove reopening closed accounts: a closed account stays closed.

Decide the details yourself — don't ask me. Tell me what you decided when you hand it over, and commit when you're done.
