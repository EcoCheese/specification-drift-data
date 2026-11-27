---
feature: shop-subscription
requirements: [REQ-232, REQ-233, REQ-234, REQ-235, REQ-236, REQ-237, REQ-238, REQ-239, REQ-240, REQ-241, REQ-242, REQ-243, REQ-244, REQ-245, REQ-246, REQ-247, REQ-248, REQ-249, REQ-250]
depends_on_features: [booking, booking-changes, pickup-payment, shop-onboarding]
---

# Shop subscription

Each shop pays ShopWorks a monthly subscription on a plan the platform operator defines. A new shop starts with a 30-day trial; after it, ShopWorks charges the shop owner's card at the start of every billing period and issues a VAT invoice. A shop that does not pay within a 14-day grace period is suspended: it takes no new bookings but finishes the ones it has. A shop owner can cancel at the end of the paid period, after which the shop closes once its open bookings are done.

### REQ-232: Subscription plans

**Statement:** ShopWorks shall let the platform operator define subscription plans, each with a name and a monthly price in GBP excluding VAT, and choose a plan for each shop when creating it.
**Rationale:** The platform operator prices ShopWorks for different kinds of shop.
**Depends on:** none

#### Acceptance criteria

- **AC-232-1:** WHEN the platform operator defines the plan "Standard" at £49.00 a month THEN ShopWorks SHALL offer "Standard" when a shop is created
- **AC-232-2:** WHEN anyone other than the platform operator tries to define a plan THEN ShopWorks SHALL refuse

### REQ-233: Plan limits

**Statement:** If a plan's name is empty, longer than 50 characters or the name of another plan, or its monthly price is below £1.00, above £10,000.00 or not in whole pence, then ShopWorks shall refuse it.
**Rationale:** Catches mistakes in what every shop on the plan will pay.
**Depends on:** REQ-232

#### Acceptance criteria

- **AC-233-1:** WHEN the platform operator gives a plan a name of 50 characters and a monthly price of £1.00 or of £10,000.00 THEN ShopWorks SHALL save it
- **AC-233-2:** WHEN the platform operator gives a plan an empty name, a name of 51 characters or the name of another plan THEN ShopWorks SHALL refuse it
- **AC-233-3:** WHEN the platform operator gives a plan a monthly price of £0.99, £10,000.01 or £49.005 THEN ShopWorks SHALL refuse it and give the limits

### REQ-234: Plan price changes

**Statement:** When the platform operator changes the monthly price of a plan, ShopWorks shall charge the new price to each shop on the plan from that shop's next billing period.
**Rationale:** A shop never pays a new price for a period it has already paid or started.
**Depends on:** REQ-232, REQ-237

#### Acceptance criteria

- **AC-234-1:** WHEN a shop's billing period runs from 31 December 2026 to 31 January 2027 AND the platform operator raises its plan from £49.00 to £59.00 on 10 January 2027 THEN ShopWorks SHALL charge £59.00 plus VAT from the billing period starting 31 January 2027

### REQ-235: Free trial

**Statement:** ShopWorks shall give every new shop a trial of 30 days from its creation, during which ShopWorks charges nothing.
**Rationale:** A shop can try ShopWorks before paying.
**Depends on:** REQ-214

#### Acceptance criteria

- **AC-235-1:** WHEN a shop is created at 10:00 on 1 December 2026 THEN its trial SHALL end at 10:00 on 31 December 2026 AND ShopWorks SHALL charge nothing before then

### REQ-236: Card for the subscription

**Statement:** ShopWorks shall let a shop owner add or replace the card for the shop's subscription only on the payment page of ShopWorks's own payment provider, without receiving or storing the card details.
**Rationale:** Card details stay with the provider, as for clients' payments.
**Depends on:** none

#### Acceptance criteria

- **AC-236-1:** WHEN a shop owner adds a card THEN ShopWorks SHALL send them to the payment page of ShopWorks's own payment provider AND SHALL NOT receive or store the card number or security code
- **AC-236-2:** WHEN a shop owner replaces the card THEN ShopWorks SHALL charge the new card from then on

### REQ-237: Monthly charge in advance

**Statement:** At the start of each billing period of one calendar month, the first starting when the trial ends, ShopWorks shall charge the shop's card the plan's monthly price plus VAT at the UK standard rate in force on that day.
**Rationale:** Shops pay for each month before they use it.
**Depends on:** REQ-232, REQ-235, REQ-236

#### Acceptance criteria

- **AC-237-1:** WHEN a shop on the plan "Standard" at £49.00 has its trial end at 10:00 on 31 December 2026 AND the VAT rate is 20% THEN ShopWorks SHALL charge £58.80 at 10:00 on 31 December 2026 for the billing period up to 10:00 on 31 January 2027
- **AC-237-2:** WHEN a billing period ends THEN ShopWorks SHALL start the next one at once AND charge it then

