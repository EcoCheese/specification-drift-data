---
feature: pickup-payment
requirements: [REQ-156, REQ-157, REQ-158, REQ-159, REQ-160, REQ-161, REQ-162, REQ-163, REQ-164, REQ-165, REQ-166, REQ-167, REQ-168, REQ-169, REQ-170, REQ-171]
depends_on_features: [booking, booking-confirmation, job-progress, extra-work, payment-provider, shop-onboarding]
---

# Pickup and payment

The bill of a booking is its accepted cost estimate plus its approved extra work, less any discount a manager gives; what remains after the paid deposit is the balance. Once the car is ready for pickup, the client pays the whole balance online or at the counter, where a manager records it. A manager records the pickup only when nothing is left to pay, which completes the booking; a deposit larger than the bill is refunded. Every payment and refund gets a receipt, and the itemised bill stays on the booking.

### REQ-156: Bill and balance

**Statement:** ShopWorks shall work out the bill total of a booking as its accepted cost estimate plus the prices of its approved extra work less its discount, and its balance as the bill total less the paid deposit and the balance payments.
**Rationale:** The client pays what they agreed to and nothing else.
**Depends on:** REQ-113, REQ-150

#### Acceptance criteria

- **AC-156-1:** WHEN a booking has an accepted cost estimate of £180.00, approved extra work at £85.00, no discount and a paid deposit of £20.00 THEN ShopWorks SHALL show the bill total £265.00 and the balance £245.00
- **AC-156-2:** WHEN a booking also has declined extra work at £40.00 THEN ShopWorks SHALL NOT count £40.00 in the bill total
- **AC-156-3:** WHEN a booking has an unpaid cash deposit THEN ShopWorks SHALL NOT subtract the deposit from the balance

### REQ-157: Itemised bill

**Statement:** After work start, ShopWorks shall show the client and the managers the itemised bill of the booking: the accepted cost estimate, each piece of approved extra work, the discount with its reason, the paid deposit, every balance payment and refund, and the balance, all including VAT.
**Rationale:** The client sees how the amount they pay is made up.
**Depends on:** REQ-156

#### Acceptance criteria

- **AC-157-1:** WHEN work start has been recorded for a booking THEN ShopWorks SHALL show the client and the managers each line of the itemised bill and the balance
- **AC-157-2:** WHEN ShopWorks shows an itemised bill THEN ShopWorks SHALL NOT show a VAT breakdown AND SHALL say that the amounts include VAT

### REQ-158: Discount

**Statement:** ShopWorks shall let a manager give a booking one discount in GBP with a reason of 1 to 200 characters that the client sees.
**Rationale:** The shop can make a goodwill gesture without changing the agreed prices.
**Depends on:** REQ-156

#### Acceptance criteria

- **AC-158-1:** WHEN a manager gives a booking a discount of £15.00 with the reason "Loyal customer" THEN ShopWorks SHALL subtract £15.00 from the bill total AND show the client the reason
- **AC-158-2:** WHEN a manager gives a discount with an empty reason or one of 201 characters THEN ShopWorks SHALL refuse it
- **AC-158-3:** WHEN a mechanic tries to give a discount THEN ShopWorks SHALL refuse
- **AC-158-4:** WHEN a booking has a discount AND a manager changes it to £10.00 before any balance payment THEN ShopWorks SHALL use £10.00

### REQ-159: Discount limits

**Statement:** If a manager gives a discount below £0.01, above the accepted cost estimate plus the approved extra work, or not in whole pence, then ShopWorks shall refuse it.
**Rationale:** A discount can reduce the bill to nothing but never below.
**Depends on:** REQ-158

#### Acceptance criteria

- **AC-159-1:** WHEN the accepted cost estimate plus the approved extra work is £265.00 AND a manager gives a discount of £0.01 or of £265.00 THEN ShopWorks SHALL accept it
- **AC-159-2:** WHEN the accepted cost estimate plus the approved extra work is £265.00 AND a manager gives a discount of £0.00 or of £265.01 THEN ShopWorks SHALL refuse it and give the limits
- **AC-159-3:** WHEN a manager gives a discount of £15.005 THEN ShopWorks SHALL refuse it and say that it must be in whole pence

