---
feature: categories
requirements: [REQ-080, REQ-081, REQ-082, REQ-083, REQ-084, REQ-085, REQ-086, REQ-087, REQ-088, REQ-089, REQ-090, REQ-091, REQ-092, REQ-093, REQ-094, REQ-095, REQ-096]
depends_on_features: [personal-space, household-membership, accounts]
---

# Categories

Income and expenses are sorted into categories so that people can budget and report on them. Every personal space has personal categories, and every household has household categories managed by its administrators. A transaction that counts for a household uses household categories, which the member's personal budget then counts too; every other transaction uses the person's personal categories.

### REQ-080: Create a personal category

**Statement:** When a person creates a category with a name and a category kind in their personal space, the Finance Tracker shall create a personal category with that name and category kind.
**Rationale:** A person sorts their own income and expenses in the way that suits them.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-080-1:** WHEN a person creates a category named "Pets" of the category kind expense in their personal space THEN the Finance Tracker SHALL create the personal category "Pets" of the category kind expense

### REQ-081: Create a household category

**Statement:** When an administrator creates a category with a name and a category kind in their household, the Finance Tracker shall create a household category with that name and category kind.
**Rationale:** Managing the household's categories is the administrator's role.
**Depends on:** REQ-029

#### Acceptance criteria

- **AC-081-1:** WHEN an administrator creates a category named "Pets" of the category kind expense in their household THEN the Finance Tracker SHALL create the household category "Pets" of the category kind expense
- **AC-081-2:** WHEN a member who is not an administrator creates a category in their household THEN the Finance Tracker SHALL NOT create the category

### REQ-082: Category name length

**Statement:** If a category name is shorter than 1 character or longer than 30 characters, then the Finance Tracker shall refuse the name.
**Rationale:** A person must always see a name, and a name must fit wherever it is shown.
**Depends on:** none

#### Acceptance criteria

- **AC-082-1:** WHEN a person sets an empty category name THEN the Finance Tracker SHALL refuse the name
- **AC-082-2:** WHEN a person sets a category name of 31 characters THEN the Finance Tracker SHALL refuse the name
- **AC-082-3:** WHEN a person sets a category name of 30 characters THEN the Finance Tracker SHALL NOT refuse the name

### REQ-083: Unique category names

**Statement:** If a category name is already used by another category of the same personal space or the same household, then the Finance Tracker shall refuse the name.
**Rationale:** Categories are told apart by name, and a category copied from a household finds its personal counterpart by name.
**Depends on:** REQ-080, REQ-081

#### Acceptance criteria

- **AC-083-1:** WHEN a person sets the name "Pets" for a personal category AND another personal category of the same personal space is named "Pets" THEN the Finance Tracker SHALL refuse the name
- **AC-083-2:** WHEN a person sets the name "Pets" for a personal category AND only a household category of their household is named "Pets" THEN the Finance Tracker SHALL NOT refuse the name

### REQ-084: Category kind is fixed

**Statement:** The Finance Tracker shall not change the category kind of a category after the category is created.
**Rationale:** Income and expenses are counted apart; changing the category kind would turn past income into expenses or the other way round.
**Depends on:** REQ-080, REQ-081

#### Acceptance criteria

- **AC-084-1:** WHEN a person tries to change the category kind of a category from expense to income THEN the Finance Tracker SHALL NOT change the category kind

### REQ-085: Starter categories of a personal space

**Statement:** When the Finance Tracker creates a personal space, the Finance Tracker shall give it the starter categories as personal categories.
**Rationale:** A person can start recording right away without setting up categories first.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-085-1:** WHEN the Finance Tracker creates a personal space THEN the Finance Tracker SHALL give it exactly the expense categories Groceries, Housing, Utilities, Transport, Eating out, Health, Entertainment, Shopping and Other expenses, and the income categories Salary and Other income

### REQ-086: Starter categories of a household

**Statement:** When the Finance Tracker creates a household, the Finance Tracker shall give it the starter categories as household categories.
**Rationale:** A household can start budgeting right away without setting up categories first.
**Depends on:** REQ-029

#### Acceptance criteria

- **AC-086-1:** WHEN the Finance Tracker creates a household THEN the Finance Tracker SHALL give it exactly the expense categories Groceries, Housing, Utilities, Transport, Eating out, Health, Entertainment, Shopping and Other expenses, and the income categories Salary and Other income

### REQ-087: Rename a category

**Statement:** When a person renames one of their personal categories, or an administrator renames a household category of their household, the Finance Tracker shall rename the category.
**Rationale:** Categories, including the starter categories, can be adapted to how people actually spend.
**Depends on:** REQ-080, REQ-081, REQ-082, REQ-083

#### Acceptance criteria

- **AC-087-1:** WHEN a person renames their personal category "Shopping" to "Clothes" THEN the Finance Tracker SHALL rename the category to "Clothes" AND its transactions SHALL keep the category
- **AC-087-2:** WHEN an administrator renames a household category of their household THEN the Finance Tracker SHALL rename the category
- **AC-087-3:** WHEN a member who is not an administrator renames a household category THEN the Finance Tracker SHALL NOT rename the category

### REQ-088: Delete a category without transactions

**Statement:** When a person deletes one of their personal categories that has no transactions, or an administrator deletes a household category of their household that has no transactions, the Finance Tracker shall delete the category.
**Rationale:** Categories nobody uses can be removed.
**Depends on:** REQ-080, REQ-081

#### Acceptance criteria

- **AC-088-1:** WHEN a person deletes their personal category that has no transactions THEN the Finance Tracker SHALL delete the category
- **AC-088-2:** WHEN a member who is not an administrator deletes a household category THEN the Finance Tracker SHALL NOT delete the category

