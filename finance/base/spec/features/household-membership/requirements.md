---
feature: household-membership
requirements: [REQ-029, REQ-030, REQ-031, REQ-032, REQ-033, REQ-034, REQ-035, REQ-036, REQ-037, REQ-038, REQ-039, REQ-040, REQ-041, REQ-042, REQ-043, REQ-044, REQ-045, REQ-046, REQ-047, REQ-048, REQ-049, REQ-050, REQ-051, REQ-052, REQ-053, REQ-054, REQ-055, REQ-056, REQ-057]
depends_on_features: [personal-space]
---

# Household membership

People who share their money life form a household on top of their personal spaces. This feature covers creating a household, inviting people into it, the administrator role, leaving and removal, and archiving, restoring and deleting a household. Which accounts take part in a household is specified in the accounts feature.

### REQ-029: Create a household

**Statement:** When a person who is not a member of a household creates a household with a name and a base currency, the Finance Tracker shall create the household and make the person its member and administrator.
**Rationale:** A person who wants to share their money life starts a household and runs it until they hand the role on.
**Depends on:** REQ-001

#### Acceptance criteria

- **AC-029-1:** WHEN a person who is not a member of a household creates a household with a name and a base currency THEN the Finance Tracker SHALL create the household with that name and base currency AND SHALL make the person its member and administrator

### REQ-030: One household per person

**Statement:** If a member of a household creates a household, then the Finance Tracker shall refuse to create it.
**Rationale:** A person belongs to at most one household.
**Depends on:** REQ-029

#### Acceptance criteria

- **AC-030-1:** WHEN a member of a household creates a household THEN the Finance Tracker SHALL NOT create the household

### REQ-031: Household name length

**Statement:** If a household name is shorter than 1 character or longer than 50 characters, then the Finance Tracker shall refuse the name.
**Rationale:** Members must always see a name, and a name must fit wherever it is shown.
**Depends on:** none

#### Acceptance criteria

- **AC-031-1:** WHEN a person sets an empty household name THEN the Finance Tracker SHALL refuse the name
- **AC-031-2:** WHEN a person sets a household name of 51 characters THEN the Finance Tracker SHALL refuse the name
- **AC-031-3:** WHEN a person sets a household name of 50 characters THEN the Finance Tracker SHALL NOT refuse the name

### REQ-032: Change the household name

**Statement:** When an administrator changes the name of their household, the Finance Tracker shall change the name of the household.
**Rationale:** Managing the household's settings is the administrator's role.
**Depends on:** REQ-029, REQ-031

#### Acceptance criteria

- **AC-032-1:** WHEN an administrator changes the name of their household THEN the Finance Tracker SHALL change the name of the household
- **AC-032-2:** WHEN a member who is not an administrator changes the name of their household THEN the Finance Tracker SHALL NOT change the name of the household

### REQ-033: Household base currency is fixed

**Statement:** The Finance Tracker shall not change the base currency of a household after the household is created.
**Rationale:** Changing it would change every past figure of the household.
**Depends on:** REQ-029

#### Acceptance criteria

- **AC-033-1:** WHEN an administrator tries to change the base currency of their household THEN the Finance Tracker SHALL NOT change the base currency

### REQ-034: Invite a person

**Statement:** When an administrator invites an email address to their household, the Finance Tracker shall send an invitation to that email address.
**Rationale:** People join a household only when someone already in it asks them to.
**Depends on:** REQ-029

#### Acceptance criteria

- **AC-034-1:** WHEN an administrator invites an email address to their household THEN the Finance Tracker SHALL send an invitation to that email address
- **AC-034-2:** WHEN a member who is not an administrator invites an email address to their household THEN the Finance Tracker SHALL NOT send an invitation

### REQ-035: Member limit for invitations

**Statement:** If an administrator invites an email address to a household that has 6 members, then the Finance Tracker shall refuse to send the invitation.
**Rationale:** A household has at most 6 members.
**Depends on:** REQ-034

#### Acceptance criteria