### REQ-160: Discount fixed after payment

**Statement:** ShopWorks shall not let anyone give, change or remove the discount of a booking once a balance payment has been made for it.
**Rationale:** What the client paid was worked out with that discount.
**Depends on:** REQ-158, REQ-161, REQ-162

#### Acceptance criteria

- **AC-160-1:** WHEN a balance payment has been made for a booking AND a manager tries to change its discount THEN ShopWorks SHALL refuse

### REQ-161: Pay the balance online

**Statement:** While a booking has the job status ready for pickup and a balance above £0.00 and its shop has a payment account, ShopWorks shall let the client pay the whole balance online.
**Rationale:** The client can pay before arriving and collect the car quickly.
**Depends on:** REQ-128, REQ-156, REQ-194

#### Acceptance criteria

- **AC-161-1:** WHEN a booking is ready for pickup with a balance of £245.00 AND the client pays online THEN ShopWorks SHALL take £245.00 AND record it as a balance payment AND show the balance £0.00
- **AC-161-2:** WHEN a booking has the job status in progress THEN ShopWorks SHALL NOT let the client pay the balance online
- **AC-161-3:** WHEN a booking is ready for pickup with a balance of £0.00 THEN ShopWorks SHALL NOT offer the client a payment
- **AC-161-4:** WHEN the client's online balance payment fails THEN ShopWorks SHALL keep the balance unchanged AND let the client try again

### REQ-162: Record a payment at the counter

**Statement:** While a booking has the job status ready for pickup and a balance above £0.00, ShopWorks shall let a manager record a payment of the whole balance at the counter by card terminal, cash or other means.
**Rationale:** Clients who pay in the shop are recorded in the same place as those who pay online.
**Depends on:** REQ-128, REQ-156

#### Acceptance criteria

- **AC-162-1:** WHEN a manager records a payment of the balance of £245.00 in cash at 16:10 THEN ShopWorks SHALL record a balance payment of £245.00 in cash at 16:10 AND show the balance £0.00
- **AC-162-2:** WHEN a manager tries to record a payment of an amount other than the whole balance THEN ShopWorks SHALL refuse
- **AC-162-3:** WHEN a manager tries to record a payment without a means of payment THEN ShopWorks SHALL refuse
- **AC-162-4:** WHEN a mechanic tries to record a payment THEN ShopWorks SHALL refuse

### REQ-163: Payment of a settled balance refunded

**Statement:** If an online balance payment succeeds when the balance is already £0.00, then ShopWorks shall refund it in full and tell the client why.
**Rationale:** A client who paid online while the shop recorded a counter payment is not charged twice.
**Depends on:** REQ-161, REQ-162

#### Acceptance criteria

- **AC-163-1:** WHEN a manager has recorded a counter payment of the whole balance AND the client's online payment of £245.00 then succeeds THEN ShopWorks SHALL refund £245.00 in full AND tell the client that the balance had already been paid

### REQ-164: New balance after reopening

**Statement:** When the bill total of a booking rises after its balance has been paid, ShopWorks shall keep the earlier payments and ask for the difference as the new balance.
**Rationale:** Work the client approved after a reopening is paid for like any other.
**Depends on:** REQ-129, REQ-156

#### Acceptance criteria

- **AC-164-1:** WHEN a booking's balance of £245.00 has been paid AND a manager reopens it AND the client approves extra work at £40.00 THEN ShopWorks SHALL keep the payment of £245.00 AND show the balance £40.00

### REQ-165: Deposit above the bill refunded

**Statement:** When a booking whose paid deposit is larger than its bill total is completed, ShopWorks shall refund the difference: an online deposit through the payment provider, and a cash deposit in cash, recorded by a manager.
**Rationale:** The client never pays more than the bill.
**Depends on:** REQ-156, REQ-166

#### Acceptance criteria

- **AC-165-1:** WHEN a booking with a paid online deposit of £50.00 and a bill total of £35.00 is completed THEN ShopWorks SHALL refund £15.00 through the payment provider
- **AC-165-2:** WHEN a booking has a paid cash deposit of £50.00 and a bill total of £35.00 THEN ShopWorks SHALL ask the manager to record a cash refund of £15.00 before recording the pickup
- **AC-165-3:** WHEN a booking's bill total is at least its paid deposit THEN ShopWorks SHALL NOT refund anything at completion

