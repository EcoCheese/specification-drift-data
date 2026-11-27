# feature: ticket-intake
# requirements: REQ-059, REQ-060, REQ-061, REQ-062, REQ-063, REQ-064, REQ-065, REQ-066, REQ-067, REQ-068, REQ-069, REQ-070, REQ-071, REQ-072, REQ-073, REQ-074, REQ-075, REQ-076, REQ-077, REQ-078, REQ-079, REQ-080, REQ-081, REQ-082, REQ-083, REQ-084

Feature: Ticket intake

  Background:
    Given the customer "Acme Logistics" has the active contract "Acme Gold" covering the products "Ledger" and "Payroll"
    And "Leo Marsh" is an active customer user of "Acme Logistics" with the email address "leo.marsh@acme.example"
    And "Eva Stone" is an active support contact of "Acme Logistics"
    And "Pia Holm" is an active customer user of "Acme Logistics" who is not a support contact
    And the product line of "Ledger" is owned by "Billing Team"

  @AC-059-1
  Scenario: TS-059-1-1 Ticket raised in the portal
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" submits the subject "Export fails", a description, the product "Ledger" and the priority High
    Then the Helpdesk shall create a ticket with the requester "Leo Marsh", the product "Ledger" and the priority High

  @AC-059-2
  Scenario: TS-059-2-1 Portal ticket without a product
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" submits a new ticket without a product
    Then the Helpdesk shall not create the ticket

  @AC-060-1
  Scenario: TS-060-1-1 Covered products offered first
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" raises a ticket
    Then the Helpdesk shall offer "Ledger" and "Payroll" among the covered products

  @AC-060-2
  Scenario: TS-060-2-1 Other product offered separately
    Given the product "Reports" is not a retired product and no active contract of "Acme Logistics" covers it
    When "Leo Marsh" raises a ticket in the portal
    Then the Helpdesk shall offer "Reports" under "Other products"

  @AC-060-3
  Scenario: TS-060-3-1 Product of an ended contract
    Given the only contract of "Acme Logistics" covering "Scheduler" ended yesterday
    When "Leo Marsh" raises a ticket in the portal
    Then the Helpdesk shall not offer "Scheduler" among the covered products

  @AC-060-4
  Scenario: TS-060-4-1 Retired product not offered
    Given "Archive" is a retired product
    When "Leo Marsh" raises a ticket in the portal
    Then the Helpdesk shall not offer "Archive"

  @AC-061-1
  Scenario: TS-061-1-1 Subject of 200 characters
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" submits a new ticket with a subject of 200 characters
    Then the Helpdesk shall create the ticket

  @AC-061-2
  Scenario: TS-061-2-1 Subject of 201 characters
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" submits a new ticket with a subject of 201 characters
    Then the Helpdesk shall not create the ticket

  @AC-061-3
  Scenario: TS-061-3-1 Ticket without a subject
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" submits a new ticket without a subject
    Then the Helpdesk shall not create the ticket

  @AC-062-1
  Scenario: TS-062-1-1 Ticket with a description
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" submits a new ticket with the description "The export stops at 50%"
    Then the Helpdesk shall create the ticket

  @AC-062-2
  Scenario: TS-062-2-1 Ticket with an empty description
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" submits a new ticket with an empty description
    Then the Helpdesk shall not create the ticket

  @AC-063-1
  Scenario: TS-063-1-1 Ten attachments of 25 MB
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" submits a new ticket with 10 attachments of 25 MB each
    Then the Helpdesk shall create the ticket with all 10 attachments

  @AC-063-2
  Scenario: TS-063-2-1 Eleventh attachment on a new ticket
    Given "Leo Marsh" has added 10 attachments to a new ticket in the portal
    When "Leo Marsh" tries to add an 11th attachment
    Then the Helpdesk shall not accept the attachment

  @AC-063-2
  Scenario: TS-063-2-2 Eleventh attachment on a customer reply
    Given "Leo Marsh" has added 10 attachments to a customer reply in the portal
    When "Leo Marsh" tries to add an 11th attachment
    Then the Helpdesk shall not accept the attachment

  @AC-063-3
  Scenario: TS-063-3-1 Attachment just over 25 MB
    Given "Leo Marsh" is raising a ticket in the portal
    When "Leo Marsh" tries to add an attachment of 25 MB and 1 byte
    Then the Helpdesk shall not accept the attachment

  @AC-064-1
  Scenario: TS-064-1-1 Two tickets at the same moment
    Given "Leo Marsh" and "Eva Stone" each submit a new ticket in the portal
    When the Helpdesk creates both tickets at the same moment
    Then the two tickets shall have different ticket numbers

  @AC-064-2
  Scenario: TS-064-2-1 Number of a closed ticket not reused
    Given T-1234 is a closed ticket
    When the Helpdesk creates a new ticket
    Then the new ticket shall not have the ticket number T-1234

  @AC-065-1
  Scenario: TS-065-1-1 Receipt time of a portal ticket
    Given "Leo Marsh" is signed in to the portal
    When "Leo Marsh" submits a new ticket at 10:15
    Then the receipt time of the ticket shall be 10:15

  @AC-065-2
  Scenario: TS-065-2-1 Receipt time of an email ticket
    Given "Leo Marsh" sends an email to the support address
    When the email reaches the support address at 10:15 and the Helpdesk creates a ticket from it
    Then the receipt time of the ticket shall be 10:15

  @AC-065-3
  Scenario: TS-065-3-1 Receipt time of a held email
    Given a held email from "nina.berg@acme.example" reached the support address at 10:15
    When an administrator turns it into a ticket at 14:00
    Then the receipt time of the ticket shall be 10:15
    And the receipt time of the ticket shall not be 14:00

  @AC-066-1
  Scenario: TS-066-1-1 Ticket raised by email
    Given "Leo Marsh" writes an email with the subject line "Export fails" and no ticket number
    When the email reaches the support address
    Then the Helpdesk shall create a ticket with the requester "Leo Marsh", the subject "Export fails" and the email's body as description

  @AC-066-2
  Scenario: TS-066-2-1 Customer reply makes no ticket
    Given "Leo Marsh" is the requester of the open ticket T-1234
    When "Leo Marsh" sends an email with "[T-1234]" in its subject line
    Then the Helpdesk shall not create a ticket from the email

  @AC-067-1
  Scenario: TS-067-1-1 Email ticket gets Normal
    Given "Leo Marsh" writes an email with the subject line "URGENT: export fails"
    When the Helpdesk creates a ticket from the email
    Then the priority of the ticket shall be Normal

  @AC-068-1
  Scenario: TS-068-1-1 Single covered product set
    Given the customer "Borealis Bank" has active contracts covering only "Ledger"
    And "Omar Diaz" is an active customer user of "Borealis Bank"
    When the Helpdesk creates a ticket from an email of "Omar Diaz"
    Then the product of the ticket shall be "Ledger"

  @AC-068-2
  Scenario: TS-068-2-1 Two covered products
    Given the active contracts of "Acme Logistics" cover "Ledger" and "Payroll"
    When the Helpdesk creates a ticket from an email of "Leo Marsh"
    Then the Helpdesk shall not set the product of the ticket
    And the ticket shall be in the triage queue

  @AC-068-3
  Scenario: TS-068-3-1 No covered product
    Given the customer "Cobalt Mining" has no active contract
    And "Ivo Grant" is an active customer user of "Cobalt Mining"
    When the Helpdesk creates a ticket from an email of "Ivo Grant"
    Then the Helpdesk shall not set the product of the ticket

  @AC-069-1
  Scenario: TS-069-1-1 Every team lead told
    Given "Ann Lee", "Ola Kim" and "Raj Patel" are the team leads of the three teams
    When the Helpdesk creates a ticket without a product
    Then the Helpdesk shall send "Ann Lee", "Ola Kim" and "Raj Patel" each a staff notice naming the ticket

  @AC-069-2
  Scenario: TS-069-2-1 No notice for a ticket with a product
    Given "Leo Marsh" is signed in to the portal
    When the Helpdesk creates a ticket for "Ledger" from the portal
    Then the Helpdesk shall not send a staff notice about the triage queue

  @AC-070-1
  Scenario: TS-070-1-1 Team lead sets the product
    Given the ticket T-1300 is in the triage queue
    And "Ann Lee" is the team lead of "Billing Team"
    When "Ann Lee" sets the product of T-1300 to "Ledger"
    Then T-1300 shall be in the team queue of "Billing Team"

  @AC-070-2
  Scenario: TS-070-2-1 Product of another team
    Given the ticket T-1301 is in the triage queue
    And "Ola Kim" is the team lead of "Mobile Team" only
    When "Ola Kim" sets the product of T-1301 to "Ledger"
    Then T-1301 shall be in the team queue of "Billing Team"

  @AC-070-3
  Scenario: TS-070-3-1 Agent cannot set the product
    Given the ticket T-1302 is in the triage queue
    And "Raj Patel" is an agent who is not a team lead
    When "Raj Patel" tries to set the product of T-1302
    Then the Helpdesk shall not set the product

  @AC-071-1
  Scenario: TS-071-1-1 Email without a subject
    Given "Leo Marsh" writes an email with an empty subject line
    When the Helpdesk creates a ticket from the email
    Then the subject of the ticket shall be "(no subject)"

  @AC-071-2
  Scenario: TS-071-2-1 Email with a subject
    Given "Leo Marsh" writes an email with the subject line "Export fails"
    When the Helpdesk creates a ticket from the email
    Then the subject of the ticket shall not be "(no subject)"

  @AC-072-1
  Scenario: TS-072-1-1 Ten attachments of 25 MB by email
    Given "Leo Marsh" writes an email with 10 attachments of 25 MB each
    When the Helpdesk creates a ticket from the email
    Then the ticket shall have all 10 attachments

  @AC-072-2
  Scenario: TS-072-2-1 Eleven attachments by email
    Given "Leo Marsh" writes an email with 11 attachments of 1 MB each
    When the Helpdesk creates a ticket from the email
    Then the ticket shall have the first 10 attachments
    And the Helpdesk shall leave out the 11th attachment

  @AC-072-3
  Scenario: TS-072-3-1 Oversized attachment on an email reply
    Given "Leo Marsh" is the requester of the open ticket T-1234
    And "Leo Marsh" writes an email with "[T-1234]" in its subject line whose first attachment has 25 MB and 1 byte and whose second has 2 MB
    When the Helpdesk adds the email to T-1234 as a customer reply
    Then the Helpdesk shall leave out the first attachment
    And the customer reply shall have the second attachment

  @AC-073-1
  Scenario: TS-073-1-1 Acknowledgement of a portal ticket
    Given "Leo Marsh" is signed in to the portal
    When the Helpdesk creates the ticket T-1400 with the subject "Export fails" and the priority High from the portal
    Then the Helpdesk shall send an acknowledgement with "T-1400", "Export fails" and High to "leo.marsh@acme.example"

  @AC-073-1
  Scenario: TS-073-1-2 Acknowledgement of an email ticket
    Given "Leo Marsh" writes an email with the subject line "Export fails"
    When the Helpdesk creates the ticket T-1401 from the email
    Then the Helpdesk shall send an acknowledgement with "T-1401", "Export fails" and Normal to "leo.marsh@acme.example"

  @AC-073-2
  Scenario: TS-073-2-1 Acknowledgement is no first response
    Given the Helpdesk has created the ticket T-1400
    When the Helpdesk sends the acknowledgement for T-1400
    Then T-1400 shall have no first response

  @AC-073-3
  Scenario: TS-073-3-1 No acknowledgement for a customer reply
    Given "Leo Marsh" is the requester of the open ticket T-1234
    When the Helpdesk adds a customer reply of "Leo Marsh" to T-1234
    Then the Helpdesk shall not send an acknowledgement

  @AC-074-1
  Scenario: TS-074-1-1 Left-out attachment named
    Given "Leo Marsh" writes an email whose attachment "trace.zip" has 40 MB
    When the Helpdesk creates a ticket from the email
    Then the acknowledgement shall name "trace.zip" as left out

  @AC-074-2
  Scenario: TS-074-2-1 Nothing left out
    Given "Leo Marsh" writes an email with one attachment of 2 MB
    When the Helpdesk creates a ticket from the email
    Then the acknowledgement shall not name any attachment as left out

  @AC-075-1
  Scenario: TS-075-1-1 Ticket number in the subject line
    Given the Helpdesk has created the ticket T-1234
    When the Helpdesk sends the acknowledgement for T-1234
    Then its subject line shall contain "[T-1234]"

  @AC-076-1
  Scenario: TS-076-1-1 Reply by the requester
    Given "Leo Marsh" is the requester of the open ticket T-1234
    When "Leo Marsh" sends an email with "[T-1234]" in its subject line
    Then the Helpdesk shall add the email to T-1234 as a customer reply

  @AC-076-2
  Scenario: TS-076-2-1 Reply by a support contact
    Given "Leo Marsh" is the requester of the open ticket T-1234
    When "Eva Stone" sends an email with "[T-1234]" in its subject line
    Then the Helpdesk shall add the email to T-1234 as a customer reply

  @AC-076-3
  Scenario: TS-076-3-1 Colleague who is not a support contact
    Given "Leo Marsh" is the requester of the open ticket T-1234
    When "Pia Holm" sends an email with "[T-1234]" in its subject line
    Then the Helpdesk shall not add the email to T-1234
    And the Helpdesk shall create a new ticket with the requester "Pia Holm"

  @AC-076-4
  Scenario: TS-076-4-1 Customer user of another customer
    Given "Leo Marsh" is the requester of the open ticket T-1234
    And "Omar Diaz" is an active customer user of "Borealis Bank"
    When "Omar Diaz" sends an email with "[T-1234]" in its subject line
    Then the Helpdesk shall not add the email to T-1234

  @AC-077-1
  Scenario: TS-077-1-1 Email to a closed ticket
    Given "Leo Marsh" is the requester of the closed ticket T-1234
    When "Leo Marsh" sends an email with "[T-1234]" in its subject line
    Then the Helpdesk shall create a new ticket that refers to T-1234

  @AC-077-2
  Scenario: TS-077-2-1 Closed ticket unchanged
    Given "Leo Marsh" is the requester of the closed ticket T-1234
    When "Leo Marsh" sends an email with "[T-1234]" in its subject line
    Then the Helpdesk shall not change T-1234

  @AC-078-1
  Scenario: TS-078-1-1 Requester replies in the portal
    Given "Leo Marsh" is the requester of the open ticket T-1234
    When "Leo Marsh" adds a customer reply to T-1234 in the portal
    Then the Helpdesk shall add the customer reply

  @AC-078-2
  Scenario: TS-078-2-1 Support contact replies in the portal
    Given "Leo Marsh" is the requester of the open ticket T-1234
    When "Eva Stone" adds a customer reply to T-1234 in the portal
    Then the Helpdesk shall add the customer reply

  @AC-078-3
  Scenario: TS-078-3-1 Colleague cannot reply in the portal
    Given "Leo Marsh" is the requester of the open ticket T-1234
    When "Pia Holm" tries to add a customer reply to T-1234 in the portal
    Then the Helpdesk shall not add the customer reply

  @AC-079-1
  Scenario: TS-079-1-1 Email from an unregistered address
    Given no customer user has the email address "nina.berg@acme.example"
    When an email from "nina.berg@acme.example" reaches the support address
    Then the Helpdesk shall keep it as a held email
    And the Helpdesk shall not create a ticket

  @AC-079-2
  Scenario: TS-079-2-1 Email from a deactivated customer user
    Given "Tim Roe" is a deactivated customer user with the email address "tim.roe@acme.example"
    When an email from "tim.roe@acme.example" reaches the support address
    Then the Helpdesk shall keep it as a held email

  @AC-079-3
  Scenario: TS-079-3-1 No answer to an unknown sender
    Given no customer user has the email address "nina.berg@acme.example"
    When the Helpdesk keeps an email from "nina.berg@acme.example" as a held email
    Then the Helpdesk shall not send any email to "nina.berg@acme.example"

  @AC-080-1
  Scenario: TS-080-1-1 Administrator sees held emails
    Given an email from "nina.berg@acme.example" with the subject line "Login issue" reached the support address at 10:15 and is a held email
    When an administrator opens the list of held emails
    Then the Helpdesk shall show "nina.berg@acme.example", "Login issue" and 10:15

  @AC-080-2
  Scenario: TS-080-2-1 Agent cannot see held emails
    Given a staff user who holds only the agent role is signed in
    When the staff user tries to open the list of held emails
    Then the Helpdesk shall not show it

  @AC-081-1
  Scenario: TS-081-1-1 Sender registered
    Given a held email from "nina.berg@acme.example"
    When an administrator registers "nina.berg@acme.example" as a customer user of "Acme Logistics"
    Then the Helpdesk shall create a ticket of "Acme Logistics" from the email with the new customer user as requester
    And the email shall no longer be a held email

  @AC-081-2
  Scenario: TS-081-2-1 Invitation and acknowledgement sent
    Given a held email from "nina.berg@acme.example"
    When an administrator registers "nina.berg@acme.example" as a customer user of "Acme Logistics"
    Then the Helpdesk shall send "nina.berg@acme.example" an invitation and an acknowledgement

  @AC-082-1
  Scenario: TS-082-1-1 Held email discarded
    Given a held email from "offers@spam.example"
    When an administrator discards it
    Then the email shall no longer be a held email
    And the Helpdesk shall not create a ticket from it

  @AC-082-2
  Scenario: TS-082-2-1 Sender not told of the discard
    Given a held email from "offers@spam.example"
    When an administrator discards it
    Then the Helpdesk shall not send any email to "offers@spam.example"

  @AC-083-1
  Scenario: TS-083-1-1 Out-of-office reply to a ticket
    Given "Leo Marsh" is the requester of the open ticket T-1234
    When an automatic email from "leo.marsh@acme.example" with "[T-1234]" in its subject line reaches the support address
    Then the Helpdesk shall not add it to T-1234
    And the Helpdesk shall not send any email in answer

  @AC-083-2
  Scenario: TS-083-2-1 Delivery failure from an unknown sender
    Given no customer user has the email address "mailer-daemon@mail.example"
    When an automatic email from "mailer-daemon@mail.example" reaches the support address
    Then the Helpdesk shall not keep it as a held email
    And the Helpdesk shall not create a ticket

  @AC-084-1
  Scenario: TS-084-1-1 Automatic email logged
    Given the log of automatic emails is empty
    When an automatic email reaches the support address
    Then the log of automatic emails shall contain that email

  @AC-084-2
  Scenario: TS-084-2-1 Log closed to non-administrators
    Given a staff user who holds only the manager role is signed in
    When the staff user tries to read the log of automatic emails
    Then the Helpdesk shall not show it
