---
feature: extra-work
requirements: [REQ-138, REQ-139, REQ-140, REQ-141, REQ-142, REQ-143, REQ-144, REQ-145, REQ-146, REQ-147, REQ-148, REQ-149, REQ-150, REQ-151, REQ-152, REQ-153, REQ-154]
depends_on_features: [client-sign-in, booking-confirmation, job-progress]
---

# Extra work

When a mechanic finds work beyond the booked services, they report it with a description and photos; a manager prices it and sends it to the client, who approves or declines it while the rest of the job goes on. The shop can record an answer the client gives by phone, or withdraw the extra work. The client may change their answer: an approval until the work is started, a decline until the car is ready for pickup.

### REQ-138: Report extra work

**Statement:** ShopWorks shall let the booking's mechanic and the managers of the shop report extra work on a booking with the job status in progress or waiting for parts, with a description of 1 to 500 characters.
**Rationale:** What the mechanic finds reaches the manager and the client in writing.
**Depends on:** REQ-118, REQ-123

#### Acceptance criteria

- **AC-138-1:** WHEN the mechanic Max reports extra work with the description "Rear brake pads at 2 mm" on a booking in progress THEN ShopWorks SHALL record it as reported extra work
- **AC-138-2:** WHEN a manager reports extra work on a booking waiting for parts THEN ShopWorks SHALL record it as reported extra work
- **AC-138-3:** WHEN someone tries to report extra work on a booking with the job status arrived or ready for pickup, or without a job status THEN ShopWorks SHALL refuse
- **AC-138-4:** WHEN someone reports extra work with a description of 500 characters THEN ShopWorks SHALL record it
- **AC-138-5:** WHEN someone reports extra work with an empty description or one of 501 characters THEN ShopWorks SHALL refuse it and give the limits
- **AC-138-6:** WHEN a mechanic who is not the booking's mechanic tries to report extra work on it THEN ShopWorks SHALL refuse

### REQ-139: Photos of extra work

**Statement:** ShopWorks shall let a report of extra work hold up to 3 photos, each a JPEG or PNG file of at most 5 MB (5,242,880 bytes).
**Rationale:** A photo shows the client what the mechanic found.
**Depends on:** REQ-138

#### Acceptance criteria

- **AC-139-1:** WHEN someone adds a third JPEG photo of 5,242,880 bytes to a report of extra work THEN ShopWorks SHALL add it
- **AC-139-2:** WHEN someone adds a fourth photo to a report of extra work THEN ShopWorks SHALL refuse it and give the limit
- **AC-139-3:** WHEN someone adds a photo that is not a JPEG or PNG file, or one of 5,242,881 bytes THEN ShopWorks SHALL refuse it

### REQ-140: Price and send extra work

**Statement:** When a manager gives reported extra work a price and sends it, ShopWorks shall make it pending extra work and show it to the client.
**Rationale:** The client decides on the extra work knowing its price.
**Depends on:** REQ-138

#### Acceptance criteria

- **AC-140-1:** WHEN a manager gives reported extra work the price £85.00 and sends it THEN ShopWorks SHALL make it pending extra work AND show the client its description, photos and the price £85.00 including VAT
- **AC-140-2:** WHEN a manager changes the description of reported extra work before sending it THEN ShopWorks SHALL show the client the changed description
- **AC-140-3:** WHEN extra work is reported but not yet sent THEN ShopWorks SHALL NOT show it to the client
- **AC-140-4:** WHEN a mechanic tries to price or send extra work THEN ShopWorks SHALL refuse

### REQ-141: Extra-work price limits

**Statement:** If a manager gives extra work a price below £0.01, above £50,000.00 or not in whole pence, then ShopWorks shall refuse it.
**Rationale:** Catches typing mistakes in an amount the client must approve.
**Depends on:** REQ-140

#### Acceptance criteria