### REQ-238: Grace period after a failed charge

**Statement:** If a subscription charge fails, then ShopWorks shall start a grace period of 14 days, retry the charge during it, and tell the shop owners of each failure.
**Rationale:** A card problem does not stop a shop at once.
**Depends on:** REQ-237

#### Acceptance criteria

- **AC-238-1:** WHEN a subscription charge fails at 10:00 on 31 December 2026 THEN ShopWorks SHALL start a grace period ending at 10:00 on 14 January 2027 AND tell the shop owners
- **AC-238-2:** WHEN a retried charge succeeds during the grace period THEN ShopWorks SHALL end the grace period AND keep the shop running
- **AC-238-3:** WHEN a shop is in a grace period THEN ShopWorks SHALL keep taking its bookings as usual

### REQ-239: Trial ending without a card

**Statement:** When the trial of a shop without a card is 7 days and 1 day from its end, ShopWorks shall remind the shop owners to add a card, and when it ends without a card, ShopWorks shall treat it as a failed charge.
**Rationale:** The shop gets warning and the same grace as any other missed payment.
**Depends on:** REQ-235, REQ-238

#### Acceptance criteria

- **AC-239-1:** WHEN a shop without a card has a trial ending at 10:00 on 31 December 2026 THEN ShopWorks SHALL remind its shop owners at 10:00 on 24 December and at 10:00 on 30 December 2026
- **AC-239-2:** WHEN the trial ends without a card THEN ShopWorks SHALL start a grace period of 14 days
- **AC-239-3:** WHEN a shop owner adds a card during that grace period THEN ShopWorks SHALL charge the first billing period at once AND end the grace period
- **AC-239-4:** WHEN a shop has a card before its trial ends THEN ShopWorks SHALL NOT send the reminders

### REQ-240: Suspension

**Statement:** If a grace period ends without payment, then ShopWorks shall suspend the shop: take no new bookings for it from clients or managers, show on its booking page that it is not taking bookings, and keep its open bookings running until they end.
**Rationale:** An unpaid shop stops growing its business on ShopWorks, but no client's car is stranded.
**Depends on:** REQ-238

#### Acceptance criteria

- **AC-240-1:** WHEN a grace period ends without payment THEN ShopWorks SHALL suspend the shop
- **AC-240-2:** WHEN a client opens the booking page of a suspended shop THEN ShopWorks SHALL show that it is not taking bookings AND SHALL NOT offer any visit time
- **AC-240-3:** WHEN a manager of a suspended shop tries to book for a client THEN ShopWorks SHALL refuse
- **AC-240-4:** WHEN a suspended shop has open bookings THEN ShopWorks SHALL let its staff run them as usual, including rescheduling, payment and pickup
- **AC-240-5:** WHEN a shop is suspended THEN ShopWorks SHALL charge it nothing further while it stays suspended

### REQ-241: End of suspension

**Statement:** When a shop owner of a suspended shop pays the overdue charge, ShopWorks shall end the suspension at once and start a new billing period on that day.
**Rationale:** A shop that pays is back in business immediately.
**Depends on:** REQ-240

#### Acceptance criteria

- **AC-241-1:** WHEN a shop owner of a suspended shop pays the overdue £58.80 on 20 January 2027 THEN ShopWorks SHALL end the suspension at once AND start a billing period from 20 January 2027

### REQ-242: Cancel the subscription

**Statement:** When a shop owner cancels the subscription, ShopWorks shall keep the shop running to the end of the paid billing period, refund nothing, and charge nothing more.
**Rationale:** A shop can leave without paying for a month it will not use.
**Depends on:** REQ-237

#### Acceptance criteria

- **AC-242-1:** WHEN a shop owner cancels on 10 January 2027 during the billing period ending at 10:00 on 31 January 2027 THEN ShopWorks SHALL keep the shop running until then AND refund nothing AND charge nothing on 31 January 2027
- **AC-242-2:** WHEN a manager or a mechanic tries to cancel the subscription or add a card THEN ShopWorks SHALL refuse

### REQ-243: Withdraw a cancellation

**Statement:** While a cancelled subscription's paid billing period has not ended, ShopWorks shall let a shop owner withdraw the cancellation.
**Rationale:** A shop that changes its mind just carries on.
**Depends on:** REQ-242

#### Acceptance criteria

- **AC-243-1:** WHEN a shop owner withdraws on 29 January 2027 a cancellation whose billing period ends on 31 January 2027 THEN ShopWorks SHALL charge the next billing period on 31 January 2027 as usual
- **AC-243-2:** WHEN the paid billing period of a cancelled subscription has ended THEN ShopWorks SHALL NOT let a shop owner withdraw the cancellation

### REQ-244: Closing a cancelled shop

