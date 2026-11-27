# feature: customer-accounts
# requirements: REQ-022, REQ-023, REQ-024, REQ-025, REQ-026, REQ-027, REQ-028, REQ-029, REQ-030, REQ-031, REQ-032, REQ-033, REQ-034, REQ-035, REQ-036, REQ-037, REQ-038

Feature: Customer accounts

  Background:
    Given the customer "Acme Logistics" has the support contact "Eva Stone"
    And the customer "Borealis Bank" has the support contact "Nina Ross"

  @AC-022-1
  Scenario: TS-022-1-1 Customer user of one customer
    Given an administrator is registering the customer user "Leo Marsh"
    When the administrator saves "Leo Marsh" for "Acme Logistics"
    Then the Helpdesk shall save "Leo Marsh" as a customer user of "Acme Logistics"

  @AC-022-2
  Scenario: TS-022-2-1 Customer user without a customer
    Given an administrator is registering the customer user "Leo Marsh"
    When the administrator saves "Leo Marsh" without a customer
    Then the Helpdesk shall not save "Leo Marsh"

  @AC-022-3
  Scenario: TS-022-3-1 Customer user of a second customer
    Given "Leo Marsh" is a customer user of "Acme Logistics"
    When an administrator tries to add "Leo Marsh" to "Borealis Bank"
    Then the Helpdesk shall not save the change

  @AC-023-1
  Scenario: TS-023-1-1 Unused email address
    Given no customer user has the email address "leo.marsh@acme.example"
    When "Eva Stone" registers a customer user with the email address "leo.marsh@acme.example"
    Then the Helpdesk shall save the customer user

  @AC-023-2
  Scenario: TS-023-2-1 Email address used at the same customer
    Given "Leo Marsh" of "Acme Logistics" has the email address "leo.marsh@acme.example"
    When "Eva Stone" registers another customer user with the email address "leo.marsh@acme.example"
    Then the Helpdesk shall not save that customer user

  @AC-023-2
  Scenario: TS-023-2-2 Email address used at another customer
    Given "Leo Marsh" of "Acme Logistics" has the email address "leo.marsh@acme.example"
    When an administrator registers a customer user of "Borealis Bank" with the email address "leo.marsh@acme.example"
    Then the Helpdesk shall not save that customer user

  @AC-024-1
  Scenario: TS-024-1-1 Administrator creates a customer
    Given an administrator is signed in
    When the administrator creates the customer "Cobalt Mining" with the support contact "Ivo Grant"
    Then the Helpdesk shall save "Cobalt Mining"

  @AC-024-2
  Scenario: TS-024-2-1 Agent cannot register a customer user
    Given a staff user who holds only the agent role is signed in
    When the staff user tries to register a customer user of "Acme Logistics"
    Then the Helpdesk shall not register the customer user

  @AC-025-1
  Scenario: TS-025-1-1 Support contact registers a colleague
    Given "Eva Stone" is signed in to the portal
    When "Eva Stone" registers the customer user "Leo Marsh"
    Then the Helpdesk shall save "Leo Marsh" as a customer user of "Acme Logistics"

  @AC-025-2
  Scenario: TS-025-2-1 Support contact names another support contact
    Given "Leo Marsh" is a customer user of "Acme Logistics"
    And "Eva Stone" is signed in to the portal
    When "Eva Stone" names "Leo Marsh" a support contact
    Then "Leo Marsh" shall be a support contact of "Acme Logistics"

  @AC-025-3
  Scenario: TS-025-3-1 Support contact cannot touch another customer
    Given "Omar Diaz" is a customer user of "Borealis Bank"
    And "Eva Stone" is signed in to the portal
    When "Eva Stone" tries to deactivate "Omar Diaz"
    Then the Helpdesk shall not deactivate "Omar Diaz"

  @AC-025-4
  Scenario: TS-025-4-1 Ordinary customer user cannot register users
    Given "Leo Marsh" is a customer user of "Acme Logistics" who is not a support contact
    And "Leo Marsh" is signed in to the portal
    When "Leo Marsh" tries to register the customer user "Pia Holm"
    Then the Helpdesk shall not register "Pia Holm"

  @AC-026-1
  Scenario: TS-026-1-1 Customer with a support contact
    Given an administrator is creating the customer "Cobalt Mining"
    When the administrator saves "Cobalt Mining" with the support contact "Ivo Grant"
    Then the Helpdesk shall save "Cobalt Mining"

  @AC-026-2
  Scenario: TS-026-2-1 Customer without a support contact
    Given an administrator is creating the customer "Cobalt Mining"
    When the administrator saves "Cobalt Mining" without a support contact
    Then the Helpdesk shall not save "Cobalt Mining"

  @AC-026-3
  Scenario: TS-026-3-1 One of two support contacts removed
    Given "Leo Marsh" is also a support contact of "Acme Logistics"
    When "Eva Stone" removes "Leo Marsh" as support contact
    Then "Eva Stone" shall still be a support contact of "Acme Logistics"

  @AC-026-4
  Scenario: TS-026-4-1 Only support contact cannot be removed
    Given "Eva Stone" is the only support contact of "Acme Logistics"
    When an administrator tries to remove "Eva Stone" as support contact
    Then the Helpdesk shall not make the change

  @AC-026-4
  Scenario: TS-026-4-2 Only support contact cannot be deactivated
    Given "Eva Stone" is the only support contact of "Acme Logistics"
    When an administrator tries to deactivate "Eva Stone"
    Then the Helpdesk shall not make the change

  @AC-027-1
  Scenario: TS-027-1-1 Invitation sent on registration
    Given "Eva Stone" is signed in to the portal
    When "Eva Stone" registers the customer user "Leo Marsh" with the email address "leo.marsh@acme.example"
    Then the Helpdesk shall send an invitation with a link to set a password to "leo.marsh@acme.example"

  @AC-027-2
  Scenario: TS-027-2-1 Registrar never sets the password
    Given an administrator is registering the customer user "Leo Marsh"
    When the administrator saves "Leo Marsh"
    Then the Helpdesk shall not let the administrator set or see a password for "Leo Marsh"

  @AC-028-1
  Scenario: TS-028-1-1 Invitation used just in time
    Given an invitation was sent to "Leo Marsh" 6 days and 23 hours ago
    When "Leo Marsh" opens the link of the invitation
    Then the Helpdesk shall let "Leo Marsh" set a password

  @AC-028-2
  Scenario: TS-028-2-1 Invitation expired
    Given an invitation was sent to "Leo Marsh" 7 days and 1 minute ago
    When "Leo Marsh" opens the link of the invitation
    Then the Helpdesk shall not let "Leo Marsh" set a password

  @AC-028-3
  Scenario: TS-028-3-1 Invitation used twice
    Given "Leo Marsh" has set a password with the link of an invitation
    When "Leo Marsh" opens the link of the invitation again
    Then the Helpdesk shall not let "Leo Marsh" set a password

  @AC-029-1
  Scenario: TS-029-1-1 Password of 12 characters
    Given "Leo Marsh" is setting a portal password
    When "Leo Marsh" enters a password of 12 characters
    Then the Helpdesk shall accept the password

  @AC-029-2
  Scenario: TS-029-2-1 Password of 11 characters
    Given "Leo Marsh" is setting a portal password
    When "Leo Marsh" enters a password of 11 characters
    Then the Helpdesk shall not accept the password

  @AC-030-1
  Scenario: TS-030-1-1 Successful sign-in
    Given "Leo Marsh" is an active customer user with a portal password
    When "Leo Marsh" enters the right email address and password in the portal
    Then the Helpdesk shall sign "Leo Marsh" in to the portal

  @AC-030-2
  Scenario: TS-030-2-1 Wrong password
    Given "Leo Marsh" is an active customer user with a portal password
    When "Leo Marsh" enters a wrong password in the portal
    Then the Helpdesk shall not sign "Leo Marsh" in

  @AC-031-1
  Scenario: TS-031-1-1 Deactivated customer user is refused
    Given "Leo Marsh" is a deactivated customer user
    When "Leo Marsh" enters the right email address and password in the portal
    Then the Helpdesk shall not sign "Leo Marsh" in

  @AC-032-1
  Scenario: TS-032-1-1 Reset link for an active customer user
    Given "Leo Marsh" is an active customer user with the email address "leo.marsh@acme.example"
    When someone asks for a password reset for "leo.marsh@acme.example"
    Then the Helpdesk shall send a password reset link to "leo.marsh@acme.example"

  @AC-032-2
  Scenario: TS-032-2-1 No reset link for an unknown address
    Given no active customer user has the email address "nobody@acme.example"
    When someone asks for a password reset for "nobody@acme.example"
    Then the Helpdesk shall not send a password reset link

  @AC-032-3
  Scenario: TS-032-3-1 Same answer for known and unknown addresses
    Given "Leo Marsh" is an active customer user with the email address "leo.marsh@acme.example"
    And no active customer user has the email address "nobody@acme.example"
    When someone asks for a password reset for each address
    Then the Helpdesk shall show the same answer for both

  @AC-033-1
  Scenario: TS-033-1-1 Reset link used in time
    Given a password reset link was sent to "Leo Marsh" 59 minutes ago
    When "Leo Marsh" opens the password reset link
    Then the Helpdesk shall let "Leo Marsh" set a new password

  @AC-033-2
  Scenario: TS-033-2-1 Reset link expired
    Given a password reset link was sent to "Leo Marsh" 61 minutes ago
    When "Leo Marsh" opens the password reset link
    Then the Helpdesk shall not let "Leo Marsh" set a new password

  @AC-033-3
  Scenario: TS-033-3-1 Reset link used twice
    Given "Leo Marsh" has set a new password with a password reset link
    When "Leo Marsh" opens the same password reset link again
    Then the Helpdesk shall not let "Leo Marsh" set a new password

  @AC-034-1
  Scenario: TS-034-1-1 Four failures do not lock
    Given "Leo Marsh" has failed to sign in 4 times in a row
    When "Leo Marsh" enters the right password
    Then the Helpdesk shall sign "Leo Marsh" in

  @AC-034-2
  Scenario: TS-034-2-1 Fifth failure locks
    Given "Leo Marsh" has failed to sign in 5 times in a row
    When "Leo Marsh" enters the right password 14 minutes later
    Then the Helpdesk shall not sign "Leo Marsh" in

  @AC-034-3
  Scenario: TS-034-3-1 Lock ends after 15 minutes
    Given "Leo Marsh" became a locked customer user 15 minutes ago
    When "Leo Marsh" enters the right password
    Then the Helpdesk shall sign "Leo Marsh" in

  @AC-034-4
  Scenario: TS-034-4-1 Successful sign-in resets the count
    Given "Leo Marsh" has failed to sign in 4 times in a row
    And "Leo Marsh" has then signed in successfully
    When "Leo Marsh" fails to sign in once more
    Then "Leo Marsh" shall not be a locked customer user

  @AC-035-1
  Scenario: TS-035-1-1 Deactivated customer user is kept
    Given "Leo Marsh" is an active customer user
    When "Eva Stone" deactivates "Leo Marsh"
    Then the Helpdesk shall keep the record of "Leo Marsh"
    And the Helpdesk shall show "Leo Marsh" as a deactivated customer user

  @AC-035-2
  Scenario: TS-035-2-1 No deletion of customers
    Given the customer "Acme Logistics" exists
    When an administrator opens "Acme Logistics"
    Then the Helpdesk shall not offer a way to delete "Acme Logistics"

  @AC-035-2
  Scenario: TS-035-2-2 No deletion of customer users
    Given the customer user "Leo Marsh" exists
    When an administrator opens "Leo Marsh"
    Then the Helpdesk shall not offer a way to delete "Leo Marsh"

  @AC-036-1
  Scenario: TS-036-1-1 Ticket stays open
    Given "Leo Marsh" raised the open ticket "T-501"
    When "Eva Stone" deactivates "Leo Marsh"
    Then "T-501" shall be an open ticket

  @AC-036-2
  Scenario: TS-036-2-1 Ticket is not closed
    Given "Leo Marsh" raised the open ticket "T-501"
    When "Eva Stone" deactivates "Leo Marsh"
    Then the Helpdesk shall not close "T-501"

  @AC-037-1
  Scenario: TS-037-1-1 All customer users deactivated
    Given "Acme Logistics" has the active customer users "Eva Stone", "Leo Marsh" and "Pia Holm"
    When an administrator deactivates "Acme Logistics"
    Then "Eva Stone", "Leo Marsh" and "Pia Holm" shall be deactivated customer users

  @AC-037-2
  Scenario: TS-037-2-1 Other customers' users untouched
    Given "Omar Diaz" is an active customer user of "Borealis Bank"
    When an administrator deactivates "Acme Logistics"
    Then "Omar Diaz" shall be an active customer user

  @AC-038-1
  Scenario: TS-038-1-1 Open tickets closed
    Given "Acme Logistics" has the open tickets "T-501" and "T-502"
    When an administrator deactivates "Acme Logistics"
    Then "T-501" and "T-502" shall be closed tickets

  @AC-038-2
  Scenario: TS-038-2-1 Other customers' tickets untouched
    Given "Borealis Bank" has the open ticket "T-601"
    When an administrator deactivates "Acme Logistics"
    Then "T-601" shall be an open ticket