### REQ-166: Record the pickup

**Statement:** When a manager records that the client collected the car of a booking with the job status ready for pickup and a balance of £0.00 or less, ShopWorks shall make it a completed booking and free its remaining bay reservations.
**Rationale:** The car leaves the shop only when the work is done and paid for.
**Depends on:** REQ-128, REQ-156

#### Acceptance criteria

- **AC-166-1:** WHEN a manager records the pickup of a booking ready for pickup with a balance of £0.00 THEN ShopWorks SHALL make it a completed booking AND free its remaining bay reservations
- **AC-166-2:** WHEN a booking's car has been collected THEN the booking SHALL have no job status and SHALL NOT be an open booking

### REQ-167: No pickup before readiness and payment

**Statement:** If a booking does not have the job status ready for pickup, has a balance above £0.00, or has a cash refund still to be recorded, then ShopWorks shall refuse to record its pickup and say why.
**Rationale:** ShopWorks never releases a car unpaid or unfinished.
**Depends on:** REQ-165, REQ-166

#### Acceptance criteria

- **AC-167-1:** WHEN a booking ready for pickup has a balance of £0.01 THEN ShopWorks SHALL refuse to record the pickup AND say that the balance is unpaid
- **AC-167-2:** WHEN a booking has the job status in progress THEN ShopWorks SHALL refuse to record the pickup AND say that the car is not ready
- **AC-167-3:** WHEN a booking has a cash refund still to be recorded THEN ShopWorks SHALL refuse to record the pickup AND say that the cash refund must be recorded first
- **AC-167-4:** WHEN a mechanic tries to record a pickup THEN ShopWorks SHALL refuse

### REQ-168: Receipt for every payment and refund

**Statement:** When a deposit, a balance payment or a refund is paid or recorded, ShopWorks shall put a receipt on the client account with the shop's name and address, the booking, the amount, the means of payment and the time.
**Rationale:** The client has proof of every amount that changed hands.
**Depends on:** REQ-087, REQ-120, REQ-161, REQ-162

#### Acceptance criteria

- **AC-168-1:** WHEN a client pays a balance of £245.00 online at 15:30 THEN ShopWorks SHALL put a receipt on the client account with the shop's name and address, the booking, £245.00, online and 15:30
- **AC-168-2:** WHEN a manager records a cash deposit as paid THEN ShopWorks SHALL put a receipt for it on the client account
- **AC-168-3:** WHEN ShopWorks refunds a deposit THEN ShopWorks SHALL put a receipt for the refund on the client account

### REQ-169: Bill kept on the completed booking

**Statement:** ShopWorks shall keep the itemised bill of a completed booking, with all its payments and refunds, and show it to the client and the managers.
**Rationale:** The client and the shop have a lasting record of the job's cost.
**Depends on:** REQ-157, REQ-166

#### Acceptance criteria

- **AC-169-1:** WHEN a booking has been completed THEN ShopWorks SHALL show the client and the managers its itemised bill with every payment and refund

### REQ-170: No tax invoice

**Statement:** ShopWorks shall not present a receipt or a bill as a VAT invoice.
**Rationale:** VAT invoices stay in the shop's own accounting system.
**Depends on:** REQ-157, REQ-168

#### Acceptance criteria

- **AC-170-1:** WHEN ShopWorks shows a receipt or a bill THEN ShopWorks SHALL NOT call it an invoice AND SHALL NOT show a VAT number or a VAT breakdown

### REQ-171: Only managers and shop owners handle the money at the shop

**Statement:** ShopWorks shall let only the managers and shop owners of the shop give discounts, record counter payments and cash refunds, and record pickups.
**Rationale:** Money and the release of cars are the responsibility of those who run the shop.
**Depends on:** REQ-158, REQ-162, REQ-165, REQ-166, REQ-228

#### Acceptance criteria

- **AC-171-1:** WHEN a manager of another shop tries to record a payment, a cash refund or a pickup for a booking THEN ShopWorks SHALL refuse