**Statement:** When the paid billing period of a cancelled subscription ends, ShopWorks shall close the shop if it has no open booking, and otherwise suspend it without charge, list its open bookings to the shop owners, and close it when the last of them ends.
**Rationale:** A shop leaves only once every client's car has been dealt with.
**Depends on:** REQ-240, REQ-242

#### Acceptance criteria

- **AC-244-1:** WHEN the paid billing period of a cancelled subscription ends AND the shop has no open booking THEN ShopWorks SHALL close the shop
- **AC-244-2:** WHEN the paid billing period of a cancelled subscription ends AND the shop has two open bookings THEN ShopWorks SHALL suspend the shop without charge AND list the two bookings to its shop owners
- **AC-244-3:** WHEN the last open booking of a suspended, cancelled shop ends THEN ShopWorks SHALL close the shop

### REQ-245: Closed shop

**Statement:** While a shop is closed, ShopWorks shall show on its booking page that it no longer takes bookings, refuse sign-in to its staff accounts, and keep its bookings, bills and receipts on its clients' accounts.
**Rationale:** Clients keep the history of work done on their cars after the shop has left.
**Depends on:** REQ-244

#### Acceptance criteria

- **AC-245-1:** WHEN a client opens the booking page of a closed shop THEN ShopWorks SHALL show that it no longer takes bookings
- **AC-245-2:** WHEN a staff account of a closed shop tries to sign in THEN ShopWorks SHALL refuse
- **AC-245-3:** WHEN a client opens a past booking at a closed shop THEN ShopWorks SHALL show its itemised bill and receipts

### REQ-246: Reopen a closed shop

**Statement:** When the platform operator reopens a closed shop, ShopWorks shall start a new billing period on that day without a trial and let its staff accounts sign in again.
**Rationale:** A shop that comes back keeps its setup and staff.
**Depends on:** REQ-237, REQ-245

#### Acceptance criteria

- **AC-246-1:** WHEN the platform operator reopens a closed shop on 1 March 2027 THEN ShopWorks SHALL charge its plan's price plus VAT for the billing period from 1 March 2027 AND let its staff accounts sign in

### REQ-247: VAT invoice for every charge

**Statement:** For every subscription charge, ShopWorks shall issue the shop a VAT invoice with ShopWorks's VAT number, the next invoice number in one sequence for all shops, the date, the billing period, and the net amount, VAT and gross amount, as a PDF that shop owners and the platform operator can download.
**Rationale:** Shops need a VAT invoice for their own accounts.
**Depends on:** REQ-237

#### Acceptance criteria

- **AC-247-1:** WHEN ShopWorks charges a shop £58.80 for a plan at £49.00 THEN ShopWorks SHALL issue a VAT invoice with net £49.00, VAT £9.80 and gross £58.80 AND the next invoice number
- **AC-247-2:** WHEN a shop owner opens the subscription THEN ShopWorks SHALL let them download every VAT invoice of their shop as a PDF
- **AC-247-3:** WHEN a manager or a mechanic tries to download a subscription invoice THEN ShopWorks SHALL refuse

### REQ-248: Operator sees subscriptions

**Statement:** ShopWorks shall show the platform operator each shop's plan, subscription status and subscription charges.
**Rationale:** The platform operator follows the revenue and spots shops that do not pay.
**Depends on:** REQ-232, REQ-237

#### Acceptance criteria

- **AC-248-1:** WHEN the platform operator opens the list of shops THEN ShopWorks SHALL show for each shop its plan and its subscription status: trial, active, grace period, suspended, cancelled or closed
- **AC-248-2:** WHEN the platform operator opens a shop THEN ShopWorks SHALL show its subscription charges with their dates, amounts and whether they succeeded

### REQ-249: Operator changes a shop's plan

**Statement:** When the platform operator moves a shop to another plan, ShopWorks shall charge the new plan's price from the shop's next billing period.
**Rationale:** A shop that grows or shrinks moves plan without a mid-month charge.
**Depends on:** REQ-232, REQ-237

#### Acceptance criteria

- **AC-249-1:** WHEN the platform operator moves a shop from "Standard" to "Plus" during a billing period THEN ShopWorks SHALL charge "Plus" from the next billing period
- **AC-249-2:** WHEN a shop owner tries to change the shop's plan THEN ShopWorks SHALL refuse

### REQ-250: Operator extends a trial

**Statement:** ShopWorks shall let the platform operator extend a shop's trial while it lasts, by up to 90 days in all.
**Rationale:** A shop that needs longer to set up can be given more time.
**Depends on:** REQ-235

#### Acceptance criteria

- **AC-250-1:** WHEN the platform operator extends a trial by 90 days in all THEN ShopWorks SHALL save it
- **AC-250-2:** WHEN the platform operator tries to extend a trial by more than 90 days in all THEN ShopWorks SHALL refuse it and give the limit
- **AC-250-3:** WHEN a shop's trial has ended THEN ShopWorks SHALL NOT let the platform operator extend it