- **AC-141-1:** WHEN a manager gives extra work the price £0.01 or £50,000.00 THEN ShopWorks SHALL accept it
- **AC-141-2:** WHEN a manager gives extra work the price £0.00 or £50,000.01 THEN ShopWorks SHALL refuse it and give the limits
- **AC-141-3:** WHEN a manager gives extra work the price £85.005 THEN ShopWorks SHALL refuse it and say that it must be in whole pence

### REQ-142: Sent extra work is not changed

**Statement:** ShopWorks shall not let anyone change the description, photos or price of extra work once it has been sent to the client.
**Rationale:** The client's answer always refers to what they were shown; a different offer is sent as new extra work.
**Depends on:** REQ-140

#### Acceptance criteria

- **AC-142-1:** WHEN a manager tries to change the price of pending extra work THEN ShopWorks SHALL refuse AND say that it can be withdrawn and sent again as new extra work

### REQ-143: Job goes on while extra work is pending

**Statement:** ShopWorks shall keep the job status of a booking unchanged when extra work is reported, sent or answered.
**Rationale:** The rest of the job continues while the client decides.
**Depends on:** REQ-118, REQ-140

#### Acceptance criteria

- **AC-143-1:** WHEN extra work is sent for a booking in progress THEN the booking SHALL keep the job status in progress
- **AC-143-2:** WHEN a booking has two pieces of pending extra work THEN ShopWorks SHALL let the client answer each of them separately

### REQ-144: Client answers extra work

**Statement:** ShopWorks shall let the client approve or decline each piece of pending extra work of their booking.
**Rationale:** No extra work is done without the client's consent.
**Depends on:** REQ-140

#### Acceptance criteria

- **AC-144-1:** WHEN a client approves pending extra work THEN ShopWorks SHALL make it approved extra work AND record the answer with its time
- **AC-144-2:** WHEN a client declines pending extra work THEN ShopWorks SHALL make it declined extra work AND record the answer with its time

### REQ-145: Answer given by phone

**Statement:** ShopWorks shall let a manager record an answer to extra work, or a change of answer, that the client gave by phone, marked as given by phone with the manager's name and the time.
**Rationale:** Clients who call the shop are not held up, and the shop keeps a record of what they agreed to.
**Depends on:** REQ-144

#### Acceptance criteria

- **AC-145-1:** WHEN the manager Mark records at 11:20 that the client approved pending extra work by phone THEN ShopWorks SHALL make it approved extra work AND record the answer as given by phone, recorded by Mark at 11:20
- **AC-145-2:** WHEN a mechanic tries to record an answer given by phone THEN ShopWorks SHALL refuse

### REQ-146: Withdraw extra work

**Statement:** ShopWorks shall let a manager withdraw extra work that is pending, or approved but not started.
**Rationale:** The shop can take back an offer it cannot or will not carry out.
**Depends on:** REQ-140, REQ-144, REQ-147

#### Acceptance criteria

- **AC-146-1:** WHEN a manager withdraws pending extra work THEN ShopWorks SHALL make it withdrawn extra work AND show the client that it was withdrawn
- **AC-146-2:** WHEN a manager withdraws approved extra work that has not been started THEN ShopWorks SHALL make it withdrawn extra work
- **AC-146-3:** WHEN a manager tries to withdraw approved extra work that has been started THEN ShopWorks SHALL refuse

### REQ-147: Record the start of extra work

**Statement:** ShopWorks shall let the booking's mechanic and the managers of the shop record that approved extra work has been started.
**Rationale:** Once the work is under way, the client can no longer withdraw the approval.
**Depends on:** REQ-144

#### Acceptance criteria

- **AC-147-1:** WHEN the mechanic records at 13:10 that approved extra work has been started THEN ShopWorks SHALL record it as started at 13:10
- **AC-147-2:** WHEN someone tries to record the start of extra work that is pending, declined or withdrawn THEN ShopWorks SHALL refuse

