---
feature: personal-space
requirements: [REQ-001, REQ-002, REQ-003, REQ-004, REQ-005, REQ-006, REQ-007, REQ-008, REQ-009, REQ-010, REQ-011, REQ-012, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018, REQ-019, REQ-020, REQ-021, REQ-022, REQ-023, REQ-024, REQ-025, REQ-026, REQ-027, REQ-028]
depends_on_features: [none]
---

# Personal space

A person signs up with a profile and gets a personal space in a base currency of their choice, which they can use alone without any household. This feature covers signing up, confirming and changing the email address, signing in and out, the sign-in lock, resetting the password, changing the display name and deleting the profile.

### REQ-001: Sign up

**Statement:** When a person signs up with an email address, a password, a display name and a base currency, the Finance Tracker shall create a profile with that email address, password and display name, and a personal space with that base currency.
**Rationale:** Anyone can use the Finance Tracker alone, so signing up needs nothing but the person's own details.
**Depends on:** none

#### Acceptance criteria

- **AC-001-1:** WHEN a person signs up with an email address that belongs to no profile, a password of 12 characters, a display name of 1 character and a base currency THEN the Finance Tracker SHALL create a profile with those details and a personal space with that base currency
- **AC-001-2:** WHEN a person signs up without choosing a base currency THEN the Finance Tracker SHALL NOT create a profile

### REQ-002: Unique email address

**Statement:** If a person signs up with an email address that already belongs to a profile, then the Finance Tracker shall refuse the sign-up.
**Rationale:** The email address identifies the profile for signing in and for every link the Finance Tracker sends.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-002-1:** WHEN a person signs up with an email address that belongs to a profile THEN the Finance Tracker SHALL refuse the sign-up
- **AC-002-2:** WHEN a person signs up with an email address that belonged to a profile that has been deleted THEN the Finance Tracker SHALL NOT refuse the sign-up

### REQ-003: Password length

**Statement:** If a person sets a password shorter than 12 characters, then the Finance Tracker shall refuse the password.
**Rationale:** A minimum length protects the private data in a personal space.
**Depends on:** none

#### Acceptance criteria

- **AC-003-1:** WHEN a person sets a password of 11 characters THEN the Finance Tracker SHALL refuse the password
- **AC-003-2:** WHEN a person sets a password of 12 characters THEN the Finance Tracker SHALL NOT refuse the password

### REQ-004: Display name length

**Statement:** If a person sets a display name shorter than 1 character or longer than 50 characters, then the Finance Tracker shall refuse the display name.
**Rationale:** Others must always see a name, and a name must fit wherever it is shown.
**Depends on:** none

#### Acceptance criteria

- **AC-004-1:** WHEN a person sets an empty display name THEN the Finance Tracker SHALL refuse the display name
- **AC-004-2:** WHEN a person sets a display name of 51 characters THEN the Finance Tracker SHALL refuse the display name
- **AC-004-3:** WHEN a person sets a display name of 50 characters THEN the Finance Tracker SHALL NOT refuse the display name

### REQ-005: Send the email confirmation link

**Statement:** When a profile is created, the Finance Tracker shall send an email confirmation link to its email address.
**Rationale:** The Finance Tracker must know that the person controls the email address before it relies on it for signing in and password resets.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-005-1:** WHEN a profile is created THEN the Finance Tracker SHALL send an email confirmation link to its email address

### REQ-006: Confirm the email address

**Statement:** When a person opens an email confirmation link that was sent to the email address of their profile no later than 24 hours after it was sent, the Finance Tracker shall mark the email address of the profile as confirmed.
**Rationale:** A link that stays valid for a limited time is less useful to anyone who gets hold of it later.
**Depends on:** REQ-005

#### Acceptance criteria

- **AC-006-1:** WHEN a person opens an email confirmation link 24 hours after it was sent THEN the Finance Tracker SHALL mark the email address of its profile as confirmed
- **AC-006-2:** WHEN a person opens an email confirmation link 24 hours and 1 minute after it was sent THEN the Finance Tracker SHALL NOT mark the email address of its profile as confirmed

