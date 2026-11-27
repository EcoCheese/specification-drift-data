---
feature: payment-provider
requirements: [REQ-185, REQ-186, REQ-187, REQ-188, REQ-189, REQ-190, REQ-191, REQ-192, REQ-193, REQ-194, REQ-195, REQ-196, REQ-197]
depends_on_features: [shop-setup, booking, pickup-payment]
---

# Payment provider

Each shop takes online payments through its own payment account with one of the payment providers the platform operator supports; the money goes straight to the shop, and ShopWorks never sees card details or takes a commission. A shop owner connects, switches or disconnects the payment account; without one, the shop takes no online payments. Refunds go back through the payment provider, and a refund that cannot be made there is settled by a manager by other means.

### REQ-185: Supported payment providers

**Statement:** ShopWorks shall let the platform operator keep a list of supported payment providers and add payment providers to it.
**Rationale:** Shops choose a payment provider that ShopWorks can work with.
**Depends on:** none

#### Acceptance criteria

- **AC-185-1:** WHEN the platform operator adds a payment provider to the list THEN ShopWorks SHALL let shop owners connect a payment account with it

### REQ-186: Withdraw a payment provider

**Statement:** When the platform operator withdraws a payment provider, ShopWorks shall not let shops newly connect a payment account with it and shall keep the payment accounts already connected with it working.
**Rationale:** A provider can be phased out without cutting off shops that use it.
**Depends on:** REQ-185, REQ-187

#### Acceptance criteria

- **AC-186-1:** WHEN a payment provider has been withdrawn THEN ShopWorks SHALL NOT offer it to a shop owner connecting a payment account
- **AC-186-2:** WHEN a shop's payment account is with a payment provider that has been withdrawn THEN ShopWorks SHALL keep taking online payments and making refunds through it

### REQ-187: Connect a payment account

**Statement:** ShopWorks shall let a shop owner connect one payment account of their shop with a supported payment provider by signing in at the payment provider.
**Rationale:** Client money goes straight to the shop, and the shop's provider credentials stay with the provider.
**Depends on:** REQ-185

#### Acceptance criteria

- **AC-187-1:** WHEN a shop owner signs in at a supported payment provider and allows ShopWorks to use the account THEN ShopWorks SHALL make it the shop's payment account
- **AC-187-2:** WHEN a shop owner connects a payment account THEN ShopWorks SHALL NOT ask for or store the shop's password at the payment provider
- **AC-187-3:** WHEN a shop owner stops at the payment provider without allowing ShopWorks to use the account THEN ShopWorks SHALL NOT connect it

### REQ-188: One payment account at a time

**Statement:** When a shop owner connects a payment account while the shop already has one, ShopWorks shall replace the earlier payment account with the new one for all new online payments.
**Rationale:** A shop switches payment provider without two accounts competing for client payments.
**Depends on:** REQ-187

#### Acceptance criteria

- **AC-188-1:** WHEN a shop with a payment account at one payment provider connects a payment account at another THEN ShopWorks SHALL take every later online payment through the new payment account only

### REQ-189: Disconnect the payment account

**Statement:** ShopWorks shall let a shop owner disconnect the shop's payment account, after warning them and listing the open bookings with a paid online deposit.
**Rationale:** The shop owner knows which refunds may then have to be settled by other means.
**Depends on:** REQ-187

#### Acceptance criteria

- **AC-189-1:** WHEN a shop owner disconnects the payment account AND two open bookings have paid online deposits THEN ShopWorks SHALL warn the shop owner AND list those two bookings before disconnecting
- **AC-189-2:** WHEN the shop owner goes on after the warning THEN ShopWorks SHALL disconnect the payment account

### REQ-190: Only shop owners manage the payment account

**Statement:** ShopWorks shall let only the shop owners of a shop connect, switch or disconnect its payment account.
**Rationale:** The payment account receives the shop's money.
**Depends on:** REQ-187, REQ-188, REQ-189

#### Acceptance criteria

- **AC-190-1:** WHEN a manager or a mechanic tries to connect, switch or disconnect the shop's payment account THEN ShopWorks SHALL refuse

### REQ-191: Client money goes to the shop

**Statement:** ShopWorks shall take every online payment of a booking into the payment account of the booking's shop and shall take no commission on it.
**Rationale:** ShopWorks earns from subscriptions, not from client payments, and never holds client money.
**Depends on:** REQ-187