- **AC-035-1:** WHEN an administrator invites an email address to a household that has 6 members THEN the Finance Tracker SHALL refuse to send the invitation
- **AC-035-2:** WHEN an administrator invites an email address to a household that has 5 members THEN the Finance Tracker SHALL send the invitation

### REQ-036: No invitation for a current member

**Statement:** If an administrator invites the email address of a member of their own household, then the Finance Tracker shall refuse to send the invitation.
**Rationale:** A member cannot join the household they are already in.
**Depends on:** REQ-034

#### Acceptance criteria

- **AC-036-1:** WHEN an administrator invites the email address of a member of their own household THEN the Finance Tracker SHALL refuse to send the invitation

### REQ-037: A new invitation replaces the pending one

**Statement:** When an administrator invites an email address that already has a pending invitation to the same household, the Finance Tracker shall replace the pending invitation with a new invitation.
**Rationale:** Inviting again gives the person a fresh 7 days and leaves only one invitation to answer.
**Depends on:** REQ-034

#### Acceptance criteria

- **AC-037-1:** WHEN an administrator invites an email address that already has a pending invitation to the same household THEN the Finance Tracker SHALL send a new invitation AND SHALL make the earlier invitation no longer pending

### REQ-038: Withdraw an invitation

**Statement:** When an administrator withdraws a pending invitation to their household, the Finance Tracker shall make the invitation no longer pending.
**Rationale:** An administrator who invited the wrong address or changed their mind can take the invitation back.
**Depends on:** REQ-034

#### Acceptance criteria

- **AC-038-1:** WHEN an administrator withdraws a pending invitation to their household AND the invited person then accepts it THEN the Finance Tracker SHALL NOT make the invited person a member

### REQ-039: See a pending invitation

**Statement:** While a pending invitation exists for the email address of a profile, the Finance Tracker shall show the invitation to the person when they are signed in.
**Rationale:** The invited person answers the invitation in the Finance Tracker, including a person who signs up after being invited.
**Depends on:** REQ-009, REQ-034

#### Acceptance criteria

- **AC-039-1:** WHEN a person with a pending invitation for the email address of their profile signs in THEN the Finance Tracker SHALL show the invitation to the person
- **AC-039-2:** WHEN a person signs up with an email address that has a pending invitation AND confirms the email address THEN the Finance Tracker SHALL show the invitation to the person

### REQ-040: Accept an invitation

**Statement:** When the person whose profile has the invited email address accepts a pending invitation no later than 7 days after it was sent, the Finance Tracker shall make the person a member of the household.
**Rationale:** Only the invited person can join, and only while the invitation is fresh.
**Depends on:** REQ-034

#### Acceptance criteria

- **AC-040-1:** WHEN the person whose profile has the invited email address accepts a pending invitation 7 days after it was sent THEN the Finance Tracker SHALL make the person a member of the household
- **AC-040-2:** WHEN the person whose profile has the invited email address accepts an invitation 7 days and 1 minute after it was sent THEN the Finance Tracker SHALL NOT make the person a member of the household
- **AC-040-3:** WHEN a person whose profile has a different email address accepts an invitation THEN the Finance Tracker SHALL NOT make the person a member of the household

### REQ-041: Accept only outside a household

**Statement:** If a member of a household accepts an invitation to another household, then the Finance Tracker shall refuse the acceptance.
**Rationale:** A person belongs to at most one household and must leave theirs before joining another.
**Depends on:** REQ-040

#### Acceptance criteria

- **AC-041-1:** WHEN a member of a household accepts a pending invitation to another household THEN the Finance Tracker SHALL refuse the acceptance AND the invitation SHALL stay pending

### REQ-042: Member limit for acceptance

**Statement:** If a person accepts an invitation to a household that has 6 members, then the Finance Tracker shall refuse the acceptance.
**Rationale:** Several invitations may be pending at once, and a household has at most 6 members.
**Depends on:** REQ-040

#### Acceptance criteria

- **AC-042-1:** WHEN a person accepts a pending invitation to a household that has 6 members THEN the Finance Tracker SHALL refuse the acceptance
- **AC-042-2:** WHEN a person accepts a pending invitation to a household that has 5 members THEN the Finance Tracker SHALL make the person a member of the household