### REQ-007: Send a new email confirmation link

**Statement:** When a person whose email address is not confirmed asks for a new email confirmation link, the Finance Tracker shall send a new email confirmation link to the email address of their profile.
**Rationale:** A person whose link expired must still be able to confirm their email address.
**Depends on:** REQ-005

#### Acceptance criteria

- **AC-007-1:** WHEN a person whose email address is not confirmed asks for a new email confirmation link THEN the Finance Tracker SHALL send a new email confirmation link to the email address of their profile
- **AC-007-2:** WHEN a person whose email address is confirmed asks for a new email confirmation link THEN the Finance Tracker SHALL NOT send an email confirmation link

### REQ-008: No access before confirmation

**Statement:** While the email address of a profile is not confirmed, the Finance Tracker shall not give the person access to their personal space.
**Rationale:** Signing in and password resets depend on an email address the person controls.
**Depends on:** REQ-006

#### Acceptance criteria

- **AC-008-1:** WHEN a person whose email address is not confirmed signs in THEN the Finance Tracker SHALL NOT give the person access to their personal space
- **AC-008-2:** WHEN a person whose email address is confirmed signs in THEN the Finance Tracker SHALL give the person access to their personal space

### REQ-009: Sign in

**Statement:** When a person signs in with the email address and the password of a profile, the Finance Tracker shall sign the person in to that profile.
**Rationale:** A person returns to their personal space by signing in.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-009-1:** WHEN a person signs in with the email address and the password of a profile THEN the Finance Tracker SHALL sign the person in to that profile
- **AC-009-2:** WHEN a person signs in with the email address of a profile and a different password THEN the Finance Tracker SHALL NOT sign the person in

### REQ-010: Send a password reset link

**Statement:** When a person asks for a password reset for an email address that belongs to a profile, the Finance Tracker shall send a password reset link to that email address.
**Rationale:** A person who has forgotten their password must be able to get back into their personal space.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-010-1:** WHEN a person asks for a password reset for an email address that belongs to a profile THEN the Finance Tracker SHALL send a password reset link to that email address
- **AC-010-2:** WHEN a person asks for a password reset for an email address that belongs to no profile THEN the Finance Tracker SHALL NOT send a password reset link

### REQ-011: Reset the password

**Statement:** When a person sets a new password through a password reset link no later than 1 hour after it was sent, the Finance Tracker shall replace the password of its profile with the new password.
**Rationale:** A short validity limits the harm of a reset link that reaches the wrong person.
**Depends on:** REQ-003, REQ-010

#### Acceptance criteria

- **AC-011-1:** WHEN a person sets a new password of 12 characters through a password reset link 1 hour after it was sent THEN the Finance Tracker SHALL replace the password of its profile with the new password
- **AC-011-2:** WHEN a person sets a new password through a password reset link 1 hour and 1 minute after it was sent THEN the Finance Tracker SHALL NOT replace the password of its profile

### REQ-012: Password reset link works once

**Statement:** If a password reset link has already been used to set a new password, then the Finance Tracker shall refuse the link.
**Rationale:** A used link must not let anyone else change the password again.
**Depends on:** REQ-011

#### Acceptance criteria

- **AC-012-1:** WHEN a person sets a new password through a password reset link that has already been used THEN the Finance Tracker SHALL NOT replace the password of its profile

### REQ-013: Change the display name

**Statement:** When a person changes their display name, the Finance Tracker shall show the new display name wherever their display name is shown.
**Rationale:** Others always see a person under their current name.
**Depends on:** REQ-004

#### Acceptance criteria

- **AC-013-1:** WHEN a person changes their display name THEN the Finance Tracker SHALL show the new display name wherever their display name is shown
- **AC-013-2:** WHEN a person changes their display name to one of 51 characters THEN the Finance Tracker SHALL NOT change their display name

### REQ-014: Delete the profile

**Statement:** When a person deletes their profile and enters its password again, the Finance Tracker shall permanently delete the profile and the person's personal space.
**Rationale:** Anyone must be able to erase their data, and the password protects against deletion by someone else at an unattended device.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-014-1:** WHEN a person deletes their profile and enters its password again THEN the Finance Tracker SHALL permanently delete the profile and the person's personal space
- **AC-014-2:** WHEN a person deletes their profile and enters a different password THEN the Finance Tracker SHALL NOT delete the profile