#### Acceptance criteria

- **AC-191-1:** WHEN a client pays a deposit of £20.00 online for a booking at a shop THEN the payment account of that shop SHALL receive the payment of £20.00 AND ShopWorks SHALL take no part of it

### REQ-192: Card details only at the payment provider

**Statement:** ShopWorks shall let the client enter payment details only on the payment provider's own payment page and shall not receive or store them.
**Rationale:** Card details stay with the party that is equipped to protect them.
**Depends on:** REQ-187

#### Acceptance criteria

- **AC-192-1:** WHEN a client pays online THEN ShopWorks SHALL send them to the payment page of the shop's payment provider
- **AC-192-2:** WHEN a client pays online THEN ShopWorks SHALL NOT receive or store their card number or security code

### REQ-193: Payment confirmed by the payment provider

**Statement:** ShopWorks shall treat an online payment or a refund as having succeeded only when the payment provider confirms it.
**Rationale:** A booking or a receipt never rests on a payment that did not happen.
**Depends on:** REQ-187

#### Acceptance criteria

- **AC-193-1:** WHEN a client returns from the payment page AND the payment provider has not yet confirmed the payment THEN ShopWorks SHALL NOT record the payment as successful
- **AC-193-2:** WHEN the payment provider confirms the payment THEN ShopWorks SHALL record it as successful

### REQ-194: No online payments without a payment account

**Statement:** While a shop has no payment account, ShopWorks shall not take online payments for it.
**Rationale:** There is nowhere for the money to go.
**Depends on:** REQ-187

#### Acceptance criteria

- **AC-194-1:** WHEN a shop has no payment account THEN ShopWorks SHALL NOT show on its booking page a service whose deposit must be paid online
- **AC-194-2:** WHEN a shop has no payment account AND every deposit of a booking allows a cash deposit THEN ShopWorks SHALL make the deposit a cash deposit without offering online payment
- **AC-194-3:** WHEN a shop has no payment account AND a booking is ready for pickup THEN ShopWorks SHALL NOT offer the client to pay the balance online
- **AC-194-4:** WHEN a shop has no payment account THEN ShopWorks SHALL still let its clients book services that need no deposit

### REQ-195: Shop told what is off

**Statement:** While a shop has no payment account, ShopWorks shall tell its shop owners and managers that online payments are off and which services cannot be booked because of it.
**Rationale:** The shop knows why clients cannot book or pay online.
**Depends on:** REQ-194

#### Acceptance criteria

- **AC-195-1:** WHEN a shop has no payment account AND "Diagnostics" needs a deposit that must be paid online THEN ShopWorks SHALL tell the shop owners and managers that online payments are off AND that "Diagnostics" cannot be booked

### REQ-196: Refunds through the payment provider

**Statement:** When ShopWorks refunds an online payment, ShopWorks shall make the refund through the payment account that received the payment.
**Rationale:** The money goes back the way it came.
**Depends on:** REQ-187, REQ-193

#### Acceptance criteria

- **AC-196-1:** WHEN ShopWorks refunds an online deposit of £20.00 THEN ShopWorks SHALL refund £20.00 through the payment account that received it
- **AC-196-2:** WHEN the shop has switched payment account after the deposit was paid AND the earlier payment account can still make refunds THEN ShopWorks SHALL refund through the earlier payment account

### REQ-197: Refund to settle

**Statement:** If ShopWorks cannot make a refund through the payment provider, then ShopWorks shall show the managers of the shop a refund to settle, which a manager records as paid back by cash, bank transfer or other means.
**Rationale:** Every refund the client is owed is paid, even when the payment account is gone or the provider refuses.
**Depends on:** REQ-196

#### Acceptance criteria

- **AC-197-1:** WHEN a deposit of £20.00 must be refunded AND the payment account that received it is disconnected THEN ShopWorks SHALL show the managers a refund to settle of £20.00
- **AC-197-2:** WHEN the payment provider refuses a refund THEN ShopWorks SHALL show the managers a refund to settle for its amount
- **AC-197-3:** WHEN a manager records a refund to settle as paid back by bank transfer THEN ShopWorks SHALL record the refund AND put a receipt for it on the client account
- **AC-197-4:** WHEN a refund through the payment provider succeeds THEN ShopWorks SHALL NOT show a refund to settle