### REQ-148: Client withdraws an approval

**Statement:** While approved extra work has not been started, ShopWorks shall let the client change their answer to a decline.
**Rationale:** The client may change their mind as long as nothing has been done.
**Depends on:** REQ-144, REQ-147

#### Acceptance criteria

- **AC-148-1:** WHEN a client changes approved extra work that has not been started to declined THEN ShopWorks SHALL make it declined extra work AND record the change with its time
- **AC-148-2:** WHEN approved extra work has been started THEN ShopWorks SHALL NOT let the client change it to declined

### REQ-149: Client approves after a decline

**Statement:** While the booking does not have the job status ready for pickup, ShopWorks shall let the client change declined extra work to approved.
**Rationale:** A client who thinks again can still have the work done before the car is handed back.
**Depends on:** REQ-144

#### Acceptance criteria

- **AC-149-1:** WHEN a client changes declined extra work to approved while the booking is waiting for parts THEN ShopWorks SHALL make it approved extra work AND record the change with its time
- **AC-149-2:** WHEN the booking has the job status ready for pickup THEN ShopWorks SHALL NOT let the client change declined extra work to approved
- **AC-149-3:** WHEN extra work has been withdrawn THEN ShopWorks SHALL NOT let the client approve it

### REQ-150: Declined and withdrawn extra work not charged

**Statement:** ShopWorks shall charge the client the price of approved extra work and shall not charge for declined or withdrawn extra work.
**Rationale:** The client pays only for extra work they agreed to.
**Depends on:** REQ-144, REQ-146

#### Acceptance criteria

- **AC-150-1:** WHEN a booking has approved extra work at £85.00 and declined extra work at £40.00 THEN ShopWorks SHALL count £85.00 and SHALL NOT count £40.00 in what the client pays for the booking
- **AC-150-2:** WHEN extra work has been withdrawn THEN ShopWorks SHALL NOT count its price in what the client pays

### REQ-151: Client sees the extra work

**Statement:** ShopWorks shall show the client every piece of extra work sent for their booking with its description, photos, price, state and the history of its answers.
**Rationale:** The client has a full record of what was proposed and what they agreed to.
**Depends on:** REQ-140, REQ-144

#### Acceptance criteria

- **AC-151-1:** WHEN a booking has one approved and one declined piece of extra work THEN ShopWorks SHALL show the client both with their descriptions, photos, prices, states and answer times

### REQ-152: Managers see the extra work

**Statement:** ShopWorks shall show the managers of the shop every piece of extra work of a booking with its state and every answer and change with its time, whether it was given in ShopWorks or by phone, and who recorded it.
**Rationale:** The shop has a record if a client later disputes a charge.
**Depends on:** REQ-144, REQ-145

#### Acceptance criteria

- **AC-152-1:** WHEN a client approved extra work in ShopWorks at 11:00 and changed it to declined by phone, recorded by Mark at 11:30 THEN ShopWorks SHALL show the managers both answers with their times, channels and who recorded the second

### REQ-153: Mechanic sees answers but not prices

**Statement:** ShopWorks shall show the booking's mechanic the description, photos and state of each piece of extra work of the booking, without its price.
**Rationale:** The mechanic must know what to do and what not to do; prices are not their concern.
**Depends on:** REQ-134, REQ-140

#### Acceptance criteria

- **AC-153-1:** WHEN a booking has approved and declined extra work THEN ShopWorks SHALL show its mechanic both with their states AND SHALL NOT show their prices

### REQ-154: Only the booking's client answers

**Statement:** ShopWorks shall let only the client of the booking answer its extra work in ShopWorks.
**Rationale:** Consent comes from the client, not from anyone else signed in.
**Depends on:** REQ-068, REQ-144

#### Acceptance criteria

- **AC-154-1:** WHEN a client signed in to another client account tries to answer the extra work of a booking THEN ShopWorks SHALL refuse