### REQ-015: Confirm the deletion by email

**Statement:** When a profile is deleted, the Finance Tracker shall send an email to its email address saying that the profile has been deleted.
**Rationale:** The person learns of the deletion even if it was not they who did it.
**Depends on:** REQ-014

#### Acceptance criteria

- **AC-015-1:** WHEN a profile is deleted THEN the Finance Tracker SHALL send an email to its email address saying that the profile has been deleted

### REQ-016: Base currency is fixed

**Statement:** The Finance Tracker shall not change the base currency of a personal space after the personal space is created.
**Rationale:** Changing it would change every past figure of the personal space.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-016-1:** WHEN a person tries to change the base currency of their personal space THEN the Finance Tracker SHALL NOT change the base currency

### REQ-017: A new email confirmation link cancels older ones

**Statement:** When the Finance Tracker sends an email confirmation link for a profile, the Finance Tracker shall make every email confirmation link it sent earlier for that profile invalid.
**Rationale:** Only the latest link a person asked for may confirm an email address.
**Depends on:** REQ-005, REQ-007, REQ-018

#### Acceptance criteria

- **AC-017-1:** WHEN a person opens an email confirmation link sent 1 hour ago AND a newer email confirmation link has been sent for the same profile THEN the Finance Tracker SHALL NOT confirm the email address
- **AC-017-2:** WHEN a person opens the newest email confirmation link of a profile 1 hour after it was sent THEN the Finance Tracker SHALL confirm the email address

### REQ-018: Ask to change the email address

**Statement:** When a person asks to change the email address of their profile to a new email address and enters their password, the Finance Tracker shall send an email confirmation link to the new email address.
**Rationale:** The Finance Tracker must know that the person controls the new email address before it relies on it, and the password protects against a change by someone else at an unattended device.
**Depends on:** REQ-009

#### Acceptance criteria

- **AC-018-1:** WHEN a person asks to change the email address of their profile to a new email address that belongs to no profile AND enters their password THEN the Finance Tracker SHALL send an email confirmation link to the new email address
- **AC-018-2:** WHEN a person asks to change the email address of their profile AND enters a different password THEN the Finance Tracker SHALL NOT send an email confirmation link

### REQ-019: New email address must be unused

**Statement:** If a person asks to change the email address of their profile to an email address that belongs to a profile, then the Finance Tracker shall refuse the change.
**Rationale:** The email address identifies the profile for signing in and for every link the Finance Tracker sends.
**Depends on:** REQ-018

#### Acceptance criteria

- **AC-019-1:** WHEN a person asks to change the email address of their profile to an email address that belongs to another profile THEN the Finance Tracker SHALL refuse the change AND SHALL NOT send an email confirmation link

### REQ-020: Confirm the new email address

**Statement:** When a person opens an email confirmation link that was sent to a new email address no later than 24 hours after it was sent, the Finance Tracker shall replace the email address of the profile with the new email address.
**Rationale:** The change takes effect only once the person has shown they control the new email address.
**Depends on:** REQ-018

#### Acceptance criteria

- **AC-020-1:** WHEN a person opens an email confirmation link that was sent to a new email address 24 hours after it was sent THEN the Finance Tracker SHALL replace the email address of the profile with the new email address
- **AC-020-2:** WHEN a person opens an email confirmation link that was sent to a new email address 24 hours and 1 minute after it was sent THEN the Finance Tracker SHALL NOT replace the email address of the profile

### REQ-021: Old email address stays until the change is confirmed

**Statement:** While a new email address of a profile is not confirmed, the Finance Tracker shall keep using the old email address of the profile for signing in and for every email it sends for the profile.
**Rationale:** A mistyped or unreachable new address must not lock the person out of their personal space.
**Depends on:** REQ-018, REQ-020

#### Acceptance criteria

