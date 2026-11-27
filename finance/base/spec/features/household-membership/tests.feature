# feature: household-membership
# requirements: REQ-029, REQ-030, REQ-031, REQ-032, REQ-033, REQ-034, REQ-035, REQ-036, REQ-037, REQ-038, REQ-039, REQ-040, REQ-041, REQ-042, REQ-043, REQ-044, REQ-045, REQ-046, REQ-047, REQ-048, REQ-049, REQ-050, REQ-051, REQ-052, REQ-053, REQ-054, REQ-055, REQ-056, REQ-057

Feature: Household membership

  @AC-029-1
  Scenario: TS-029-1-1 Create a household
    Given Ana is not a member of a household
    When Ana creates a household named "Home" with the base currency "EUR"
    Then the Finance Tracker shall create the household "Home" with the base currency "EUR"
    And Ana shall be its member and administrator

  @AC-030-1
  Scenario: TS-030-1-1 Create a second household
    Given Ana is a member of the household "Home"
    When Ana creates a household named "Flat"
    Then the Finance Tracker shall not create the household "Flat"

  @AC-031-1
  Scenario: TS-031-1-1 Empty household name
    When a person sets an empty household name
    Then the Finance Tracker shall refuse the name

  @AC-031-2
  Scenario: TS-031-2-1 Household name one character too long
    When a person sets a household name of 51 characters
    Then the Finance Tracker shall refuse the name

  @AC-031-3
  Scenario: TS-031-3-1 Household name of the maximum length
    When a person sets a household name of 50 characters
    Then the Finance Tracker shall not refuse the name

  @AC-032-1
  Scenario: TS-032-1-1 Administrator renames the household
    Given Ana is an administrator of the household "Home"
    When Ana changes the name of the household to "Our home"
    Then the household shall be named "Our home"

  @AC-032-2
  Scenario: TS-032-2-1 Member without the role renames the household
    Given Bo is a member of the household "Home" who is not an administrator
    When Bo changes the name of the household to "Bo's place"
    Then the household shall be named "Home"

  @AC-033-1
  Scenario: TS-033-1-1 Household base currency cannot be changed
    Given the household "Home" has the base currency "EUR"
    And Ana is its administrator
    When Ana tries to change the base currency of the household to "USD"
    Then the base currency of the household shall be "EUR"

  @AC-034-1
  Scenario: TS-034-1-1 Administrator invites a person
    Given Ana is an administrator of the household "Home"
    When Ana invites "bo@example.com" to the household
    Then the Finance Tracker shall send an invitation to "bo@example.com"

  @AC-034-2
  Scenario: TS-034-2-1 Member without the role invites a person
    Given Bo is a member of the household "Home" who is not an administrator
    When Bo invites "cy@example.com" to the household
    Then the Finance Tracker shall not send an invitation

  @AC-035-1
  Scenario: TS-035-1-1 Invite to a full household
    Given the household "Home" has 6 members
    And Ana is its administrator
    When Ana invites "gil@example.com" to the household
    Then the Finance Tracker shall refuse to send the invitation

  @AC-035-2
  Scenario: TS-035-2-1 Invite to a household with one place left
    Given the household "Home" has 5 members
    And Ana is its administrator
    When Ana invites "fay@example.com" to the household
    Then the Finance Tracker shall send an invitation to "fay@example.com"

  @AC-036-1
  Scenario: TS-036-1-1 Invite a current member
    Given Bo, with the email address "bo@example.com", is a member of the household "Home"
    And Ana is its administrator
    When Ana invites "bo@example.com" to the household
    Then the Finance Tracker shall refuse to send the invitation

  @AC-037-1
  Scenario: TS-037-1-1 Invite again while an invitation is pending
    Given an invitation to the household "Home" for "bo@example.com" was sent 3 days ago and is pending
    When an administrator of the household invites "bo@example.com" again
    Then the Finance Tracker shall send a new invitation to "bo@example.com"
    And the invitation sent 3 days ago shall no longer be pending

  @AC-038-1
  Scenario: TS-038-1-1 Accept a withdrawn invitation
    Given an invitation to the household "Home" for "bo@example.com" is pending
    And an administrator of the household withdraws it
    When Bo, whose profile has the email address "bo@example.com", accepts the invitation
    Then the Finance Tracker shall not make Bo a member of the household

  @AC-039-1
  Scenario: TS-039-1-1 See a pending invitation on signing in
    Given an invitation to the household "Home" for "bo@example.com" is pending
    And Bo's profile has the email address "bo@example.com"
    When Bo signs in
    Then the Finance Tracker shall show Bo the invitation to the household "Home"

  @AC-039-2
  Scenario: TS-039-2-1 See a pending invitation after signing up
    Given an invitation to the household "Home" for "cy@example.com" is pending
    And no profile has the email address "cy@example.com"
    When a person signs up with "cy@example.com" and confirms the email address
    Then the Finance Tracker shall show the person the invitation to the household "Home"

  @AC-040-1
  Scenario: TS-040-1-1 Accept at the end of the invitation's validity
    Given an invitation to the household "Home" for "bo@example.com" was sent 7 days ago and is pending
    And Bo's profile has the email address "bo@example.com"
    When Bo accepts the invitation
    Then Bo shall be a member of the household "Home"

  @AC-040-2
  Scenario: TS-040-2-1 Accept after the invitation's validity
    Given an invitation to the household "Home" for "bo@example.com" was sent 7 days and 1 minute ago
    And Bo's profile has the email address "bo@example.com"
    When Bo accepts the invitation
    Then Bo shall not be a member of the household "Home"

  @AC-040-3
  Scenario: TS-040-3-1 Accept an invitation for another email address
    Given an invitation to the household "Home" for "bo@example.com" is pending
    And Cy's profile has the email address "cy@example.com"
    When Cy accepts the invitation
    Then Cy shall not be a member of the household "Home"

  @AC-041-1
  Scenario: TS-041-1-1 Accept while a member of another household
    Given Bo is a member of the household "Flat"
    And an invitation to the household "Home" for Bo's email address is pending
    When Bo accepts the invitation
    Then the Finance Tracker shall refuse the acceptance
    And the invitation shall stay pending

  @AC-042-1
  Scenario: TS-042-1-1 Accept into a full household
    Given the household "Home" has 6 members
    And an invitation to the household for Gil's email address is pending
    When Gil accepts the invitation
    Then the Finance Tracker shall refuse the acceptance

  @AC-042-2
  Scenario: TS-042-2-1 Accept into a household with one place left
    Given the household "Home" has 5 members
    And an invitation to the household for Fay's email address is pending
    When Fay accepts the invitation
    Then Fay shall be a member of the household "Home"

  @AC-043-1
  Scenario: TS-043-1-1 Decline an invitation
    Given Ana, an administrator of the household "Home", sent an invitation to Bo's email address
    And the invitation is pending
    When Bo declines the invitation
    Then the invitation shall no longer be pending
    And the Finance Tracker shall send an email to Ana saying that the invitation was declined

  @AC-044-1
  Scenario: TS-044-1-1 Administrator makes a member an administrator
    Given Ana is an administrator of the household "Home"
    And Bo is a member of the household who is not an administrator
    When Ana makes Bo an administrator
    Then Bo shall be an administrator of the household

  @AC-044-2
  Scenario: TS-044-2-1 Member without the role makes a member an administrator
    Given Bo and Cy are members of the household "Home" who are not administrators
    When Bo makes Cy an administrator
    Then Cy shall not be an administrator of the household

  @AC-045-1
  Scenario: TS-045-1-1 Take the role away from another administrator
    Given Ana and Bo are administrators of the household "Home"
    When Ana takes the administrator role away from Bo
    Then Bo shall be a member of the household without the administrator role

  @AC-045-2
  Scenario: TS-045-2-1 Give up the role while another administrator remains
    Given Ana and Bo are the 2 administrators of the household "Home"
    When Ana takes the administrator role away from Ana
    Then Ana shall be a member of the household without the administrator role

  @AC-046-1
  Scenario: TS-046-1-1 The only administrator gives up the role
    Given Ana is the only administrator of the household "Home"
    When Ana takes the administrator role away from Ana
    Then the Finance Tracker shall refuse to take the role away
    And Ana shall be an administrator of the household

  @AC-047-1
  Scenario: TS-047-1-1 Member leaves the household
    Given Bo is a member of the household "Home" who is not an administrator
    When Bo leaves the household
    Then Bo shall not be a member of the household "Home"
    And Bo's personal space shall be unchanged

  @AC-048-1
  Scenario: TS-048-1-1 The only administrator leaves others behind
    Given the household "Home" has 2 members
    And Ana is its only administrator
    When Ana leaves the household
    Then the Finance Tracker shall refuse to let Ana leave

  @AC-048-2
  Scenario: TS-048-2-1 One of two administrators leaves
    Given the household "Home" has 3 members
    And Ana and Bo are its administrators
    When Ana leaves the household
    Then Ana shall not be a member of the household "Home"

  @AC-049-1
  Scenario: TS-049-1-1 Administrator removes a member
    Given Ana is an administrator of the household "Home"
    And Bo is a member of the household who is not an administrator
    When Ana removes Bo from the household
    Then Bo shall not be a member of the household "Home"
    And Bo's personal space shall be unchanged

  @AC-049-2
  Scenario: TS-049-2-1 Member without the role removes a member
    Given Bo and Cy are members of the household "Home" who are not administrators
    When Bo removes Cy from the household
    Then Cy shall be a member of the household "Home"

  @AC-050-1
  Scenario: TS-050-1-1 Administrator removes another administrator
    Given Ana and Bo are administrators of the household "Home"
    When Ana removes Bo from the household
    Then the Finance Tracker shall refuse the removal
    And Bo shall be a member of the household "Home"

  @AC-051-1
  Scenario: TS-051-1-1 Removed person is told by email
    Given Bo is a member of the household "Home" who is not an administrator
    When an administrator removes Bo from the household
    Then the Finance Tracker shall send an email to Bo saying that Bo was removed from the household

  @AC-051-2
  Scenario: TS-051-2-1 No removal email on leaving
    Given Bo is a member of the household "Home" who is not an administrator
    When Bo leaves the household
    Then the Finance Tracker shall not send Bo an email saying that Bo was removed

  @AC-052-1
  Scenario: TS-052-1-1 The only member leaves
    Given Ana is the only member of the household "Home"
    When Ana leaves the household
    Then the household "Home" shall be an archived household with no members

  @AC-053-1
  Scenario: TS-053-1-1 Accept an invitation to an archived household
    Given an invitation to the household "Home" for Bo's email address is pending
    And the household "Home" becomes an archived household
    When Bo accepts the invitation
    Then the Finance Tracker shall not make Bo a member of the household

  @AC-054-1
  Scenario: TS-054-1-1 Restore an archived household
    Given Ana is the last member of the archived household "Home"
    And Ana is not a member of a household
    When Ana restores the household "Home"
    Then the household "Home" shall no longer be archived
    And Ana shall be its only member and administrator

  @AC-054-2
  Scenario: TS-054-2-1 Restore while a member of another household
    Given Ana is the last member of the archived household "Home"
    And Ana is a member of the household "Flat"
    When Ana restores the household "Home"
    Then the household "Home" shall stay archived

  @AC-054-3
  Scenario: TS-054-3-1 Restore by someone else
    Given Ana is the last member of the archived household "Home"
    And Bo was a member of the household before Ana
    When Bo restores the household "Home"
    Then the household "Home" shall stay archived

  @AC-055-1
  Scenario: TS-055-1-1 Delete an archived household
    Given Ana is the last member of the archived household "Home"
    When Ana deletes the household "Home"
    Then the Finance Tracker shall permanently delete the household "Home"
    And Ana's personal space shall be unchanged

  @AC-055-2
  Scenario: TS-055-2-1 Delete an archived household by someone else
    Given Ana is the last member of the archived household "Home"
    And Bo was a member of the household before Ana
    When Bo deletes the household "Home"
    Then the household "Home" shall not be deleted

  @AC-056-1
  Scenario: TS-056-1-1 Delete the profile while a member
    Given Bo is a member of the household "Home"
    When Bo deletes the profile and enters its password again
    Then the Finance Tracker shall refuse to delete Bo's profile

  @AC-056-2
  Scenario: TS-056-2-1 Delete the profile outside a household
    Given Bo is not a member of a household
    When Bo deletes the profile and enters its password again
    Then the Finance Tracker shall delete Bo's profile

  @AC-057-1
  Scenario: TS-057-1-1 Deleting the profile of the last member
    Given Ana is the last member of the archived household "Home"
    When the Finance Tracker deletes Ana's profile
    Then the Finance Tracker shall permanently delete the household "Home"

  @AC-057-2
  Scenario: TS-057-2-1 Deleting the profile of an earlier member
    Given Ana is the last member of the archived household "Home"
    And Bo was a member of the household before Ana
    When the Finance Tracker deletes Bo's profile
    Then the household "Home" shall not be deleted