### REQ-089: Delete a category with transactions

**Statement:** When a category that has transactions is deleted and a replacement category of the same category kind in the same personal space or household is chosen, the Finance Tracker shall give every transaction of the deleted category the replacement category and delete the category.
**Rationale:** Every transaction keeps a category, and the figures the transactions count in stay complete.
**Depends on:** REQ-088

#### Acceptance criteria

- **AC-089-1:** WHEN a person deletes their personal expense category "Shopping" that has 5 transactions AND chooses their personal expense category "Other expenses" as the replacement category THEN the Finance Tracker SHALL give the 5 transactions the category "Other expenses" AND SHALL delete "Shopping"
- **AC-089-2:** WHEN a person deletes a category that has transactions AND chooses no replacement category THEN the Finance Tracker SHALL NOT delete the category
- **AC-089-3:** WHEN a person deletes an expense category that has transactions AND chooses an income category as the replacement category THEN the Finance Tracker SHALL NOT delete the category
- **AC-089-4:** WHEN an administrator deletes a household category that has transactions of 2 members AND chooses a replacement category THEN the Finance Tracker SHALL give the transactions of both members the replacement category

### REQ-090: Category kind matches the transaction

**Statement:** If a person gives an income a category of the category kind expense, or an expense a category of the category kind income, then the Finance Tracker shall refuse the category.
**Rationale:** Income and expenses are counted apart.
**Depends on:** REQ-080, REQ-081

#### Acceptance criteria

- **AC-090-1:** WHEN a person gives an expense the category "Salary" of the category kind income THEN the Finance Tracker SHALL refuse the category
- **AC-090-2:** WHEN a person gives an expense the category "Groceries" of the category kind expense THEN the Finance Tracker SHALL NOT refuse the category

### REQ-091: Personal categories outside a household

**Statement:** While a transaction does not count for a household, the Finance Tracker shall offer only the person's personal categories for it.
**Rationale:** What a person does not share with a household is sorted the person's own way.
**Depends on:** REQ-077, REQ-080

#### Acceptance criteria

- **AC-091-1:** WHEN a member chooses the category of a transaction in an account that does not take part in their household THEN the Finance Tracker SHALL offer only the member's personal categories

### REQ-092: Household categories inside a household

**Statement:** While a transaction counts for a household, the Finance Tracker shall offer only the household categories of that household for it.
**Rationale:** The household budgets and reports on its own categories, and the member's personal budget counts the transaction in the same category.
**Depends on:** REQ-077, REQ-081

#### Acceptance criteria

- **AC-092-1:** WHEN a member chooses the category of a transaction that counts for their household THEN the Finance Tracker SHALL offer only the household categories of the household

### REQ-093: Match a personal category by name

**Statement:** When a transaction with a personal category starts to count for a household that has a household category of the same name and category kind, the Finance Tracker shall give the transaction that household category.
**Rationale:** Transactions recorded before their account was added to the household, or moved into a participation later, need no work from the member when the categories match.
**Depends on:** REQ-077, REQ-092

#### Acceptance criteria

- **AC-093-1:** WHEN an account with a transaction dated 15 March 2026 in the personal category "Groceries" is added to the household on 10 March 2026 AND the household has the expense category "Groceries" THEN the Finance Tracker SHALL give the transaction the household category "Groceries"

### REQ-094: Uncategorised in the household

**Statement:** If a transaction with a personal category starts to count for a household that has no household category of the same name and category kind, then the Finance Tracker shall count the transaction for the household as uncategorised until the member gives it a household category.
**Rationale:** The household's figures stay complete while the member decides which household category fits.
**Depends on:** REQ-093

#### Acceptance criteria

- **AC-094-1:** WHEN an account with a transaction dated 15 March 2026 in the personal category "Pets" is added to the household on 10 March 2026 AND the household has no expense category "Pets" THEN the Finance Tracker SHALL count the transaction for the household as uncategorised
- **AC-094-2:** WHEN a transaction counts for the household as uncategorised AND the member gives it the household category "Other expenses" THEN the Finance Tracker SHALL count the transaction for the household in "Other expenses"

### REQ-095: Copy household categories when participation ends

**Statement:** When the participation of an account in a household ends, the Finance Tracker shall give each of the account's transactions with a household category, in the person's personal space, the personal category of the same name and category kind, and create that personal category if the person has none.
**Rationale:** The household keeps counting those transactions in its own categories, while the person goes on with categories of their own.
**Depends on:** REQ-076, REQ-078, REQ-080

#### Acceptance criteria

- **AC-095-1:** WHEN the participation of an account with transactions in the household category "Groceries" ends AND the person has the personal category "Groceries" of the category kind expense THEN the Finance Tracker SHALL give those transactions the personal category "Groceries" in the personal space AND SHALL keep counting them for the household in the household category "Groceries"
- **AC-095-2:** WHEN the participation of an account with transactions in the household category "Car" ends AND the person has no personal category "Car" of the category kind expense THEN the Finance Tracker SHALL create the personal category "Car" of the category kind expense AND SHALL give those transactions that category in the personal space

### REQ-096: Copy the household category when a transaction stops counting

**Statement:** When a transaction with a household category stops counting for the household because its date or its account is changed, the Finance Tracker shall give the transaction the person's personal category of the same name and category kind, and create that personal category if the person has none.
**Rationale:** A transaction that no longer counts for the household must still have a category the person can use.
**Depends on:** REQ-077, REQ-080

#### Acceptance criteria

- **AC-096-1:** WHEN a transaction in the household category "Groceries" is moved to an account that does not take part in the household THEN the Finance Tracker SHALL give the transaction the personal category "Groceries" AND SHALL NOT count it for the household
