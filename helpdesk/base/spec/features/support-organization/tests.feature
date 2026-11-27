# feature: support-organization
# requirements: REQ-001, REQ-002, REQ-003, REQ-004, REQ-005, REQ-006, REQ-007, REQ-008, REQ-009, REQ-010, REQ-011, REQ-012, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018, REQ-019, REQ-020, REQ-021

Feature: Support organization

  @AC-001-1
  Scenario: TS-001-1-1 Staff user with two roles
    Given an administrator is creating the staff user "Mia Berg"
    When the administrator saves "Mia Berg" with the roles manager and administrator
    Then the Helpdesk shall record that "Mia Berg" holds the manager and administrator roles

  @AC-001-2
  Scenario: TS-001-2-1 Staff user without a role
    Given an administrator is creating the staff user "Tom Hale"
    When the administrator saves "Tom Hale" with no role
    Then the Helpdesk shall not save "Tom Hale"

  @AC-002-1
  Scenario: TS-002-1-1 Agent who is also an administrator
    Given "Ann Lee" holds the agent and administrator roles
    When "Ann Lee" adds "Ann Lee" to the team "Billing Team" and renames the team "Payments Team"
    Then the Helpdesk shall make "Ann Lee" a team member of "Payments Team"
    And the Helpdesk shall save the new team name

  @AC-002-2
  Scenario: TS-002-2-1 Manager only cannot change teams
    Given "Raj Patel" holds only the manager role
    When "Raj Patel" tries to rename the team "Billing Team"
    Then the Helpdesk shall not change the team

  @AC-003-1
  Scenario: TS-003-1-1 Administrator creates a product
    Given an administrator is signed in
    And the product line "Finance Suite" exists
    When the administrator creates the product "Ledger" in "Finance Suite"
    Then the Helpdesk shall save the product "Ledger"

  @AC-003-2
  Scenario: TS-003-2-1 Agent cannot create a team
    Given a staff user who holds only the agent role is signed in
    When the staff user tries to create the team "Mobile Team"
    Then the Helpdesk shall not create the team

  @AC-004-1
  Scenario: TS-004-1-1 Unused email address
    Given no staff user has the email address "lena.fox@vendor.example"
    When an administrator saves a staff user with the email address "lena.fox@vendor.example"
    Then the Helpdesk shall save the staff user

  @AC-004-2
  Scenario: TS-004-2-1 Email address already used
    Given the staff user "Lena Fox" has the email address "lena.fox@vendor.example"
    When an administrator saves another staff user with the email address "lena.fox@vendor.example"
    Then the Helpdesk shall not save that staff user

  @AC-005-1
  Scenario: TS-005-1-1 Sign-in goes to the identity provider
    Given a staff user is not signed in
    When the staff user opens the Helpdesk
    Then the Helpdesk shall send the staff user to the identity provider to sign in

  @AC-005-2
  Scenario: TS-005-2-1 No password sign-in for staff
    Given the staff user "Lena Fox" exists
    When a person tries to sign in as "Lena Fox" with the email address "lena.fox@vendor.example" and a password
    Then the Helpdesk shall not sign the person in

  @AC-006-1
  Scenario: TS-006-1-1 Active staff user signs in
    Given "Lena Fox" is an active staff user with the email address "lena.fox@vendor.example"
    When the identity provider authenticates "lena.fox@vendor.example"
    Then the Helpdesk shall sign the person in as "Lena Fox"

  @AC-006-2
  Scenario: TS-006-2-1 Unknown person is refused
    Given no staff user has the email address "guest@vendor.example"
    When the identity provider authenticates "guest@vendor.example"
    Then the Helpdesk shall not sign the person in

  @AC-006-3
  Scenario: TS-006-3-1 Deactivated staff user is refused
    Given "Tom Hale" is a deactivated staff user with the email address "tom.hale@vendor.example"
    When the identity provider authenticates "tom.hale@vendor.example"
    Then the Helpdesk shall not sign the person in

  @AC-007-1
  Scenario: TS-007-1-1 Deactivated staff user is kept
    Given "Tom Hale" is an active staff user
    When an administrator deactivates "Tom Hale"
    Then the Helpdesk shall keep the record of "Tom Hale"
    And the Helpdesk shall show "Tom Hale" as deactivated

  @AC-007-2
  Scenario: TS-007-2-1 No deletion of staff users
    Given the staff user "Tom Hale" exists
    When an administrator opens "Tom Hale"
    Then the Helpdesk shall not offer a way to delete "Tom Hale"

  @AC-008-1
  Scenario: TS-008-1-1 Open tickets of a deactivated agent are unassigned
    Given "Tom Hale" is the assignee of the open tickets "T-101" and "T-102"
    When an administrator deactivates "Tom Hale"
    Then the Helpdesk shall make "T-101" and "T-102" unassigned tickets

  @AC-008-2
  Scenario: TS-008-2-1 Tickets of other agents are untouched
    Given "Tom Hale" is an active staff user
    And "Ann Lee" is the assignee of the open ticket "T-103"
    When an administrator deactivates "Tom Hale"
    Then the assignee of "T-103" shall still be "Ann Lee"

  @AC-009-1
  Scenario: TS-009-1-1 Team lead cannot be deactivated
    Given "Ann Lee" is the team lead of "Billing Team"
    When an administrator tries to deactivate "Ann Lee"
    Then the Helpdesk shall not deactivate "Ann Lee"

  @AC-009-2
  Scenario: TS-009-2-1 Former team lead can be deactivated
    Given "Ann Lee" was the team lead of "Billing Team"
    And the administrator has made "Raj Patel" the team lead of "Billing Team"
    When the administrator deactivates "Ann Lee"
    Then the Helpdesk shall deactivate "Ann Lee"

  @AC-010-1
  Scenario: TS-010-1-1 Product in one product line
    Given the product line "Finance Suite" exists
    When an administrator saves the product "Ledger" in "Finance Suite"
    Then the Helpdesk shall save the product "Ledger"

  @AC-010-2
  Scenario: TS-010-2-1 Product without a product line
    Given an administrator is creating the product "Ledger"
    When the administrator saves "Ledger" without a product line
    Then the Helpdesk shall not save "Ledger"

  @AC-010-3
  Scenario: TS-010-3-1 Product in a second product line
    Given the product "Ledger" is in the product line "Finance Suite"
    When an administrator tries to put "Ledger" also in the product line "Reporting"
    Then the Helpdesk shall not save the change

  @AC-011-1
  Scenario: TS-011-1-1 Team owns two product lines
    Given the team "Billing Team" owns the product line "Finance Suite"
    When an administrator gives "Billing Team" the product line "Reporting"
    Then the Helpdesk shall record that "Billing Team" owns "Finance Suite" and "Reporting"

  @AC-011-2
  Scenario: TS-011-2-1 Product line without a team
    Given an administrator is creating the product line "Reporting"
    When the administrator saves "Reporting" without an owning team
    Then the Helpdesk shall not save "Reporting"

  @AC-011-3
  Scenario: TS-011-3-1 Product line owned by two teams
    Given the team "Billing Team" owns the product line "Finance Suite"
    When an administrator tries to give "Finance Suite" also to the team "Mobile Team"
    Then the Helpdesk shall not save the change

  @AC-012-1
  Scenario: TS-012-1-1 Agent becomes a team member
    Given "Ann Lee" holds the agent role
    When an administrator adds "Ann Lee" to "Billing Team"
    Then the Helpdesk shall make "Ann Lee" a team member of "Billing Team"

  @AC-012-2
  Scenario: TS-012-2-1 Manager cannot become a team member
    Given "Raj Patel" holds only the manager role
    When an administrator tries to add "Raj Patel" to "Billing Team"
    Then the Helpdesk shall not make "Raj Patel" a team member

  @AC-012-3
  Scenario: TS-012-3-1 Agent role kept while a team member
    Given "Ann Lee" is a team member of "Billing Team"
    When an administrator tries to remove the agent role from "Ann Lee"
    Then the Helpdesk shall not remove the role

  @AC-013-1
  Scenario: TS-013-1-1 Agent in two teams
    Given "Ann Lee" is a team member of "Billing Team"
    When an administrator adds "Ann Lee" to "Mobile Team"
    Then the Helpdesk shall make "Ann Lee" a team member of both "Billing Team" and "Mobile Team"

  @AC-014-1
  Scenario: TS-014-1-1 Team with a team lead
    Given "Ann Lee" holds the agent role
    When an administrator creates the team "Mobile Team" with the team member and team lead "Ann Lee"
    Then the Helpdesk shall save "Mobile Team"

  @AC-014-2
  Scenario: TS-014-2-1 Team without a team lead
    Given an administrator is creating the team "Mobile Team"
    When the administrator saves "Mobile Team" without a team lead
    Then the Helpdesk shall not save "Mobile Team"

  @AC-014-3
  Scenario: TS-014-3-1 New team lead replaces the old one
    Given "Ann Lee" is the team lead of "Billing Team"
    And "Raj Patel" is a team member of "Billing Team"
    When an administrator makes "Raj Patel" the team lead of "Billing Team"
    Then "Raj Patel" shall be the only team lead of "Billing Team"

  @AC-014-4
  Scenario: TS-014-4-1 One person leads two teams
    Given "Ann Lee" is the team lead of "Billing Team"
    And "Ann Lee" is a team member of "Mobile Team"
    When an administrator makes "Ann Lee" the team lead of "Mobile Team"
    Then "Ann Lee" shall be the team lead of both "Billing Team" and "Mobile Team"

  @AC-015-1
  Scenario: TS-015-1-1 Team lead from outside the team
    Given "Raj Patel" is not a team member of "Mobile Team"
    When an administrator tries to make "Raj Patel" the team lead of "Mobile Team"
    Then the Helpdesk shall not make "Raj Patel" team lead

  @AC-015-2
  Scenario: TS-015-2-1 Team lead cannot leave the team
    Given "Ann Lee" is the team lead of "Billing Team"
    When an administrator tries to remove "Ann Lee" from "Billing Team"
    Then the Helpdesk shall not remove "Ann Lee"

  @AC-016-1
  Scenario: TS-016-1-1 Tickets of the left team are unassigned
    Given "Raj Patel" is the assignee of the ticket "T-201" in the team queue of "Billing Team"
    When an administrator removes "Raj Patel" from "Billing Team"
    Then the Helpdesk shall make "T-201" an unassigned ticket

  @AC-016-2
  Scenario: TS-016-2-1 Tickets of the other team stay assigned
    Given "Raj Patel" is a team member of "Billing Team" and "Mobile Team"
    And "Raj Patel" is the assignee of the ticket "T-202" in the team queue of "Mobile Team"
    When an administrator removes "Raj Patel" from "Billing Team"
    Then the assignee of "T-202" shall still be "Raj Patel"

  @AC-017-1
  Scenario: TS-017-1-1 Tickets follow the moved product line
    Given the product "Ledger" is in the product line "Finance Suite" owned by "Billing Team"
    And "Raj Patel" is the assignee of the open ticket "T-301" for "Ledger"
    When an administrator moves "Finance Suite" to "Mobile Team"
    Then "T-301" shall be an unassigned ticket in the team queue of "Mobile Team"

  @AC-017-2
  Scenario: TS-017-2-1 Tickets of other product lines stay
    Given "Billing Team" owns the product lines "Finance Suite" and "Reporting"
    And "Raj Patel" is the assignee of the open ticket "T-302" for a product of "Reporting"
    When an administrator moves "Finance Suite" to "Mobile Team"
    Then "T-302" shall stay in the team queue of "Billing Team" with the assignee "Raj Patel"

  @AC-018-1
  Scenario: TS-018-1-1 Team lead told of a deactivated agent's ticket
    Given "Ann Lee" is the team lead of "Billing Team"
    And "Tom Hale" is the assignee of the ticket "T-101" in the team queue of "Billing Team"
    When an administrator deactivates "Tom Hale"
    Then the Helpdesk shall send "Ann Lee" a staff notice naming "T-101"

  @AC-018-2
  Scenario: TS-018-2-1 New team lead told of moved tickets
    Given "Ola Kim" is the team lead of "Mobile Team"
    And the open ticket "T-301" for a product of "Finance Suite" has an assignee
    When an administrator moves "Finance Suite" from "Billing Team" to "Mobile Team"
    Then the Helpdesk shall send "Ola Kim" a staff notice naming "T-301"

  @AC-018-3
  Scenario: TS-018-3-1 No notice when no ticket is affected
    Given "Raj Patel" is the assignee of no ticket
    When an administrator removes "Raj Patel" from "Billing Team"
    Then the Helpdesk shall not send a staff notice

  @AC-019-1
  Scenario: TS-019-1-1 Retired product is kept
    Given the product "Ledger" exists
    When an administrator retires "Ledger"
    Then the Helpdesk shall keep "Ledger"
    And the Helpdesk shall show "Ledger" as a retired product

  @AC-019-2
  Scenario: TS-019-2-1 No deletion of products
    Given the product "Ledger" exists
    When an administrator opens "Ledger"
    Then the Helpdesk shall not offer a way to delete "Ledger"

  @AC-020-1
  Scenario: TS-020-1-1 Retired product not offered
    Given "Ledger" is a retired product
    And "Payroll" is a product that is not retired
    When a team lead chooses the product of a ticket
    Then the Helpdesk shall offer "Payroll"
    And the Helpdesk shall not offer "Ledger"

  @AC-020-2
  Scenario: TS-020-2-1 Open tickets keep a retired product
    Given the open ticket "T-401" has the product "Ledger"
    When an administrator retires "Ledger"
    Then the product of "T-401" shall still be "Ledger"

  @AC-021-1
  Scenario: TS-021-1-1 Staff notice in the list and by email
    Given "Ann Lee" has the email address "ann.lee@vendor.example"
    When the Helpdesk sends "Ann Lee" a staff notice
    Then the Helpdesk shall add the staff notice to the notification list of "Ann Lee"
    And the Helpdesk shall send the staff notice to "ann.lee@vendor.example"

  @AC-021-2
  Scenario: TS-021-2-1 Staff notice reaches only its recipient
    Given "Ann Lee" and "Raj Patel" are staff users
    When the Helpdesk sends "Ann Lee" a staff notice
    Then the Helpdesk shall not add the staff notice to the notification list of "Raj Patel"