### REQ-043: Decline an invitation

**Statement:** When the invited person declines a pending invitation, the Finance Tracker shall make the invitation no longer pending and send an email to the administrator who sent it saying that it was declined.
**Rationale:** The invited person can say no, and the administrator learns not to wait for them.
**Depends on:** REQ-039

#### Acceptance criteria

- **AC-043-1:** WHEN the invited person declines a pending invitation THEN the Finance Tracker SHALL make the invitation no longer pending AND SHALL send an email to the administrator who sent it saying that it was declined

### REQ-044: Make a member an administrator

**Statement:** When an administrator makes another member of their household an administrator, the Finance Tracker shall give that member the administrator role.
**Rationale:** A household can have several administrators so that it never depends on one person.
**Depends on:** REQ-029, REQ-040

#### Acceptance criteria

- **AC-044-1:** WHEN an administrator makes another member of their household an administrator THEN the Finance Tracker SHALL give that member the administrator role
- **AC-044-2:** WHEN a member who is not an administrator makes another member an administrator THEN the Finance Tracker SHALL NOT give that member the administrator role

### REQ-045: Take the administrator role away

**Statement:** When an administrator takes the administrator role away from an administrator of their household, the Finance Tracker shall make that administrator a member without the administrator role.
**Rationale:** The role can move as the household's arrangements change, including an administrator giving it up themselves.
**Depends on:** REQ-044

#### Acceptance criteria

- **AC-045-1:** WHEN an administrator takes the administrator role away from another administrator of their household THEN the Finance Tracker SHALL make that administrator a member without the administrator role
- **AC-045-2:** WHEN a household has 2 administrators AND one of them takes the administrator role away from themselves THEN the Finance Tracker SHALL make them a member without the administrator role

### REQ-046: At least one administrator

**Statement:** If taking the administrator role away would leave a household without an administrator, then the Finance Tracker shall refuse to take the role away.
**Rationale:** Someone must always be able to manage the household.
**Depends on:** REQ-045

#### Acceptance criteria

- **AC-046-1:** WHEN the only administrator of a household takes the administrator role away from themselves THEN the Finance Tracker SHALL refuse to take the role away

### REQ-047: Leave a household

**Statement:** When a member leaves their household, the Finance Tracker shall end the person's membership of the household.
**Rationale:** A person can stop sharing their money life at any time; their personal space stays as it is.
**Depends on:** REQ-040

#### Acceptance criteria

- **AC-047-1:** WHEN a member who is not an administrator leaves their household THEN the Finance Tracker SHALL end the person's membership of the household AND SHALL NOT change the person's personal space

### REQ-048: The only administrator cannot leave others behind

**Statement:** If the only administrator of a household leaves while the household has other members, then the Finance Tracker shall refuse to let the administrator leave.
**Rationale:** The remaining members need an administrator, so the role must be handed on first.
**Depends on:** REQ-046, REQ-047

#### Acceptance criteria

- **AC-048-1:** WHEN the only administrator of a household with 2 members leaves THEN the Finance Tracker SHALL refuse to let the administrator leave
- **AC-048-2:** WHEN one of 2 administrators of a household with 3 members leaves THEN the Finance Tracker SHALL end the person's membership of the household

### REQ-049: Remove a member

**Statement:** When an administrator removes a member of their household who is not an administrator, the Finance Tracker shall end that person's membership of the household.
**Rationale:** An administrator can take out someone who no longer belongs to the household, such as a person who moved out.
**Depends on:** REQ-040

#### Acceptance criteria

- **AC-049-1:** WHEN an administrator removes a member of their household who is not an administrator THEN the Finance Tracker SHALL end that person's membership of the household AND SHALL NOT change that person's personal space
- **AC-049-2:** WHEN a member who is not an administrator removes another member THEN the Finance Tracker SHALL NOT end that person's membership

### REQ-050: Administrators cannot be removed

**Statement:** If an administrator removes a member who is an administrator, then the Finance Tracker shall refuse the removal.
**Rationale:** Administrators are equals; one must first take the role away from the other.
**Depends on:** REQ-045, REQ-049

#### Acceptance criteria

