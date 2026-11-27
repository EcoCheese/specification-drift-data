# feature: personal-space
# requirements: REQ-001, REQ-002, REQ-003, REQ-004, REQ-005, REQ-006, REQ-007, REQ-008, REQ-009, REQ-010, REQ-011, REQ-012, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018, REQ-019, REQ-020, REQ-021, REQ-022, REQ-023, REQ-024, REQ-025, REQ-026, REQ-027, REQ-028

Feature: Personal space

  @AC-001-1
  Scenario: TS-001-1-1 Sign up with valid details
    Given no profile has the email address "ana@example.com"
    When a person signs up with the email address "ana@example.com", a password of 12 characters, the display name "A" and the base currency "EUR"
    Then the Finance Tracker shall create a profile with the email address "ana@example.com" and the display name "A"
    And the Finance Tracker shall create a personal space with the base currency "EUR"

  @AC-001-2
  Scenario: TS-001-2-1 Sign up without a base currency
    Given no profile has the email address "ana@example.com"
    When a person signs up with the email address "ana@example.com", a password of 12 characters and the display name "Ana" but no base currency
    Then the Finance Tracker shall not create a profile

  @AC-002-1
  Scenario: TS-002-1-1 Sign up with an email address already in use
    Given a profile has the email address "ana@example.com"
    When a person signs up with the email address "ana@example.com"
    Then the Finance Tracker shall refuse the sign-up

  @AC-002-2
  Scenario: TS-002-2-1 Sign up with the email address of a deleted profile
    Given the profile with the email address "ana@example.com" has been deleted
    When a person signs up with the email address "ana@example.com", a password of 12 characters, the display name "Ana" and the base currency "EUR"
    Then the Finance Tracker shall not refuse the sign-up

  @AC-003-1
  Scenario: TS-003-1-1 Password one character too short
    When a person sets a password of 11 characters
    Then the Finance Tracker shall refuse the password

  @AC-003-2
  Scenario: TS-003-2-1 Password of the minimum length
    When a person sets a password of 12 characters
    Then the Finance Tracker shall not refuse the password

  @AC-004-1
  Scenario: TS-004-1-1 Empty display name
    When a person sets an empty display name
    Then the Finance Tracker shall refuse the display name

  @AC-004-2
  Scenario: TS-004-2-1 Display name one character too long
    When a person sets a display name of 51 characters
    Then the Finance Tracker shall refuse the display name

  @AC-004-3
  Scenario: TS-004-3-1 Display name of the maximum length
    When a person sets a display name of 50 characters
    Then the Finance Tracker shall not refuse the display name

  @AC-005-1
  Scenario: TS-005-1-1 Confirmation link sent on sign-up
    When a person signs up with the email address "ana@example.com"
    Then the Finance Tracker shall send an email confirmation link to "ana@example.com"

  @AC-006-1
  Scenario: TS-006-1-1 Confirmation link opened at the end of its validity
    Given an email confirmation link was sent to "ana@example.com" 24 hours ago
    When the person opens the link
    Then the Finance Tracker shall mark "ana@example.com" as confirmed

  @AC-006-2
  Scenario: TS-006-2-1 Confirmation link opened after its validity
    Given an email confirmation link was sent to "ana@example.com" 24 hours and 1 minute ago
    When the person opens the link
    Then the Finance Tracker shall not mark "ana@example.com" as confirmed

  @AC-007-1
  Scenario: TS-007-1-1 New confirmation link for an unconfirmed email address
    Given the email address "ana@example.com" of a profile is not confirmed
    When the person asks for a new email confirmation link
    Then the Finance Tracker shall send a new email confirmation link to "ana@example.com"

  @AC-007-2
  Scenario: TS-007-2-1 No confirmation link for a confirmed email address
    Given the email address "ana@example.com" of a profile is confirmed
    When the person asks for a new email confirmation link
    Then the Finance Tracker shall not send an email confirmation link

  @AC-008-1
  Scenario: TS-008-1-1 Sign in before confirmation
    Given the email address of Ana's profile is not confirmed
    When Ana signs in with the email address and password of the profile
    Then the Finance Tracker shall not give Ana access to the personal space

  @AC-008-2
  Scenario: TS-008-2-1 Sign in after confirmation
    Given the email address of Ana's profile is confirmed
    When Ana signs in with the email address and password of the profile
    Then the Finance Tracker shall give Ana access to the personal space

  @AC-009-1
  Scenario: TS-009-1-1 Sign in with the right password
    Given a profile has the email address "ana@example.com" and a password
    When a person signs in with "ana@example.com" and that password
    Then the Finance Tracker shall sign the person in to that profile

  @AC-009-2
  Scenario: TS-009-2-1 Sign in with a wrong password
    Given a profile has the email address "ana@example.com" and a password
    When a person signs in with "ana@example.com" and a different password
    Then the Finance Tracker shall not sign the person in

  @AC-010-1
  Scenario: TS-010-1-1 Password reset for a known email address
    Given a profile has the email address "ana@example.com"
    When a person asks for a password reset for "ana@example.com"
    Then the Finance Tracker shall send a password reset link to "ana@example.com"

  @AC-010-2
  Scenario: TS-010-2-1 Password reset for an unknown email address
    Given no profile has the email address "bo@example.com"
    When a person asks for a password reset for "bo@example.com"
    Then the Finance Tracker shall not send a password reset link

  @AC-011-1
  Scenario: TS-011-1-1 Reset at the end of the link's validity
    Given a password reset link was sent to "ana@example.com" 1 hour ago
    When the person sets a new password of 12 characters through the link
    Then the Finance Tracker shall replace the password of the profile with the new password

  @AC-011-2
  Scenario: TS-011-2-1 Reset after the link's validity
    Given a password reset link was sent to "ana@example.com" 1 hour and 1 minute ago
    When the person sets a new password of 12 characters through the link
    Then the Finance Tracker shall not replace the password of the profile

  @AC-012-1
  Scenario: TS-012-1-1 Reset link used a second time
    Given a password reset link has already been used to set a new password
    When a person sets another new password through the same link
    Then the Finance Tracker shall not replace the password of the profile

  @AC-013-1
  Scenario: TS-013-1-1 Change the display name
    Given Ana's display name is "Ana"
    When Ana changes the display name to "Anna"
    Then the Finance Tracker shall show "Anna" wherever Ana's display name is shown

  @AC-013-2
  Scenario: TS-013-2-1 Change the display name to one that is too long
    Given Ana's display name is "Ana"
    When Ana changes the display name to one of 51 characters
    Then the Finance Tracker shall not change Ana's display name

  @AC-014-1
  Scenario: TS-014-1-1 Delete the profile with the right password
    Given Ana has a profile and a personal space
    When Ana deletes the profile and enters its password again
    Then the Finance Tracker shall permanently delete Ana's profile and personal space

  @AC-014-2
  Scenario: TS-014-2-1 Delete the profile with a wrong password
    Given Ana has a profile and a personal space
    When Ana deletes the profile and enters a different password
    Then the Finance Tracker shall not delete Ana's profile

  @AC-015-1
  Scenario: TS-015-1-1 Deletion confirmed by email
    Given Ana's profile has the email address "ana@example.com"
    When Ana's profile is deleted
    Then the Finance Tracker shall send an email to "ana@example.com" saying that the profile has been deleted

  @AC-016-1
  Scenario: TS-016-1-1 Base currency cannot be changed
    Given Ana's personal space has the base currency "EUR"
    When Ana tries to change the base currency to "USD"
    Then the Finance Tracker shall not change the base currency
    And the base currency of Ana's personal space shall be "EUR"

  @AC-017-1
  Scenario: TS-017-1-1 Older confirmation link no longer works
    Given an email confirmation link was sent to "ana@example.com" 1 hour ago
    And a newer email confirmation link has since been sent for the same profile
    When the person opens the older link
    Then the Finance Tracker shall not confirm the email address

  @AC-017-2
  Scenario: TS-017-2-1 Newest confirmation link works
    Given the newest email confirmation link of a profile was sent to "ana@example.com" 1 hour ago
    When the person opens that link
    Then the Finance Tracker shall confirm the email address

  @AC-018-1
  Scenario: TS-018-1-1 Ask to change the email address with the right password
    Given Ana's profile has the email address "ana@example.com"
    And no profile has the email address "ana@example.org"
    When Ana asks to change the email address to "ana@example.org" and enters the password of the profile
    Then the Finance Tracker shall send an email confirmation link to "ana@example.org"

  @AC-018-2
  Scenario: TS-018-2-1 Ask to change the email address with a wrong password
    Given Ana's profile has the email address "ana@example.com"
    When Ana asks to change the email address to "ana@example.org" and enters a different password
    Then the Finance Tracker shall not send an email confirmation link

  @AC-019-1
  Scenario: TS-019-1-1 Change to an email address already in use
    Given Ana's profile has the email address "ana@example.com"
    And another profile has the email address "bo@example.com"
    When Ana asks to change the email address to "bo@example.com" and enters the password of the profile
    Then the Finance Tracker shall refuse the change
    And the Finance Tracker shall not send an email confirmation link

  @AC-020-1
  Scenario: TS-020-1-1 New email address confirmed at the end of the link's validity
    Given an email confirmation link was sent to the new email address "ana@example.org" of Ana's profile 24 hours ago
    When Ana opens the link
    Then the email address of Ana's profile shall be "ana@example.org"

  @AC-020-2
  Scenario: TS-020-2-1 New email address confirmed after the link's validity
    Given Ana's profile has the email address "ana@example.com"
    And an email confirmation link was sent to the new email address "ana@example.org" 24 hours and 1 minute ago
    When Ana opens the link
    Then the email address of Ana's profile shall be "ana@example.com"

  @AC-021-1
  Scenario: TS-021-1-1 Sign in with the old email address before confirmation
    Given Ana's profile has the email address "ana@example.com"
    And Ana has asked to change it to "ana@example.org" but has not confirmed the change
    When Ana signs in with "ana@example.com" and the password of the profile
    Then the Finance Tracker shall sign Ana in

  @AC-021-2
  Scenario: TS-021-2-1 Sign in with the new email address before confirmation
    Given Ana's profile has the email address "ana@example.com"
    And Ana has asked to change it to "ana@example.org" but has not confirmed the change
    When Ana signs in with "ana@example.org" and the password of the profile
    Then the Finance Tracker shall not sign Ana in

  @AC-022-1
  Scenario: TS-022-1-1 Old email address told about the change
    Given Ana's profile has the email address "ana@example.com"
    When the Finance Tracker replaces it with "ana@example.org"
    Then the Finance Tracker shall send an email to "ana@example.com" saying that it has been replaced

  @AC-023-1
  Scenario: TS-023-1-1 Fifth wrong password in a row
    Given a person has entered a wrong password for Ana's profile 4 times in a row
    When a person enters a wrong password for Ana's profile again
    Then the Finance Tracker shall start a sign-in lock of 15 minutes on Ana's profile

  @AC-023-2
  Scenario: TS-023-2-1 Fourth wrong password in a row
    Given a person has entered a wrong password for Ana's profile 3 times in a row
    When a person enters a wrong password for Ana's profile again
    Then the Finance Tracker shall not start a sign-in lock

  @AC-024-1
  Scenario: TS-024-1-1 Right password during the sign-in lock
    Given a sign-in lock started on Ana's profile 14 minutes ago
    When Ana signs in with the right password
    Then the Finance Tracker shall refuse the sign-in

  @AC-024-2
  Scenario: TS-024-2-1 Right password when the sign-in lock has ended
    Given a sign-in lock started on Ana's profile 15 minutes ago
    When Ana signs in with the right password
    Then the Finance Tracker shall sign Ana in

  @AC-025-1
  Scenario: TS-025-1-1 Successful sign-in starts the count again
    Given a person has entered a wrong password for Ana's profile 4 times in a row
    And Ana has then signed in with the right password
    When a person enters a wrong password for Ana's profile 4 more times
    Then the Finance Tracker shall not start a sign-in lock

  @AC-026-1
  Scenario: TS-026-1-1 Email about the sign-in lock
    Given Ana's profile has the email address "ana@example.com"
    When a sign-in lock starts on Ana's profile
    Then the Finance Tracker shall send an email to "ana@example.com" saying that sign-in is locked for 15 minutes

  @AC-027-1
  Scenario: TS-027-1-1 Password reset during the sign-in lock
    Given Ana's profile has the email address "ana@example.com"
    And a sign-in lock is on Ana's profile
    When a person asks for a password reset for "ana@example.com"
    Then the Finance Tracker shall send a password reset link to "ana@example.com"

  @AC-028-1
  Scenario: TS-028-1-1 Sign out on a device
    Given Ana is signed in on a phone
    When Ana signs out on the phone
    Then the Finance Tracker shall end Ana's sign-in on the phone

  @AC-028-2
  Scenario: TS-028-2-1 Signing out on one device keeps the other
    Given Ana is signed in on a phone and on a laptop
    When Ana signs out on the phone
    Then the Finance Tracker shall not end Ana's sign-in on the laptop