- **AC-021-1:** WHEN a change of email address is not yet confirmed AND the person signs in with the old email address and the password THEN the Finance Tracker SHALL sign the person in
- **AC-021-2:** WHEN a change of email address is not yet confirmed AND the person signs in with the new email address and the password THEN the Finance Tracker SHALL NOT sign the person in

### REQ-022: Tell the old email address about the change

**Statement:** When the Finance Tracker replaces the email address of a profile, the Finance Tracker shall send an email to the old email address saying that it has been replaced.
**Rationale:** The person learns of the change even if it was not they who made it.
**Depends on:** REQ-020

#### Acceptance criteria

- **AC-022-1:** WHEN the Finance Tracker replaces the email address of a profile THEN the Finance Tracker SHALL send an email to the old email address saying that it has been replaced

### REQ-023: Lock sign-in after 5 wrong passwords

**Statement:** When a person enters a wrong password for a profile for the 5th time in a row, the Finance Tracker shall start a sign-in lock of 15 minutes on that profile.
**Rationale:** A sign-in lock makes guessing a password slow.
**Depends on:** REQ-009

#### Acceptance criteria

- **AC-023-1:** WHEN a person enters a wrong password for a profile for the 5th time in a row THEN the Finance Tracker SHALL start a sign-in lock of 15 minutes on that profile
- **AC-023-2:** WHEN a person enters a wrong password for a profile for the 4th time in a row THEN the Finance Tracker SHALL NOT start a sign-in lock

### REQ-024: Refuse sign-in during a sign-in lock

**Statement:** While a sign-in lock is on a profile, the Finance Tracker shall refuse every sign-in to that profile.
**Rationale:** The lock must also stop a guess that happens to be right.
**Depends on:** REQ-023

#### Acceptance criteria

- **AC-024-1:** WHEN a person signs in with the right password 14 minutes after a sign-in lock started on the profile THEN the Finance Tracker SHALL refuse the sign-in
- **AC-024-2:** WHEN a person signs in with the right password 15 minutes after a sign-in lock started on the profile THEN the Finance Tracker SHALL sign the person in

### REQ-025: A successful sign-in starts the count again

**Statement:** When a person signs in to a profile, the Finance Tracker shall count wrong passwords for that profile from zero again.
**Rationale:** Only wrong passwords in a row point to guessing.
**Depends on:** REQ-023

#### Acceptance criteria

- **AC-025-1:** WHEN a person enters 4 wrong passwords for a profile, then signs in, then enters 4 wrong passwords again THEN the Finance Tracker SHALL NOT start a sign-in lock

### REQ-026: Tell the person about a sign-in lock

**Statement:** When a sign-in lock starts on a profile, the Finance Tracker shall send an email to the email address of the profile saying that sign-in is locked for 15 minutes.
**Rationale:** The person learns that someone may be guessing their password.
**Depends on:** REQ-023

#### Acceptance criteria

- **AC-026-1:** WHEN a sign-in lock starts on a profile THEN the Finance Tracker SHALL send an email to the email address of the profile saying that sign-in is locked for 15 minutes

### REQ-027: Password reset during a sign-in lock

**Statement:** While a sign-in lock is on a profile, the Finance Tracker shall send a password reset link when a person asks for a password reset for the email address of that profile.
**Rationale:** A person who has forgotten their password and locked themselves out must still be able to set a new one.
**Depends on:** REQ-010, REQ-023

#### Acceptance criteria

- **AC-027-1:** WHEN a sign-in lock is on a profile AND a person asks for a password reset for the email address of that profile THEN the Finance Tracker SHALL send a password reset link to that email address

### REQ-028: Sign out

**Statement:** When a person signs out, the Finance Tracker shall end the person's sign-in on the device they signed out on.
**Rationale:** A person must be able to leave a device without leaving their personal space open on it.
**Depends on:** REQ-009

#### Acceptance criteria

- **AC-028-1:** WHEN a person signs out on a device THEN the Finance Tracker SHALL end the person's sign-in on that device
- **AC-028-2:** WHEN a person is signed in on two devices AND signs out on one of them THEN the Finance Tracker SHALL NOT end the person's sign-in on the other device