- **AC-050-1:** WHEN an administrator removes another administrator of their household THEN the Finance Tracker SHALL refuse the removal

### REQ-051: Tell the removed person

**Statement:** When the Finance Tracker removes a person from a household, the Finance Tracker shall send an email to the email address of the person's profile saying that they were removed from the household.
**Rationale:** The person learns why they no longer see the household.
**Depends on:** REQ-049

#### Acceptance criteria

- **AC-051-1:** WHEN an administrator removes a member from the household THEN the Finance Tracker SHALL send an email to the removed person saying that they were removed from the household
- **AC-051-2:** WHEN a member leaves the household THEN the Finance Tracker SHALL NOT send an email saying that they were removed

### REQ-052: Archive a household when its only member leaves

**Statement:** When the only member of a household leaves it, the Finance Tracker shall make the household an archived household.
**Rationale:** The household's history is kept so that the person can come back to it.
**Depends on:** REQ-047

#### Acceptance criteria

- **AC-052-1:** WHEN the only member of a household leaves it THEN the Finance Tracker SHALL make the household an archived household with no members

### REQ-053: Archiving withdraws invitations

**Statement:** When a household becomes an archived household, the Finance Tracker shall make every pending invitation to it no longer pending.
**Rationale:** Nobody can join a household that has no members.
**Depends on:** REQ-034, REQ-052

#### Acceptance criteria

- **AC-053-1:** WHEN a household with a pending invitation becomes an archived household AND the invited person then accepts the invitation THEN the Finance Tracker SHALL NOT make the invited person a member

### REQ-054: Restore an archived household

**Statement:** When the last member of an archived household restores it while they are not a member of a household, the Finance Tracker shall make the household no longer archived and make the person its only member and administrator.
**Rationale:** A person who left can pick up the household where they left it.
**Depends on:** REQ-052

#### Acceptance criteria

- **AC-054-1:** WHEN the last member of an archived household restores it while they are not a member of a household THEN the Finance Tracker SHALL make the household no longer archived AND SHALL make the person its only member and administrator
- **AC-054-2:** WHEN the last member of an archived household restores it while they are a member of another household THEN the Finance Tracker SHALL NOT restore the household
- **AC-054-3:** WHEN a person who is not the last member of an archived household restores it THEN the Finance Tracker SHALL NOT restore the household

### REQ-055: Delete an archived household

**Statement:** When the last member of an archived household deletes it, the Finance Tracker shall permanently delete the household.
**Rationale:** A person can erase a household they will not come back to; personal spaces stay untouched.
**Depends on:** REQ-052

#### Acceptance criteria

- **AC-055-1:** WHEN the last member of an archived household deletes it THEN the Finance Tracker SHALL permanently delete the household AND SHALL NOT change any personal space
- **AC-055-2:** WHEN a person who is not the last member of an archived household deletes it THEN the Finance Tracker SHALL NOT delete the household

### REQ-056: Leave the household before deleting the profile

**Statement:** If a member of a household deletes their profile, then the Finance Tracker shall refuse to delete the profile.
**Rationale:** Leaving first settles the person's place in the household before their data is erased.
**Depends on:** REQ-014, REQ-047

#### Acceptance criteria

- **AC-056-1:** WHEN a member of a household deletes their profile and enters its password again THEN the Finance Tracker SHALL refuse to delete the profile
- **AC-056-2:** WHEN a person who is not a member of a household deletes their profile and enters its password again THEN the Finance Tracker SHALL delete the profile

### REQ-057: Deleting the profile deletes its archived households

**Statement:** When the Finance Tracker deletes a profile, the Finance Tracker shall permanently delete every archived household whose last member the person is.
**Rationale:** Nobody else could ever restore such a household.
**Depends on:** REQ-014, REQ-052

#### Acceptance criteria

- **AC-057-1:** WHEN the Finance Tracker deletes the profile of a person who is the last member of an archived household THEN the Finance Tracker SHALL permanently delete that archived household
- **AC-057-2:** WHEN the Finance Tracker deletes the profile of a person who was a member of an archived household but not its last member THEN the Finance Tracker SHALL NOT delete that archived household
